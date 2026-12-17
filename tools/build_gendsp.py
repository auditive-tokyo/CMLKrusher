"""Write device/cmlkrusher.gendsp from dsp/cmlkrusher.genexpr.

The .gendsp is the gen~ patcher that the Max for Live device loads with
[gen~ cmlkrusher]: two inlets, one codebox holding the GenExpr source, two
outlets. dsp/cmlkrusher.genexpr is the source of truth; edit it, then run

  python3 tools/build_gendsp.py
"""

import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
SOURCE = ROOT / "dsp" / "cmlkrusher.genexpr"
TARGET = ROOT / "device" / "cmlkrusher.gendsp"


def box(box_id, rect, **fields):
    return {"box": {"id": box_id, "patching_rect": rect, **fields}}


def line(source, destination):
    return {"patchline": {"source": source, "destination": destination}}


def main():
    code = SOURCE.read_text()
    patcher = {
        "patcher": {
            "fileversion": 1,
            "appversion": {"major": 8, "minor": 6, "revision": 4,
                           "architecture": "x64", "modernui": 1},
            "classnamespace": "dsp.gen",
            "rect": [100.0, 100.0, 760.0, 640.0],
            "boxes": [
                box("obj-in1", [30.0, 20.0, 35.0, 22.0], maxclass="newobj",
                    text="in 1", numinlets=0, numoutlets=1, outlettype=[""]),
                box("obj-in2", [610.0, 20.0, 35.0, 22.0], maxclass="newobj",
                    text="in 2", numinlets=0, numoutlets=1, outlettype=[""]),
                box("obj-code", [30.0, 60.0, 615.0, 500.0], maxclass="codebox",
                    code=code, fontface=0, fontname="<Monospaced>", fontsize=12.0,
                    numinlets=2, numoutlets=2, outlettype=["", ""]),
                box("obj-out1", [30.0, 580.0, 42.0, 22.0], maxclass="newobj",
                    text="out 1", numinlets=1, numoutlets=0),
                box("obj-out2", [603.0, 580.0, 42.0, 22.0], maxclass="newobj",
                    text="out 2", numinlets=1, numoutlets=0),
            ],
            "lines": [
                line(["obj-in1", 0], ["obj-code", 0]),
                line(["obj-in2", 0], ["obj-code", 1]),
                line(["obj-code", 0], ["obj-out1", 0]),
                line(["obj-code", 1], ["obj-out2", 0]),
            ],
        }
    }
    TARGET.parent.mkdir(exist_ok=True)
    TARGET.write_text(json.dumps(patcher, indent="\t", ensure_ascii=False) + "\n")
    print(f"wrote {TARGET.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
