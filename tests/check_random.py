"""Check the Random button's script, device/cmlkrusher_random.js.

Runs the script in Node, with stand-ins for Max's js globals, presses the
button many times with different sections on, and checks that:

  - only the controls of the sections that are on get values
  - the values stay in range
  - the values follow the original's distributions: Mech and Tube are normal
    with mean 0 (deviation 0.6 and 1) clipped to 0..1, Cutoff, Res and Amount
    are uniform, Phat is on half the time

  python3 tests/check_random.py
"""

import json
import math
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tests"))
from compare_display import find_node  # noqa: E402

SCRIPT = ROOT / "device" / "cmlkrusher_random.js"
PRESSES = 20000
# Allowed difference between a measured and an expected fraction or mean:
# several standard errors at this many presses.
TOLERANCE = 0.02

OUTLETS = ["mech", "tube", "cutoff", "res", "comp", "phat"]
SECTION_CONTROLS = {
    "dist_on": {"mech", "tube"},
    "filter_on": {"cutoff", "res"},
    "comp_on": {"comp", "phat"},
}

RUNNER = r"""
const fs = require("fs");
const vm = require("vm");
const request = JSON.parse(fs.readFileSync(0, "utf8"));
let sent = [];
const sandbox = { messagename: "", outlet: (index, value) => sent.push([index, value]) };
vm.createContext(sandbox);
vm.runInContext(fs.readFileSync(request.script, "utf8"), sandbox);

const results = [];
for (const sections of request.cases) {
  for (const [name, value] of Object.entries(sections)) {
    sandbox.messagename = name;
    vm.runInContext(`anything(${value})`, sandbox);
  }
  const presses = [];
  for (let i = 0; i < request.presses; i++) {
    sent = [];
    vm.runInContext("bang()", sandbox);
    presses.push(sent);
  }
  results.push(presses);
}
process.stdout.write(JSON.stringify(results));
"""


def normal_cdf(x):
    return 0.5 * (1 + math.erf(x / math.sqrt(2)))


def run(cases):
    request = {"script": str(SCRIPT), "cases": cases, "presses": PRESSES}
    completed = subprocess.run([find_node(), "-e", RUNNER], input=json.dumps(request),
                               capture_output=True, text=True, check=True)
    return json.loads(completed.stdout)


def main():
    cases = []
    for dist in (0, 1):
        for filt in (0, 1):
            for comp in (0, 1):
                cases.append({"dist_on": dist, "filter_on": filt, "comp_on": comp})
    results = run(cases)

    failures = []

    def check(label, measured, expected):
        ok = abs(measured - expected) <= TOLERANCE
        print(f"  {label:<34} {measured:.4f} (expected {expected:.4f}){'' if ok else '  FAIL'}")
        if not ok:
            failures.append(label)

    for sections, presses in zip(cases, results):
        expected = set().union(*(controls for name, controls in SECTION_CONTROLS.items()
                                 if sections[name]))
        values = {name: [] for name in OUTLETS}
        for press in presses:
            names = [OUTLETS[index] for index, _ in press]
            if set(names) != expected or len(names) != len(expected):
                failures.append(f"{sections}: set {sorted(names)}, expected {sorted(expected)}")
                break
            for index, value in press:
                values[OUTLETS[index]].append(value)
        label = " ".join(f"{name}={value}" for name, value in sections.items())
        print(f"{label}: sets {sorted(expected) or 'nothing'}")

        for name in ("mech", "tube", "cutoff", "res", "comp"):
            if values[name] and not all(0 <= v <= 100 for v in values[name]):
                failures.append(f"{label}: {name} out of 0..100")
        if values["phat"] and not set(values["phat"]) <= {0, 1}:
            failures.append(f"{label}: phat not 0/1")

    # Distributions, from the case with every section on.
    everything = {name: [] for name in OUTLETS}
    for press in results[-1]:
        for index, value in press:
            everything[OUTLETS[index]].append(value)
    count = len(results[-1])

    def fraction(name, test):
        return sum(1 for v in everything[name] if test(v)) / count

    print("distributions (every section on):")
    for name, deviation in (("mech", 0.6), ("tube", 1.0)):
        check(f"{name}: share at 0", fraction(name, lambda v: v == 0), 0.5)
        check(f"{name}: share at 100", fraction(name, lambda v: v == 100),
              1 - normal_cdf(1 / deviation))
        check(f"{name}: share below 50", fraction(name, lambda v: v < 50),
              normal_cdf(0.5 / deviation))
    for name in ("cutoff", "res", "comp"):
        check(f"{name}: mean / 100", sum(everything[name]) / count / 100, 0.5)
        check(f"{name}: share below 25", fraction(name, lambda v: v < 25), 0.25)
    check("phat: share on", fraction("phat", lambda v: v == 1), 0.5)

    if failures:
        print("FAILED:")
        for failure in failures:
            print(f"  {failure}")
        sys.exit(1)
    print("ok")


if __name__ == "__main__":
    main()
