"""Check that the device's displays show what the DSP does.

Runs device/cmlkrusher_display.js in Node, with stand-ins for Max's jsui
globals, and compares its curves with the GenExpr DSP (tests/genexpr_py.py):

  - dist: a constant input, once the first slice has passed, comes out on the
    distortion curve
  - comp: the same in Phat mode, whose detector has no envelope
  - filter: a quiet sine comes out with the gain the display shows, in dB

It also draws each view once, to catch errors in the drawing code.

  python3 tests/compare_display.py
"""

import glob
import json
import math
import os
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tests"))
from genexpr_py import GenExprProcessor  # noqa: E402

SCRIPT = ROOT / "device" / "cmlkrusher_display.js"
GENEXPR = str(ROOT / "dsp" / "cmlkrusher.genexpr")
SR = 48000.0

CURVE_TOLERANCE = 1e-9
FILTER_TOLERANCE_DB = 0.05

RUNNER = r"""
const fs = require("fs");
const vm = require("vm");
const request = JSON.parse(fs.readFileSync(0, "utf8"));
const drawn = [];
const mgraphics = new Proxy({ size: [94, 76] }, {
  get: (target, key) => key in target ? target[key] : (...args) => drawn.push(key),
  set: (target, key, value) => { target[key] = value; return true; },
});
const sandbox = { mgraphics, jsarguments: ["cmlkrusher_display.js", "dist"], messagename: "" };
vm.createContext(sandbox);
vm.runInContext(fs.readFileSync(request.script, "utf8"), sandbox);

function send(name, value) {
  sandbox.messagename = name;
  vm.runInContext(`anything(${JSON.stringify(value)})`, sandbox);
}

const results = [];
for (const item of request.cases) {
  for (const [name, value] of Object.entries(item.state)) send(name, value);
  const fn = vm.runInContext(item.fn, sandbox);
  results.push(item.inputs.map((x) => fn(x)));
}
for (const view of ["dist", "filter", "comp"]) {
  vm.runInContext(`view = ${JSON.stringify(view)}; paint();`, sandbox);
}
process.stdout.write(JSON.stringify({ results, strokes: drawn.filter((k) => k === "stroke").length }));
"""


def find_node():
    node = shutil.which("node")
    if node:
        return node
    found = sorted(glob.glob(os.path.expanduser("~/.nvm/versions/node/*/bin/node")))
    if not found:
        sys.exit("node not found")
    return found[-1]


def run_display(cases):
    request = {"script": str(SCRIPT), "cases": cases}
    completed = subprocess.run([find_node(), "-e", RUNNER], input=json.dumps(request),
                               capture_output=True, text=True, check=True)
    return json.loads(completed.stdout)


def dsp(settings):
    processor = GenExprProcessor(GENEXPR, SR)
    defaults = {"dist_on": 0, "filter_on": 0, "comp_on": 0, "drywet": 1, "volume": 1}
    for name, value in {**defaults, **settings}.items():
        processor.set(name, value)
    return processor


def steady_output(settings, level):
    """Output for a constant input, after two slices."""
    left, _ = dsp(settings).process([level] * 192, [level] * 192)
    return left[-1]


def sine_gain_db(settings, hz):
    """Gain of a quiet sine, from its peak once the filter has settled."""
    frames = int(SR * 0.25)
    signal = [0.05 * math.sin(2 * math.pi * hz * n / SR) for n in range(frames)]
    left, _ = dsp(settings).process(signal, signal)
    tail = left[frames // 2:]
    return 20 * math.log10(max(abs(v) for v in tail) / 0.05)


def main():
    levels = [i / 40 for i in range(-40, 41)]
    comp_levels = [i / 40 for i in range(1, 41)]
    frequencies = [100.0, 1000.0, 3000.0, 5000.0, 12000.0]

    dist_cases = [
        {"dist_on": 1, "mech": 0.34, "tube": 0.0},
        {"dist_on": 1, "mech": 0.0, "tube": 0.7},
        {"dist_on": 1, "mech": 0.28, "tube": 1.0},
        {"dist_on": 0, "mech": 1.0, "tube": 1.0},
    ]
    comp_cases = [
        {"comp_on": 1, "comp": 0.0, "phat": 1},
        {"comp_on": 1, "comp": 0.815, "phat": 1},
        {"comp_on": 0, "comp": 0.9, "phat": 1},
    ]
    filter_cases = [
        {"filter_on": 1, "cutoff": 0.5, "res": 0.0},
        {"filter_on": 1, "cutoff": 0.8, "res": 0.6},
    ]

    cases = ([{"state": s, "fn": "dist_out", "inputs": levels} for s in dist_cases]
             + [{"state": s, "fn": "comp_out", "inputs": comp_levels} for s in comp_cases]
             + [{"state": {**s, "sr": SR}, "fn": "filter_db", "inputs": frequencies}
                for s in filter_cases])
    shown = run_display(cases)

    failed = False
    index = 0
    for settings in dist_cases + comp_cases:
        inputs = levels if settings in dist_cases else comp_levels
        expected = [steady_output(settings, x) for x in inputs]
        # The DSP clips its output at +-0.9999; the display does not.
        actual = [max(-0.9999, min(0.9999, v)) for v in shown["results"][index]]
        diff = max(abs(a - b) for a, b in zip(actual, expected))
        ok = diff <= CURVE_TOLERANCE
        failed |= not ok
        print(f"{'ok ' if ok else 'BAD'}  curve  {settings}  max diff {diff:.2e}")
        index += 1
    for settings in filter_cases:
        expected = [sine_gain_db(settings, hz) for hz in frequencies]
        actual = shown["results"][index]
        diff = max(abs(a - b) for a, b in zip(actual, expected))
        ok = diff <= FILTER_TOLERANCE_DB
        failed |= not ok
        print(f"{'ok ' if ok else 'BAD'}  filter {settings}  max diff {diff:.3f} dB")
        index += 1

    ok = shown["strokes"] >= 6
    failed |= not ok
    print(f"{'ok ' if ok else 'BAD'}  drawing: {shown['strokes']} strokes for 3 views")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
