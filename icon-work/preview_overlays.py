"""Точный макет оверлеев, повторяющий геометрию ClockView.drawOverlays.

Все размеры в dp, как в Java; dp(d) = d * density.
Проверяем: телефон 1080x2400 (портрет) и планшет 1600x2560 (ландшафт).
"""
import math
import sys

from PIL import Image, ImageDraw, ImageFont

DENS = float(sys.argv[2]) if len(sys.argv) > 2 else 2.625
W, H = (int(v) for v in (sys.argv[1].split("x") if len(sys.argv) > 1 else "1080x2400".split("x")))

BG_CENTER, BG_EDGE = (11, 18, 34), (3, 5, 11)
TEXT = (232, 240, 255)
ACCENT = (127, 176, 255)
AMBER = (255, 196, 107)
MUTED = (160, 175, 195)


def dp(v):
    return v * DENS


img = Image.new("RGB", (W, H), BG_EDGE)
d = ImageDraw.Draw(img)
for i in range(220, 0, -1):
    t = i / 220
    col = tuple(int(BG_EDGE[k] + (BG_CENTER[k] - BG_EDGE[k]) * (1 - t)) for k in range(3))
    rad = 0.86 * max(W, H) * t
    d.ellipse([W / 2 - rad, H / 2 - rad, W / 2 + rad, H / 2 + rad], fill=col)

cx, cy = W / 2, H / 2
radius = min(W, H) / 2 - dp(78)
if radius < dp(60):
    radius = min(W, H) * 0.36
d.ellipse([cx - radius, cy - radius, cx + radius, cy + radius], outline=ACCENT, width=4)
for i in range(60):
    a = math.radians(i * 6 - 90)
    r1 = radius * (.94 if i % 5 else .88)
    d.line([cx + math.cos(a) * r1, cy + math.sin(a) * r1,
            cx + math.cos(a) * radius * .985, cy + math.sin(a) * radius * .985],
           fill=(140, 180, 230), width=max(1, int(dp(1.3))))
for i in range(12):
    a = math.radians(i * 30 - 90)
    x, y = cx + math.cos(a) * radius * 1.13, cy + math.sin(a) * radius * 1.13
    d.text((x, y), "12" if i == 0 else str(i), fill=TEXT, anchor="mm",
           font=ImageFont.load_default(size=int(dp(26 if i % 3 else 42))))
for ang, ln, w in ((300, .78, 9), (32, .90, 6)):
    a = math.radians(ang - 90)
    d.line([cx, cy, cx + math.cos(a) * radius * ln, cy + math.sin(a) * radius * ln],
           fill=TEXT, width=int(dp(w)))
d.ellipse([cx - dp(11), cy - dp(11), cx + dp(11), cy + dp(11)], fill=ACCENT)
d.ellipse([cx - dp(3.5), cy - dp(3.5), cx + dp(3.5), cy + dp(3.5)], fill=AMBER)


def font(size):
    return ImageFont.load_default(size=max(8, int(size)))


def text_h(txt, f):
    b = d.textbbox((0, 0), txt, font=f)
    return b[3] - b[1]


def ellipsize(text, f, maxw):
    if d.textlength(text, font=f) <= maxw:
        return text
    while text and d.textlength(text + "…", font=f) > maxw:
        text = text[:-1]
    return text + "…"


def card(box):
    d.rounded_rectangle(box, radius=dp(18), fill=(18, 24, 38), outline=(52, 74, 104), width=2)


def sun_icon(x, y, r, color=AMBER):
    d.ellipse([x - r, y - r, x + r, y + r], outline=color, width=2)
    for k in range(8):
        a = math.radians(k * 45)
        d.line([x + math.cos(a) * r * 1.5, y + math.sin(a) * r * 1.5,
                x + math.cos(a) * r * 2.0, y + math.sin(a) * r * 2.0], fill=color, width=2)


def wifi_icon(x, y, r):
    for i in range(3):
        rr_ = r * (1 - 0.16 * i)
        d.arc([x - rr_, y - rr_ + i * dp(2), x + rr_, y + rr_ * 1.6], -140, -40,
              fill=ACCENT, width=2)
    d.ellipse([x - r * .17, y + r * .55, x + r * .17, y + r * .55 + r * .34], fill=ACCENT)


