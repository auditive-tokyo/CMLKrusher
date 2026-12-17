"""Write device/CMLKrusher-patch.maxpat: the contents of the Max for Live device.

The patch holds the device UI (live.dial / live.text, set up as Live
parameters), the wiring from each control to [gen~ cmlkrusher], and the audio
path plugin~ -> gen~ -> plugout~. To use it, open it in the device editor,
select all, copy, and paste it into CMLKrusher.amxd in place of what is there.

The controls are shown in presentation mode, so Live displays only them and
none of the patch cords. Turn on "Open in Presentation" in the device's
Patcher Inspector once; a paste does not carry patcher settings.

This file itself opens in the patching view on purpose: in presentation view,
Select All picks only the controls, and a copy would leave out the wiring and
the audio path. Delete and paste in the device's patching view too (Option-
Command-E switches views).

The Preset menu holds the factory presets from presets/factory.json. Choosing
one sets every control, as if turned by hand. The menu itself is hidden from
Live (not stored, not automatable), so loading a Set never re-applies a preset
over the saved control values.

  python3 tools/build_device_patch.py
"""

import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
TARGET = ROOT / "device" / "CMLKrusher-patch.maxpat"
PRESETS = ROOT / "presets" / "factory.json"

# Menu entry 0: shown after loading, does nothing when chosen.
NO_PRESET = "—"
PARAMETER_HIDDEN = 2

UNIT_PERCENT = 5

# name shown in Live, gen Param, x position, initial value (0..100 for dials,
# 0/1 for switches), kind
CONTROLS = [
    ("Dist", "dist_on", 10, 1, "switch"),
    ("Mech", "mech", 10, 0, "dial"),
    ("Tube", "tube", 60, 0, "dial"),
    ("Filter", "filter_on", 125, 0, "switch"),
    ("Cutoff", "cutoff", 125, 100, "dial"),
    ("Res", "res", 175, 0, "dial"),
    ("Comp", "comp_on", 240, 0, "switch"),
    ("Amount", "comp", 240, 0, "dial"),
    ("Phat", "phat", 290, 0, "switch"),
    ("Dry/Wet", "drywet", 355, 100, "dial"),
    ("Volume", "volume", 405, 100, "dial"),
]

boxes = []
lines = []


def add(box_id, maxclass, rect, **fields):
    boxes.append({"box": {"id": box_id, "maxclass": maxclass, "patching_rect": rect, **fields}})
    return box_id


def connect(source, outlet, destination, inlet):
    lines.append({"patchline": {"source": [source, outlet], "destination": [destination, inlet]}})


def newobj(box_id, text, rect, inlets, outlets, outlettype):
    return add(box_id, "newobj", rect, text=text, numinlets=inlets,
               numoutlets=outlets, outlettype=outlettype)


def control_value(value, kind):
    """A preset value (0..1) as the control takes it."""
    if kind == "switch":
        return "1" if value >= 0.5 else "0"
    return f"{value * 100:g}"


def add_presets():
    """Preset menu -> [sel 1..N] -> one message per preset -> [unpack] -> controls."""
    presets = json.loads(PRESETS.read_text())
    names = [NO_PRESET] + [preset["name"] for preset in presets]

    rect = [470.0, 6.0, 110.0, 15.0]
    add("obj-preset-menu", "live.menu", rect,
        presentation=1, presentation_rect=rect,
        numinlets=1, numoutlets=3, outlettype=["", "", "float"],
        parameter_enable=1, varname="Preset", items=names,
        saved_attribute_attributes={"valueof": {
            "parameter_longname": "Preset",
            "parameter_shortname": "Preset",
            "parameter_type": 2,
            "parameter_enum": names,
            "parameter_mmax": len(names) - 1,
            "parameter_invisible": PARAMETER_HIDDEN,
        }})

    selector = " ".join(str(number) for number in range(1, len(names)))
    newobj("obj-preset-sel", f"sel {selector}", [1300.0, 60.0, 400.0, 22.0],
           1, len(names), ["bang"] * (len(names) - 1) + [""])
    connect("obj-preset-menu", 0, "obj-preset-sel", 0)

    formats = " ".join("0" if kind == "switch" else "0." for *_, kind in CONTROLS)
    unpack = newobj("obj-preset-unpack", f"unpack {formats}",
                    [1300.0, 660.0, 400.0, 22.0], 1, len(CONTROLS),
                    ["int" if kind == "switch" else "float" for *_, kind in CONTROLS])
    for outlet, (_, param, *_rest) in enumerate(CONTROLS):
        connect(unpack, outlet, f"obj-ui-{param}", 0)

    for index, preset in enumerate(presets):
        values = " ".join(control_value(preset["values"][param], kind)
                          for _, param, _, _, kind in CONTROLS)
        message = f"obj-preset-{index + 1}"
        add(message, "message", [1300.0, 100.0 + index * 27.0, 300.0, 22.0],
            text=values, numinlets=2, numoutlets=1, outlettype=[""])
        connect("obj-preset-sel", index, message, 0)
        connect(message, 0, unpack, 0)


