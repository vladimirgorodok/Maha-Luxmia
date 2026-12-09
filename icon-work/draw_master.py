"""Рисует иконку приложения 1024x1024: тёмно-синий радиальный фон,
циановое кольцо с насечками, две стрелки (10:05) и янтарный пивот.
Всё векторно-чётко (супер-сэмплинг), без артефактов генератора.
"""
import math
from PIL import Image, ImageDraw, ImageFilter

FS = 1024
SS = 2                      # супер-сэмплинг
S = FS * SS

CYAN = (86, 214, 232)
CYAN_SOFT = (198, 226, 236)
AMBER = (233, 158, 52)

BG_CENTER = (17, 33, 56)
BG_EDGE = (2, 5, 11)


def polar(cx, cy, r, deg):
    a = math.radians(deg - 90)
    return cx + r * math.cos(a), cy + r * math.sin(a)


def thick_line(d, p0, p1, width, fill, round_caps=True):
    d.line([p0, p1], fill=fill, width=int(round(width)))
    if round_caps:
        w = width / 2
        for p in (p0, p1):
            d.ellipse([p[0] - w, p[1] - w, p[0] + w, p[1] + w], fill=fill)


def background(size=FS):
    img = Image.new("RGB", (size, size), BG_EDGE)
    d = ImageDraw.Draw(img)
    steps = 220
    for i in range(steps, 0, -1):
        t = i / steps
        col = tuple(int(BG_EDGE[k] + (BG_CENTER[k] - BG_EDGE[k]) * (1 - t) ** 1.5)
                    for k in range(3))
        rad = 0.86 * size * t
        d.ellipse([size / 2 - rad, size / 2 - rad,
                   size / 2 + rad, size / 2 + rad], fill=col)
    return img.filter(ImageFilter.GaussianBlur(size / 28))


def emblem_layer(size=FS):
    """RGBA-слой с кольцом, насечками и стрелками + мягкое свечение."""
    scale = size / 1024.0
    ss = SS if size >= 512 else 1
    work = size * ss
    layer = Image.new("RGBA", (work, work), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    cx = cy = work / 2
    k = work / 1024.0 * scale / scale * (1024.0 / 1024.0)  # = work/1024

    R = 300 * k                 # радиус осевой линии кольца
    ring_w = 40 * k

    d.ellipse([cx - R, cy - R, cx + R, cy + R], outline=CYAN + (255,),
              width=int(ring_w))

    for i in range(12):
        deg = i * 30
        long = (i % 3 == 0)
        r0 = R - ring_w / 2 - 16 * k
        r1 = r0 - (52 if long else 30) * k
        w = (23 if long else 16) * k
        thick_line(d, polar(cx, cy, r0, deg), polar(cx, cy, r1, deg), w,
                   CYAN + (255,))

    # минутная (янтарная) на 1 час, часовая (светлая) на 10 часов
    minute_tip = polar(cx, cy, 236 * k, 32)
    hour_tip = polar(cx, cy, 150 * k, 300)
    thick_line(d, (cx, cy), hour_tip, 46 * k, CYAN_SOFT + (255,))
    thick_line(d, (cx, cy), minute_tip, 34 * k, AMBER + (255,))

    # пивот
    hub = 26 * k
    d.ellipse([cx - hub, cy - hub, cx + hub, cy + hub], fill=AMBER + (255,))

    # свечение под эмблемой
    glow = layer.filter(ImageFilter.GaussianBlur(16 * k * ss))
    out = Image.new("RGBA", (work, work), (0, 0, 0, 0))
    out = Image.alpha_composite(out, glow.point(lambda v: int(v * 0.55)))
    out = Image.alpha_composite(out, layer)

    if ss > 1:
        out = out.resize((size, size), Image.LANCZOS)
    return out


def main():
    bg = background(FS).convert("RGBA")
    em = emblem_layer(FS)
    out = Image.alpha_composite(bg, em).convert("RGB")
    out.save("icon-master.png")
    print("icon-master.png")


if __name__ == "__main__":
    main()