def battery_icon(x, y, w, h, pct):
    d.rounded_rectangle([x, y, x + w, y + h], radius=h * .32, outline=(126, 227, 139), width=2)
    d.rounded_rectangle([x + w + dp(1.4), y + h * .28, x + w + dp(3.8), y + h * .72],
                        radius=dp(1), fill=(126, 227, 139))
    fillw = max(0, (w - dp(4.4)) * pct / 100)
    if fillw:
        d.rounded_rectangle([x + dp(2.2), y + dp(2.2), x + dp(2.2) + fillw, y + h - dp(2.2)],
                            radius=h * .22, fill=(126, 227, 139))


# ---------- drawOverlays ----------
wide = W >= dp(600)
margin = dp(20 if wide else 12)
left = margin
right = W - margin
top = margin
bottom = H - margin

gap = dp(18 if wide else 8)
card_w = (right - left - gap) / 2


def weather_card(l, t, w):
    pad = dp(12)
    inner = w - pad * 2
    temp_size = dp(40 if w >= dp(240) else 30)
    desc_size = dp(13 if w >= dp(240) else 11.5)
    pad_top, pad_bot = dp(12), dp(10)
    icon = dp(38 if w >= dp(240) else 28)
    gapc = dp(4)

    f_temp, f_desc = font(temp_size), font(desc_size)
    temp_h = text_h("-1°", f_temp)
    line_h = text_h("Снег", f_desc)
    head = max(icon, temp_h)
    forecast_h = dp(46)
    sun_h = dp(16 + 16 + 10)
    content = head + gapc + line_h + gapc + line_h + gapc + line_h + forecast_h + sun_h
    ch = pad_top + content + pad_bot

    card([l, t, l + w, t + ch])

    y = t + pad_top
    # снежинка
    sx, sy = l + pad + icon / 2, y + head / 2
    for i in range(3):
        a = math.radians(i * 60)
        d.line([sx - math.cos(a) * icon / 2.4, sy - math.sin(a) * icon / 2.4,
                sx + math.cos(a) * icon / 2.4, sy + math.sin(a) * icon / 2.4],
               fill=(200, 220, 240), width=3)
    d.text((l + pad + icon + dp(8), y + head / 2), "-1°", fill=TEXT, anchor="lm", font=f_temp)
    y += head + gapc

    d.text((l + pad, y), "Снег", fill=(235, 242, 252), font=f_desc)
    y += line_h + gapc
    d.text((l + pad, y), ellipsize("Москва", f_desc, inner - dp(22)), fill=MUTED, font=f_desc)
    y += line_h + gapc
    d.text((l + pad, y), "Макс 2°  Мин -4°", fill=(200, 214, 232), font=f_desc)
    y += line_h + gapc

    # прогноз
    col = inner / 4
    f_lab, f_val = font(dp(9.5)), font(dp(10))
    lab_h, val_h = text_h("Пн", f_lab), text_h("2° -4°", f_val)
    icon_s = min(dp(17), forecast_h - lab_h - val_h - dp(6))
    yy = y
    for i in range(4):
        ccx = l + pad + col * i + col / 2
        d.text((ccx, yy), ["Пн", "Вт", "Ср", "Чт"][i], fill=MUTED, font=f_lab, anchor="ma")
        d.ellipse([ccx - icon_s / 2, yy + lab_h + dp(2), ccx + icon_s / 2,
                   yy + lab_h + dp(2) + icon_s], outline=(200, 220, 240), width=2)
        d.text((ccx, yy + lab_h + dp(3) + icon_s), f"{2 - i}° -{4 + i}°",
               fill=TEXT, font=f_val, anchor="ma")
    y += forecast_h

    # восход/закат
    f_lab2, f_val2 = font(dp(11)), font(dp(13))
    lab2 = text_h("Восход", f_lab2)
    center = l + pad + inner / 2
    off = min(dp(15) * 2.4, inner * 0.22)
    d.text((l + pad, y), "Восход", fill=MUTED, font=f_lab2)
    d.text((l + pad, y + lab2 + dp(1)), "08:34", fill=ACCENT, font=f_val2)
    d.text((l + pad + inner, y), "Закат", fill=MUTED, font=f_lab2, anchor="ra")
    d.text((l + pad + inner, y + lab2 + dp(1)), "16:02", fill=TEXT, font=f_val2, anchor="ra")
    sun_icon(center, y + lab2 / 2, dp(15) * .17)
    bar_y = y + lab2 + dp(19)
    for k in range(80):
        t2 = k / 79
        c = (int(ACCENT[0] * (1 - t2) + AMBER[0] * t2),
             int(ACCENT[1] * (1 - t2) + AMBER[1] * t2),
             int(ACCENT[2] * (1 - t2) + AMBER[2] * t2))
        d.line([l + pad + inner * t2, bar_y, l + pad + inner * (t2 + 1 / 79), bar_y],
               fill=c, width=max(2, int(dp(2))))
    return ch


