"""Draws the SubscriptionTracker ("Renewals") app icon.

Design (from ui-designer): three stacked rounded cards on a green-to-teal gradient,
the front card showing a colored tile, a name bar and a price bar, like a list of
subscriptions with the next one in front.

Usage: python scripts/make_renewals_icon.py
"""

from PIL import Image, ImageDraw, ImageFilter

from iconkit import SS, gradient, write_catalog

TOP = (52, 199, 89)      # #34C759
BOTTOM = (0, 128, 118)   # #008076
GREEN = (26, 164, 104)   # #1AA468
BAR = (214, 226, 222)    # #D6E2DE


def art(size: int) -> Image.Image:
    img = gradient(size, TOP, BOTTOM)
    big = size * SS
    k = big / 1024  # design units -> supersampled pixels

    def box(x0, y0, x1, y1):
        return [x0 * k, y0 * k, x1 * k, y1 * k]

    # Back and middle cards on one layer (later pixels replace earlier ones, so no double alpha).
    back = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    d = ImageDraw.Draw(back)
    d.rounded_rectangle(box(312, 232, 712, 552), radius=64 * k, fill=(255, 255, 255, 89))
    d.rounded_rectangle(box(252, 308, 772, 628), radius=72 * k, fill=(255, 255, 255, 153))

    shadow = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(box(192, 404, 832, 804), radius=80 * k, fill=(0, 60, 50, 70))
    shadow = shadow.filter(ImageFilter.GaussianBlur(18 * k))

    front = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    d = ImageDraw.Draw(front)
    d.rounded_rectangle(box(192, 392, 832, 792), radius=80 * k, fill=(255, 255, 255, 255))
    d.rounded_rectangle(box(256, 524, 392, 660), radius=38 * k, fill=GREEN + (255,))
    d.rounded_rectangle(box(440, 540, 768, 584), radius=22 * k, fill=BAR + (255,))
    d.rounded_rectangle(box(440, 608, 648, 652), radius=22 * k, fill=GREEN + (255,))

    layer = back
    layer.alpha_composite(shadow)
    layer.alpha_composite(front)
    img.alpha_composite(layer.resize((size, size), Image.LANCZOS))
    return img


if __name__ == "__main__":
    write_catalog("SubscriptionTracker", art)
