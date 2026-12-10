#!/usr/bin/env python3
"""Regenerates Student OS branding images (needs: pip install pillow).
Colours follow the Bangladesh flag: deep green #006A4E + red #F42A41.
Edit the constants, run `python3 tools/make-branding-assets.py`, rebuild the ISO."""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent / "config" / "includes.chroot"
GREEN, DARK, RED, WHITE = (0, 106, 78), (4, 38, 28), (244, 42, 65), (255, 255, 255)
FONT_BOLD = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
FONT_REG = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"

def font(path, size):
    try:
        return ImageFont.truetype(path, size)
    except OSError:
        return ImageFont.load_default()

def save(img, rel):
    p = ROOT / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    img.save(p, optimize=True)
    print("wrote", p.relative_to(ROOT.parent.parent), img.size)

def logo(size):
    """Rounded green square, red 'sun' disc, white open-book arc."""
    s = size * 4                      # draw big, shrink for smooth edges
    im = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.rounded_rectangle([0, 0, s - 1, s - 1], radius=int(s * 0.22), fill=GREEN)
    cx, cy, r = int(s * 0.5), int(s * 0.42), int(s * 0.22)
    d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=RED)
    # open book
    top, bot = int(s * 0.68), int(s * 0.80)
    d.polygon([(int(s * .16), top), (cx, top + int(s * .05)), (cx, bot + int(s * .05)), (int(s * .16), bot)], fill=WHITE)
    d.polygon([(int(s * .84), top), (cx, top + int(s * .05)), (cx, bot + int(s * .05)), (int(s * .84), bot)], fill=(225, 240, 235))
    return im.resize((size, size), Image.LANCZOS)

# --- wallpaper 1920x1080 ---
W, H = 1920, 1080
wp = Image.new("RGB", (W, H))
px = wp.load()
for y in range(H):
    for x in range(W):
        t = (x / W * 0.55 + y / H * 0.45)
        px[x, y] = tuple(int(DARK[i] + (GREEN[i] - DARK[i]) * t) for i in range(3))
ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
od = ImageDraw.Draw(ov)
od.ellipse([1180, 130, 1780, 730], fill=RED + (105,))         # soft red disc (flag motif)
wp = Image.alpha_composite(wp.convert("RGBA"), ov)
d = ImageDraw.Draw(wp)
d.text((140, 720), "Student OS", font=font(FONT_BOLD, 120), fill=WHITE)
d.text((148, 860), "1.0   -   Learn.  Focus.  Create.", font=font(FONT_REG, 44), fill=(207, 232, 223))
save(wp.convert("RGB"), "usr/share/backgrounds/studentos/student-os-wallpaper.png")

# --- logos / icons ---
save(logo(256), "etc/calamares/branding/studentos/studentos-logo.png")
save(logo(256), "usr/share/pixmaps/studentos-logo.png")

# installer icon = logo + white download arrow badge
K = 4                                   # supersample the badge so its edges are smooth
badge = Image.new("RGBA", (128 * K, 128 * K), (0, 0, 0, 0))
bd = ImageDraw.Draw(badge)
bd.ellipse([66 * K, 66 * K, 124 * K, 124 * K], fill=WHITE)
bd.polygon([(95 * K, 108 * K), (80 * K, 90 * K), (89 * K, 90 * K), (89 * K, 76 * K),
            (101 * K, 76 * K), (101 * K, 90 * K), (110 * K, 90 * K)], fill=GREEN)
ic = Image.alpha_composite(logo(128), badge.resize((128, 128), Image.LANCZOS))
save(ic, "usr/share/pixmaps/studentos-install.png")

# --- Calamares welcome art 457x300 (transparent) ---
w = Image.new("RGBA", (457, 300), (0, 0, 0, 0))
w.paste(logo(170), (143, 20), logo(170))
d = ImageDraw.Draw(w)
t = "Student OS 1.0"
f = font(FONT_BOLD, 30)
tw = d.textlength(t, font=f)
d.text(((457 - tw) / 2, 215), t, font=f, fill=GREEN)
t2 = "Light. Fast. Made for learning."
f2 = font(FONT_REG, 16)
tw2 = d.textlength(t2, font=f2)
d.text(((457 - tw2) / 2, 258), t2, font=f2, fill=(90, 110, 104))
save(w, "etc/calamares/branding/studentos/welcome.png")