def time_card(l, t, w):
    pad = dp(12)
    f_time = font(dp(44 if w >= dp(240) else 34))
    f_day, f_date = font(dp(15)), font(dp(13))
    th, dh, dath = text_h("03:52", f_time), text_h("Вторник", f_day), text_h("09.12.2026", f_date)
    ch = pad * 2 + th + dp(2) + dh + dp(2) + dath
    card([l, t, l + w, t + ch])
    d.text((l + pad, t + pad), "03:52", fill=TEXT, font=f_time)
    d.text((l + pad, t + pad + th + dp(2)), "Вторник", fill=(200, 212, 230), font=f_day)
    d.text((l + pad, t + pad + th + dp(2) + dh + dp(2)), "09.12.2026", fill=MUTED, font=f_date)
    return ch


def status_pills(m):
    ph, pw = dp(28), dp(84)
    shoulder = cy - radius * 0.72
    py = shoulder - ph / 2
    le, re = m, W - m

    d.rounded_rectangle([le, py, le + pw, py + ph], radius=ph / 2, fill=(18, 24, 38),
                        outline=(52, 74, 104), width=2)
    wifi_icon(le + dp(12), py + ph / 2, dp(10))
    f = font(dp(11))
    d.text((le + dp(26), py + ph / 2), ellipsize("DomNet", f, pw - dp(40)),
           fill=TEXT, anchor="lm", font=f)

    d.rounded_rectangle([re - pw, py, re, py + ph], radius=ph / 2, fill=(18, 24, 38),
                        outline=(52, 74, 104), width=2)
    battery_icon(re - pw + dp(10), py + dp(8.5), dp(19), dp(11), 85)
    d.text((re - pw + dp(34), py + ph / 2), "85%", fill=TEXT, anchor="lm", font=f)


def moon_card(l, t, w):
    ph = dp(62)
    card([l, t, l + w, t + ph])
    size = dp(36)
    mcx, mcy = l + dp(12) + size / 2, t + ph / 2
    d.ellipse([mcx - size / 2, mcy - size / 2, mcx + size / 2, mcy + size / 2],
              fill=(52, 60, 78))
    # убывающий серп: освещённая левая часть
    d.pieslice([mcx - size / 2, mcy - size / 2, mcx + size / 2, mcy + size / 2],
               90, 270, fill=(232, 240, 255))
    f_name, f_det = font(dp(14)), font(dp(11))
    th, dh = text_h("Убывающий серп", f_name), text_h("12%", f_det)
    block = t + (ph - th - dh - dp(3)) / 2
    tx = l + dp(12) + size + dp(10)
    maxw = w - size - dp(12) * 3
    d.text((tx, block), ellipsize("Убывающий серп", f_name, maxw), fill=TEXT, font=f_name)
    d.text((tx, block + th + dp(3)),
           ellipsize("12%  ·  полнолуние 14 дн.", f_det, maxw), fill=MUTED, font=f_det)


ch_w = weather_card(left, top, card_w)
time_card(right - card_w, top, card_w)
status_pills(margin)

moon_h = dp(62)
moon_w = min(card_w * 1.38, (right - left) - dp(56))
moon_card(left, bottom - moon_h, moon_w)

# шестерёнка
gx, gy = right - dp(14), bottom - dp(14)
d.ellipse([gx - dp(10), gy - dp(10), gx + dp(10), gy + dp(10)], outline=(150, 170, 200), width=3)

out = "preview-overlays.png"
img.save(out)
small = img.resize((img.width // 3, img.height // 3), Image.LANCZOS)
small.save("preview-overlays-small.png")
print(out, img.size, "weather h", round(ch_w / DENS), "dp; pills shoulder y",
      round((cy - radius * .72) / DENS), "dp")
