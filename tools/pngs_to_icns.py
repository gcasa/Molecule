#!/usr/bin/env python3
"""Pack a macOS .iconset directory into a modern PNG-backed .icns file."""

from __future__ import annotations

import struct
import sys
from pathlib import Path


ICNS_ENTRIES = (
    ("icp4", "icon_16x16.png"),
    ("icp5", "icon_32x32.png"),
    ("icp6", "icon_32x32@2x.png"),
    ("ic07", "icon_128x128.png"),
    ("ic08", "icon_256x256.png"),
    ("ic09", "icon_512x512.png"),
    ("ic10", "icon_512x512@2x.png"),
    ("ic11", "icon_16x16@2x.png"),
    ("ic12", "icon_32x32@2x.png"),
    ("ic13", "icon_128x128@2x.png"),
    ("ic14", "icon_256x256@2x.png"),
)

PNG_SIGNATURE = b"\x89PNG\r\n\x1a\n"


def main() -> int:
    if len(sys.argv) != 3:
        print("usage: pngs_to_icns.py INPUT.iconset OUTPUT.icns", file=sys.stderr)
        return 2

    iconset = Path(sys.argv[1])
    output = Path(sys.argv[2])
    chunks: list[bytes] = []

    for ostype, filename in ICNS_ENTRIES:
        png_path = iconset / filename
        png = png_path.read_bytes()
        if not png.startswith(PNG_SIGNATURE):
            print(f"{png_path} is not a PNG file", file=sys.stderr)
            return 1
        chunks.append(ostype.encode("ascii") + struct.pack(">I", len(png) + 8) + png)

    payload = b"".join(chunks)
    output.write_bytes(b"icns" + struct.pack(">I", len(payload) + 8) + payload)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
