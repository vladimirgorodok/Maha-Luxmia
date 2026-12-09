"""Финал: master 1024, legacy mipmap-* и foreground для adaptive icon.

Эмблема рисуется в draw_master.py (векторно, с супер-сэмплингом),
здесь она только масштабируется и кладётся на фон.
"""
import os
from PIL import Image, ImageDraw
import draw_master as dm

RES = os.path.abspath("../app/src/main/res")
FS = 1024

LEGACY_EMBLEM = 0.74   # доля ширины иконки, которую занимает эмблема
ADAPTIVE_EMBLEM = 0.60  # safe zone: 66dp из 108dp


def compose(size, with_bg, emblem_ratio):
    """size — выходной размер; emblem_ratio — доля ширины под эмблему."""
    ss = 2 if size >= 256 else 1
    work = size * ss

    if with_bg:
        base = dm.background(work).convert("RGBA")
    else:
        base = Image.new("RGBA", (work, work), (0, 0, 0, 0))

    # эмблема рендерится на канве, где она занимает ~69% ширины,
    # поэтому поправляем масштаб под нужный ratio
    em = dm.emblem_layer(work)
    target = int(work * emblem_ratio / 0.69)
    if target != work:
        em = em.resize((target, target), Image.LANCZOS)
        canvas = Image.new("RGBA", (work, work), (0, 0, 0, 0))
        off = (work - target) // 2
        canvas.alpha_composite(em, (off, off))
        em = canvas

    out = Image.alpha_composite(base, em)
    return out.resize((size, size), Image.LANCZOS)


def round_mask(px, ss=4):
    m = Image.new("L", (px * ss, px * ss), 0)
    ImageDraw.Draw(m).ellipse([0, 0, px * ss - 1, px * ss - 1], fill=255)
    return m.resize((px, px), Image.LANCZOS)


def main():
    master = compose(FS, True, LEGACY_EMBLEM)
    master.convert("RGB").save(os.path.join(os.path.dirname(__file__), "icon-master.png"))

    for d, px in {"mdpi": 48, "hdpi": 72, "xhdpi": 96,
                  "xxhdpi": 144, "xxxhdpi": 192}.items():
        out = os.path.join(RES, f"mipmap-{d}")
        os.makedirs(out, exist_ok=True)
        legacy = compose(px, True, LEGACY_EMBLEM).convert("RGB")
        legacy.save(os.path.join(out, "ic_launcher.png"), optimize=True)

        rnd = compose(px, True, LEGACY_EMBLEM)
        rnd.putalpha(round_mask(px))
        rnd.save(os.path.join(out, "ic_launcher_round.png"), optimize=True)

    for d, px in {"mdpi": 108, "hdpi": 162, "xhdpi": 216,
                  "xxhdpi": 324, "xxxhdpi": 432}.items():
        out = os.path.join(RES, f"mipmap-{d}")
        os.makedirs(out, exist_ok=True)
        fg = compose(px, False, ADAPTIVE_EMBLEM)
        fg.save(os.path.join(out, "ic_launcher_foreground.png"), optimize=True)

    print("ok")


if __name__ == "__main__":
    main()
