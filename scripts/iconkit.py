"""Shared helpers for drawing app icons with Pillow (no SF Symbols: Apple forbids them in icons).

An app's icon script only draws its artwork on a square; iconkit turns that into
the iOS icon (full-bleed square, no transparency), the Mac icon (rounded body with
shadow, ten sizes), the asset catalog JSON and a preview PNG.
"""

import json
from pathlib import Path
from typing import Callable

from PIL import Image, ImageDraw, ImageFilter

SS = 4  # supersampling for smooth edges
ROOT = Path(__file__).resolve().parent.parent

Art = Callable[[int], Image.Image]  # size -> RGBA square artwork


def gradient(size: int, top, bottom) -> Image.Image:
    img = Image.new("RGBA", (size, size))
    draw = ImageDraw.Draw(img)
    for y in range(size):
        t = y / (size - 1)
        color = tuple(round(a + (b - a) * t) for a, b in zip(top, bottom))
        draw.line([(0, y), (size, y)], fill=color + (255,))
    return img


def rounded_mask(size: int, radius: float) -> Image.Image:
    big = Image.new("L", (size * SS, size * SS), 0)
    ImageDraw.Draw(big).rounded_rectangle([0, 0, size * SS - 1, size * SS - 1], radius=radius * SS, fill=255)
    return big.resize((size, size), Image.LANCZOS)


def ios_icon(art: Art, size: int = 1024) -> Image.Image:
    return art(size).convert("RGB")


def mac_icon(art: Art, size: int = 1024) -> Image.Image:
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    body = round(size * 824 / 1024)
    radius = round(size * 185 / 1024)
    offset = (size - body) // 2

    shadow = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        [offset, offset + size * 0.012, offset + body, offset + body + size * 0.012],
        radius=radius, fill=(0, 0, 0, 90),
    )
    canvas.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(size * 0.012)))

    body_art = art(body)
    body_art.putalpha(rounded_mask(body, radius))
    canvas.alpha_composite(body_art, (offset, offset))
    return canvas


def write_catalog(app: str, art: Art) -> None:
    catalog = ROOT / "apps" / app / "Shared" / "Assets.xcassets"
    iconset = catalog / "AppIcon.appiconset"
    iconset.mkdir(parents=True, exist_ok=True)

    images = []
    ios_icon(art).save(iconset / "icon-ios-1024.png")
    images.append({"filename": "icon-ios-1024.png", "idiom": "universal", "platform": "ios", "size": "1024x1024"})

    master = mac_icon(art)
    for points in (16, 32, 128, 256, 512):
        for scale in (1, 2):
            name = f"icon-mac-{points}@{scale}x.png"
            master.resize((points * scale, points * scale), Image.LANCZOS).save(iconset / name)
            images.append({"filename": name, "idiom": "mac", "scale": f"{scale}x", "size": f"{points}x{points}"})

    info = {"author": "xcode", "version": 1}
    (iconset / "Contents.json").write_text(json.dumps({"images": images, "info": info}, indent=2) + "\n")
    (catalog / "Contents.json").write_text(json.dumps({"info": info}, indent=2) + "\n")

    preview = Image.new("RGBA", (1100, 560), (240, 240, 240, 255))
    phone = art(512)
    phone.putalpha(rounded_mask(512, 115))
    preview.alpha_composite(phone, (24, 24))
    preview.alpha_composite(master.resize((512, 512), Image.LANCZOS), (564, 24))
    preview.convert("RGB").save(ROOT / "apps" / app / "icon-preview.png")

    print(f"Wrote {len(images)} icons to {iconset}")