def main():
    # Audio path, below the device's vertical limit.
    newobj("obj-plugin", "plugin~", [30.0, 420.0, 60.0, 22.0], 2, 2, ["signal", "signal"])
    newobj("obj-gen", "gen~ cmlkrusher", [30.0, 470.0, 400.0, 22.0], 2, 2, ["signal", "signal"])
    newobj("obj-plugout", "plugout~", [30.0, 520.0, 60.0, 22.0], 2, 0, [])
    connect("obj-plugin", 0, "obj-gen", 0)
    connect("obj-plugin", 1, "obj-gen", 1)
    connect("obj-gen", 0, "obj-plugout", 0)
    connect("obj-gen", 1, "obj-plugout", 1)

    # Sends every control's value to gen~ once the device has loaded.
    newobj("obj-loaded", "live.thisdevice", [460.0, 220.0, 90.0, 22.0], 1, 3, ["bang", "int", "int"])

    for index, (name, param, x, initial, kind) in enumerate(CONTROLS):
        ui = f"obj-ui-{param}"
        if kind == "dial":
            rect = [float(x), 26.0, 44.0, 48.0]
            add(ui, "live.dial", rect,
                presentation=1, presentation_rect=rect,
                numinlets=1, numoutlets=2, outlettype=["", "float"],
                parameter_enable=1, varname=name,
                saved_attribute_attributes={"valueof": {
                    "parameter_longname": name,
                    "parameter_shortname": name,
                    "parameter_type": 0,
                    "parameter_mmin": 0.0,
                    "parameter_mmax": 100.0,
                    "parameter_unitstyle": UNIT_PERCENT,
                    "parameter_initial_enable": 1,
                    "parameter_initial": [float(initial)],
                }})
        else:
            # Switches sit above their section's first dial, except Phat,
            # which sits beside the compressor amount.
            rect = [float(x), 6.0, 44.0, 15.0] if param != "phat" else [float(x), 44.0, 44.0, 15.0]
            add(ui, "live.text", rect,
                presentation=1, presentation_rect=rect,
                numinlets=1, numoutlets=2, outlettype=["", ""],
                parameter_enable=1, varname=name, text=name, texton=name,
                saved_attribute_attributes={"valueof": {
                    "parameter_longname": name,
                    "parameter_shortname": name,
                    "parameter_type": 2,
                    "parameter_enum": ["off", "on"],
                    "parameter_mmax": 1,
                    "parameter_initial_enable": 1,
                    "parameter_initial": [float(initial)],
                }})

        row_x = 30.0 + index * 110.0
        prepend = f"obj-prepend-{param}"
        if kind == "dial":
            scale = f"obj-scale-{param}"
            newobj(scale, "/ 100.", [row_x, 300.0, 45.0, 22.0], 2, 1, ["float"])
            connect(ui, 0, scale, 0)
            connect(scale, 0, prepend, 0)
        else:
            connect(ui, 0, prepend, 0)
        newobj(prepend, f"prepend {param}", [row_x, 340.0, 100.0, 22.0], 1, 1, [""])
        connect(prepend, 0, "obj-gen", 0)
        connect("obj-loaded", 0, ui, 0)

    add_presets()

    patch = {
        "patcher": {
            "fileversion": 1,
            "appversion": {"major": 8, "minor": 6, "revision": 4,
                           "architecture": "x64", "modernui": 1},
            "classnamespace": "box",
            "rect": [100.0, 100.0, 960.0, 640.0],
            "boxes": boxes,
            "lines": lines,
        }
    }
    TARGET.write_text(json.dumps(patch, indent="\t", ensure_ascii=False) + "\n")
    print(f"wrote {TARGET.relative_to(ROOT)}: {len(boxes)} objects, {len(lines)} patch cords")


if __name__ == "__main__":
    main()
