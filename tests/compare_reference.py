"""Compare dsp/cmlkrusher.genexpr with camelcrusher-rebuilt's C++ DSP.

Builds tests/reference_render.cpp against a camelcrusher-rebuilt checkout,
renders the same scenarios through both, and reports the largest difference.
The C++ code runs in 32-bit float and gen~ in 64-bit double, so the outputs
agree closely but not bit for bit.

Usage:
  CAMELCRUSHER_REBUILT_DIR=../camelcrusher-rebuilt python3 tests/compare_reference.py
"""

import math
import os
import pathlib
import random
import subprocess
import sys
import zlib

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from genexpr_py import GenExprProcessor  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
REBUILT = pathlib.Path(os.environ.get("CAMELCRUSHER_REBUILT_DIR", ROOT.parent / "camelcrusher-rebuilt"))
BUILD = ROOT / "build"
SR = 44100.0
# About -66 dB. The resonant filter and the limiter's threshold decisions
# amplify the float/double rounding difference to ~1.6e-4 for a short while.
TOLERANCE = 5e-4


def build_reference():
    BUILD.mkdir(exist_ok=True)
    binary = BUILD / "reference_render"
    library = REBUILT / "build" / "libcamelcrusher_core.a"
    if not library.exists():
        sys.exit(f"build camelcrusher-rebuilt first: {library} is missing")
    subprocess.run(
        ["c++", "-std=c++20", "-O2", "-I", str(REBUILT / "include"),
         str(ROOT / "tests" / "reference_render.cpp"), str(library), "-o", str(binary)],
        check=True)
    return binary


def signal(frames, seed):
    rng = random.Random(seed)
    left, right = [], []
    for n in range(frames):
        t = n / SR
        sweep = math.sin(2 * math.pi * (60 + 4000 * t) * t)
        left.append(0.8 * sweep + 0.15 * (rng.random() * 2 - 1))
        right.append(0.6 * math.sin(2 * math.pi * 220 * t) + 0.3 * (rng.random() * 2 - 1))
    return left, right


# Each scenario: list of (frame, {param: value}); frames are multiples of 64.
SCENARIOS = {
    "dry": [(0, {})],
    "distortion": [(0, {"mech": 0.4, "tube": 0.7}), (64 * 40, {"mech": 0.9, "tube": 0.2})],
    "filter glide": [(0, {"filter_on": 1, "cutoff": 0.2, "res": 0.3}),
                     (64 * 30, {"cutoff": 0.9}), (64 * 60, {"res": 0.9, "cutoff": 0.5})],
    "filter + limiter": [(0, {"filter_on": 1, "cutoff": 0.15, "res": 1.0, "volume": 1.0})],
    "compressor": [(0, {"comp_on": 1, "comp": 0.6}), (64 * 50, {"comp": 0.95})],
    "phat": [(0, {"comp_on": 1, "comp": 0.7, "phat": 1}), (64 * 50, {"phat": 0})],
    "everything": [(0, {"mech": 0.5, "tube": 0.5, "filter_on": 1, "cutoff": 0.6, "res": 0.5,
                        "comp_on": 1, "comp": 0.5, "drywet": 0.7, "volume": 0.8}),
                   (64 * 40, {"drywet": 0.3, "volume": 0.5, "cutoff": 0.3}),
                   (64 * 80, {"dist_on": 0, "comp_on": 0})],
    # Master off bypasses everything and freezes the state mid-glide; back on,
    # processing resumes from where it stopped.
    "master bypass": [(0, {"mech": 0.6, "filter_on": 1, "cutoff": 0.3, "res": 0.7,
                           "comp_on": 1, "comp": 0.6, "drywet": 0.8, "volume": 0.9}),
                      (64 * 30, {"cutoff": 0.8}), (64 * 31, {"master_on": 0}),
                      (64 * 60, {"master_on": 1}), (64 * 90, {"comp": 0.2})],
    # 10 ms ramps: new targets mid-ramp, a knob turned while its section or
    # Master is off (the ramp waits and finishes once it is back on).
    "ramps": [(0, {"mech": 0.3, "filter_on": 1, "cutoff": 0.4, "res": 0.2,
                   "comp_on": 1, "comp": 0.3, "drywet": 0.9, "volume": 0.7}),
              (64 * 10, {"cutoff": 0.9, "res": 0.8, "comp": 0.8, "drywet": 0.2, "volume": 1.0}),
              (64 * 13, {"cutoff": 0.1, "volume": 0.3}),
              (64 * 14, {"res": 0.0, "drywet": 0.6}),
              (64 * 30, {"filter_on": 0, "comp_on": 0}),
              (64 * 31, {"cutoff": 0.7, "res": 0.6, "comp": 0.1}),
              (64 * 40, {"filter_on": 1}), (64 * 50, {"comp_on": 1}),
              (64 * 70, {"master_on": 0}), (64 * 71, {"volume": 0.9, "drywet": 1.0}),
              (64 * 80, {"master_on": 1})],
}


def run(binary, name, schedule, frames=64 * 120):
    left, right = signal(frames, seed=zlib.crc32(name.encode()))
    changes = dict(schedule)

    gen = GenExprProcessor(str(ROOT / "dsp" / "cmlkrusher.genexpr"), SR)
    gen_left, gen_right = [], []
    lines = [f"sr {SR}"]
    for start in range(0, frames, 64):
        for param, value in changes.get(start, {}).items():
            gen.set(param, value)
            lines.append(f"set {param} {value}")
        a, b = gen.process(left[start:start + 64], right[start:start + 64])
        gen_left += a
        gen_right += b
        lines += [f"{x!r} {y!r}" for x, y in zip(left[start:start + 64], right[start:start + 64])]

    result = subprocess.run([str(binary)], input="\n".join(lines) + "\n",
                            capture_output=True, text=True, check=True)
    ref = [tuple(map(float, row.split())) for row in result.stdout.splitlines()]
    diff = max(max(abs(g - r[0]), abs(h - r[1])) for g, h, r in zip(gen_left, gen_right, ref))
    peak = max(max(abs(r[0]), abs(r[1])) for r in ref)
    return diff, peak


def main():
    binary = build_reference()
    failed = False
    for name, schedule in SCENARIOS.items():
        diff, peak = run(binary, name, schedule)
        ok = diff <= TOLERANCE
        failed |= not ok
        print(f"{'ok  ' if ok else 'FAIL'} {name:18s} max diff {diff:.2e} (output peak {peak:.3f})")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
