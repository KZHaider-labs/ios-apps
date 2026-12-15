"""Draws a neutral placeholder app icon (slate gradient, white rounded square outline).

Usage: python scripts/make_placeholder_icon.py <AppName>
Every new app starts with this; replace it with a real icon script before release.
"""

import sys

from PIL import Image, ImageDraw

from iconkit import SS, gradient, write_catalog

TOP = (99, 115, 140)
BOTTOM = (52, 62, 82)


def art(size: int) -> Image.Image:
    img = gradient(size, TOP, BOTTOM)
    big = size * SS
    k = big / 1024
    layer = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    d.rounded_rectangle([312 * k, 312 * k, 712 * k, 712 * k], radius=96 * k, outline=(255, 255, 255, 255), width=round(56 * k))
    d.ellipse([462 * k, 462 * k, 562 * k, 562 * k], fill=(255, 255, 255, 255))
    img.alpha_composite(layer.resize((size, size), Image.LANCZOS))
    return img


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: python scripts/make_placeholder_icon.py <AppName>")
    write_catalog(sys.argv[1], art)
