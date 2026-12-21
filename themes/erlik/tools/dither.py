#!/usr/bin/env python3
"""Convert an image into a 1-bit Bayer 4x4 ordered-dithered PNG for the erlik zine theme.

Usage:
    python3 themes/erlik/tools/dither.py <input> <output.png> [WxH]
Default size: 590x160 (exact section banner size). Use 520x320 for the cover.
"""

import os
import sys
from PIL import Image, ImageOps

BAYER4 = (
    (0, 8, 2, 10),
    (12, 4, 14, 6),
    (3, 11, 1, 9),
    (15, 7, 13, 5),
)

INK = (0x38, 0x3B, 0x32)
PAPER = (0xE5, 0xE1, 0xCC)


def dither(src: str, dst: str, width: int, height: int) -> None:
    im = Image.open(src).convert("L")
    im = ImageOps.fit(im, (width, height), method=Image.Resampling.LANCZOS, centering=(0.5, 0.5))
    im = ImageOps.autocontrast(im, cutoff=2)

    px = im.load()
    out = Image.new("P", (width, height))
    out.putpalette([*INK, *PAPER])
    opx = out.load()

    for y in range(height):
        row = BAYER4[y & 3]
        for x in range(width):
            val = (px[x, y] / 255.0) ** 0.85
            thresh = (row[x & 3] + 0.5) / 16.0
            opx[x, y] = 1 if val > thresh else 0

    os.makedirs(os.path.dirname(os.path.abspath(dst)), exist_ok=True)
    out.save(dst, optimize=True)


def main() -> None:
    if len(sys.argv) < 3 or len(sys.argv) > 4:
        raise SystemExit("Usage: dither.py <input> <output.png> [WxH]")
    size = sys.argv[3] if len(sys.argv) == 4 else "590x160"
    w_str, h_str = size.lower().split("x", 1)
    dither(sys.argv[1], sys.argv[2], int(w_str), int(h_str))


if __name__ == "__main__":
    main()
