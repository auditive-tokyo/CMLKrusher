"""Write presets/factory.json from camelcrusher-rebuilt's factory bank.

camelcrusher-rebuilt embeds the original 20 factory presets as a legacy chunk
(src/core/DefaultLegacyFactoryBank.cpp). Each preset is: a float, the name as
a C string, a little-endian count (17) and that many little-endian floats in
the original parameter order. This script decodes them and keeps the values
CMLKrusher uses, under its own parameter names.

  CAMELCRUSHER_REBUILT_DIR=../camelcrusher-rebuilt python3 tools/import_factory_presets.py
"""

import json
import os
import pathlib
import re
import struct

ROOT = pathlib.Path(__file__).resolve().parent.parent
REBUILT = pathlib.Path(os.environ.get("CAMELCRUSHER_REBUILT_DIR", ROOT.parent / "camelcrusher-rebuilt"))
SOURCE = REBUILT / "src" / "core" / "DefaultLegacyFactoryBank.cpp"
TARGET = ROOT / "presets" / "factory.json"

# Original parameter order (camelcrusher-rebuilt LegacyParameters), mapped to
# the gen~ Param names. MasterOn (index 9) has no control in CMLKrusher: Live's
# device on/off does the same thing.
ORIGINAL_ORDER = ["dist_on", "mech", "tube", "filter_on", "cutoff", "res",
                  "comp_on", "comp", "phat", None, "drywet", "volume"]


def main():
    text = SOURCE.read_text()
    literal = text.split("kFactoryChunkHex", 1)[1].split(";", 1)[0]
    data = bytes.fromhex("".join(re.findall(r'"([0-9A-Fa-f]+)"', literal)))

    presets = []
    offset = 0
    while offset < len(data):
        offset += 4  # leading float
        end = data.index(0, offset)
        name = data[offset:end].decode("latin-1")
        offset = end + 1
        (count,) = struct.unpack_from("<I", data, offset)
        offset += 4
        values = struct.unpack_from(f"<{count}f", data, offset)
        offset += 4 * count
        presets.append({
            "name": name,
            "values": {param: round(value, 4)
                       for param, value in zip(ORIGINAL_ORDER, values) if param},
        })

    TARGET.parent.mkdir(exist_ok=True)
    TARGET.write_text(json.dumps(presets, indent=2) + "\n")
    print(f"wrote {TARGET.relative_to(ROOT)}: {len(presets)} presets")


if __name__ == "__main__":
    main()
