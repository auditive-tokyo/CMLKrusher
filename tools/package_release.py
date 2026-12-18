"""Check the frozen device in dist/ and pack it for a GitHub Release.

dist/ holds one file, the frozen device: dist/CMLKrusher-<version>.amxd. Its
name gives the release version. Before packing, this checks that the file was
frozen from the current sources:

  - it embeds cmlkrusher.gendsp, cmlkrusher_display.js and cmlkrusher_random.js,
    byte for byte the same as those in device/
  - its patch (objects and patch cords) is the same as device/CMLKrusher.amxd

Then it writes, in build/release/:

  - CMLKrusher-<version>.zip: the device and README.md
  - notes.md: the release notes

and prints the version. .github/workflows/release.yml runs it; it can also be
run by hand to check a freeze before pushing.

  python3 tools/package_release.py
"""

import json
import pathlib
import re
import sys
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
DIST = ROOT / "dist"
DEVICE = ROOT / "device"
OUT = ROOT / "build" / "release"

EMBEDDED = ["cmlkrusher.gendsp", "cmlkrusher_display.js", "cmlkrusher_random.js"]
NAME = re.compile(r"CMLKrusher-(\d+\.\d+\.\d+)\.amxd")

NOTES = """\
CMLKrusher {version}: a free Max for Live audio effect, a CamelCrusher-style \
distortion, resonant low-pass filter and compressor in one device.

> **Unofficial.** This project is not affiliated with or endorsed by Apple Inc. \
or Camel Audio. It is provided as is, without warranty.

## Install

1. Download `CMLKrusher-{version}.zip` below and unzip it.
2. Drag `CMLKrusher-{version}.amxd` onto an audio track in Live.

To find it in Live's browser later, put the `.amxd` in your User Library \
(for example `User Library/Presets/Audio Effects/Max Audio Effect`), or add \
its folder under Places with "Add Folder…".

## Requirements

Ableton Live with Max for Live (Live Suite, or Standard with the Max for Live \
add-on). Works with Max 8 and later.
"""


def fail(message):
    sys.exit(f"package_release: {message}")


def patcher(data):
    """The device's patch: the JSON that follows the ptch chunk."""
    start = data.find(b"{", data.find(b"ptch"))
    if start < 0:
        fail("no patch found")
    patch, _ = json.JSONDecoder().raw_decode(data[start:].decode("utf-8", "replace"))
    return patch["patcher"]


def wiring(patch):
    """What must match between two copies of the device: objects and cords."""
    boxes = sorted((box["box"]["id"], box["box"].get("maxclass"), box["box"].get("text"))
                   for box in patch["boxes"])
    lines = sorted((tuple(line["patchline"]["source"]), tuple(line["patchline"]["destination"]))
                   for line in patch["lines"])
    return boxes, lines


def find_device():
    files = [path for path in DIST.iterdir() if not path.name.startswith(".")] \
        if DIST.is_dir() else []
    if len(files) != 1:
        fail(f"dist/ must hold exactly one file, found {[path.name for path in files]}")
    match = NAME.fullmatch(files[0].name)
    if not match:
        fail(f"{files[0].name} is not named CMLKrusher-<major>.<minor>.<patch>.amxd")
    return files[0], match.group(1)


def check(frozen):
    data = frozen.read_bytes()
    for name in EMBEDDED:
        if (DEVICE / name).read_bytes() not in data:
            fail(f"{frozen.name} does not embed the current device/{name}: freeze it again")
    if wiring(patcher(data)) != wiring(patcher((DEVICE / "CMLKrusher.amxd").read_bytes())):
        fail(f"{frozen.name} does not hold the same patch as device/CMLKrusher.amxd")


def main():
    frozen, version = find_device()
    check(frozen)

    OUT.mkdir(parents=True, exist_ok=True)
    archive = OUT / f"CMLKrusher-{version}.zip"
    with zipfile.ZipFile(archive, "w", zipfile.ZIP_DEFLATED) as zipped:
        zipped.write(frozen, frozen.name)
        zipped.write(ROOT / "README.md", "README.md")
    (OUT / "notes.md").write_text(NOTES.format(version=version))
    print(version)


if __name__ == "__main__":
    main()
