"""Draws the HabitTracker app icon and writes the asset catalog.

Design (from ui-designer): a white rounded checkmark inside a nearly closed white
progress ring (~85%, gap at the top right) on a warm orange vertical gradient.
Drawn with plain shapes (SF Symbols may not be used in app icons).

Usage: python scripts/make_habit_icon.py
"""

import json
import math
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
CATALOG = ROOT / "apps" / "HabitTracker" / "Shared" / "Assets.xcassets"
ICONSET = CATALOG / "AppIcon.appiconset"

TOP = (255, 159, 10)     # #FF9F0A system orange
BOTTOM = (255, 94, 58)   # #FF5E3A
WHITE = (255, 255, 255, 255)
SS = 4                   # supersampling factor for smooth edges


def gradient(size: int) -> Image.Image:
    img = Image.new("RGBA", (size, size))
    draw = ImageDraw.Draw(img)
    for y in range(size):
        t = y / (size - 1)
        color = tuple(round(a + (b - a) * t) for a, b in zip(TOP, BOTTOM))
        draw.line([(0, y), (size, y)], fill=color + (255,))
    return img


def stamp(draw: ImageDraw.ImageDraw, points, width: float) -> None:
    """Strokes a path by stamping discs along it: even width, round caps and joins."""
    r = width / 2
    for x, y in points:
        draw.ellipse([x - r, y - r, x + r, y + r], fill=WHITE)


def segment_points(a, b, step: float = 1.5):
    length = math.dist(a, b)
    n = max(1, int(length / step))
    return [(a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n) for i in range(n + 1)]


def arc_points(cx: float, cy: float, radius: float, start: float, end: float, step: float = 1.5):
    n = max(1, int(math.radians(end - start) * radius / step))
    return [
        (cx + radius * math.cos(math.radians(start + (end - start) * i / n)),
         cy + radius * math.sin(math.radians(start + (end - start) * i / n)))
        for i in range(n + 1)
    ]


def symbol_layer(size: int) -> Image.Image:
    """Ring + checkmark in white on a transparent layer, drawn at size * SS."""
    big = size * SS
    layer = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    draw = ImageDraw.Draw(layer)

    c = big / 2
    ring_radius = big * 0.315
    ring_width = big * 0.075

    # Ring: 85% of a circle; the gap sits at the top right (around 1-2 o'clock).
    # Pillow angles: 0 = 3 o'clock, increasing clockwise.
    gap_center = -60.0
    gap = 360 * 0.15
    start = gap_center + gap / 2
    end = gap_center - gap / 2 + 360
    stamp(draw, arc_points(c, c, ring_radius, start, end), ring_width)

    # Checkmark, centered in the ring.
    s = big
    p1 = (c - s * 0.125, c + s * 0.010)
    p2 = (c - s * 0.035, c + s * 0.100)
    p3 = (c + s * 0.140, c - s * 0.085)
    stamp(draw, segment_points(p1, p2) + segment_points(p2, p3), big * 0.075)

    return layer.resize((size, size), Image.LANCZOS)


def ios_icon(size: int = 1024) -> Image.Image:
    """Full-bleed square, no transparency; iOS applies the rounded mask."""
    img = gradient(size)
    img.alpha_composite(symbol_layer(size))
    return img.convert("RGB")


def mac_icon(size: int = 1024) -> Image.Image:
    """macOS draws no mask: rounded body of 824/1024 with a soft shadow."""
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    body = round(size * 824 / 1024)
    radius = round(size * 185 / 1024)
    offset = (size - body) // 2

    # Soft drop shadow.
    shadow = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        [offset, offset + size * 0.012, offset + body, offset + body + size * 0.012],
        radius=radius, fill=(0, 0, 0, 90),
    )
    canvas.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(size * 0.012)))

    # Body: gradient + symbol, clipped to a rounded rectangle (drawn big for smooth corners).
    art = gradient(body)
    art.alpha_composite(symbol_layer(body))
    mask_big = Image.new("L", (body * SS, body * SS), 0)
    ImageDraw.Draw(mask_big).rounded_rectangle(
        [0, 0, body * SS - 1, body * SS - 1], radius=radius * SS, fill=255
    )
    art.putalpha(mask_big.resize((body, body), Image.LANCZOS))
    canvas.alpha_composite(art, (offset, offset))
    return canvas


def main() -> None:
    ICONSET.mkdir(parents=True, exist_ok=True)
    images = []

    ios_icon().save(ICONSET / "icon-ios-1024.png")
    images.append({
        "filename": "icon-ios-1024.png",
        "idiom": "universal",
        "platform": "ios",
        "size": "1024x1024",
    })

    mac_master = mac_icon(1024)
    for points in (16, 32, 128, 256, 512):
        for scale in (1, 2):
            pixels = points * scale
            name = f"icon-mac-{points}@{scale}x.png"
            mac_master.resize((pixels, pixels), Image.LANCZOS).save(ICONSET / name)
            images.append({
                "filename": name,
                "idiom": "mac",
                "scale": f"{scale}x",
                "size": f"{points}x{points}",
            })

    info = {"author": "xcode", "version": 1}
    (ICONSET / "Contents.json").write_text(json.dumps({"images": images, "info": info}, indent=2) + "\n")
    (CATALOG / "Contents.json").write_text(json.dumps({"info": info}, indent=2) + "\n")

    # Preview for humans (not part of the app).
    preview = Image.new("RGBA", (1100, 560), (240, 240, 240, 255))
    ios_small = ios_icon(512).convert("RGBA")
    mask = Image.new("L", (512 * SS, 512 * SS), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, 512 * SS - 1, 512 * SS - 1], radius=115 * SS, fill=255)
    ios_small.putalpha(mask.resize((512, 512), Image.LANCZOS))
    preview.alpha_composite(ios_small, (24, 24))
    preview.alpha_composite(mac_master.resize((512, 512), Image.LANCZOS), (564, 24))
    preview.convert("RGB").save(ROOT / "apps" / "HabitTracker" / "icon-preview.png")

    print(f"Wrote {len(images)} icons to {ICONSET}")


if __name__ == "__main__":
    main()
