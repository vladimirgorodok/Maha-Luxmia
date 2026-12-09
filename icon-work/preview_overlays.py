"""Макет оверлеев 1:1 с ClockView.drawOverlays (unit-масштабирование).

python3 preview_overlays.py 2000x1200 1.0
"""
import math
import sys

from PIL import Image, ImageDraw, ImageFont

FONT_PATH = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONT_BOLD = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"

spec = sys.argv[1] if len(sys.argv) > 1 else "1080x2400"
W, H = (int(v) for v in spec.split("x"))
DENS = float(sys.argv[2]) if len(sys.argv) > 2 else 2.625
NAME = sys.argv[3] if len(sys.argv) > 3 else "Vladim..."

BG_CENTER, BG_EDGE = (11, 18, 34), (3, 5, 11)
TEXT = (232, 240, 255)
ACCENT = (127, 176, 255)
AMBER = (255, 196, 107)
MUTED = (160, 175, 195)


def dp(v):
    return v * DENS


def font(size, bold=False):
    return ImageFont.truetype(FONT_BOLD if bold else FONT_PATH, max(6, int(size)))


def metrics(f):
    a, de = f.getmetrics()
    return a, de


def text_h(f):
    a, de = metrics(f)
    return a + de


def baseline(top, f):
    a, _ = metrics(f)
    return top + a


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
f_lab_dial = font(dp(26) * 1.6)
f_maj_dial = font(dp(42) * 1.6, True)
for i in range(12):
    a = math.radians(i * 30 - 90)
    x, y = cx + math.cos(a) * radius * 1.13, cy + math.sin(a) * radius * 1.13
    d.text((x, y), "12" if i == 0 else str(i), fill=TEXT, anchor="mm",
           font=f_maj_dial if i % 3 == 0 else f_lab_dial)
for ang, ln, w in ((300, .78, 9), (32, .90, 6)):
    a = math.radians(ang - 90)
    d.line([cx, cy, cx + math.cos(a) * radius * ln, cy + math.sin(a) * radius * ln],
           fill=TEXT, width=max(2, int(dp(w))))
d.ellipse([cx - dp(11), cy - dp(11), cx + dp(11), cy + dp(11)], fill=ACCENT)


def ellipsize(text, f, maxw):
    if d.textlength(text, font=f) <= maxw:
        return text
    while text and d.textlength(text + "…", font=f) > maxw:
        text = text[:-1]
    return text + "…"


def card(box, radius):
    d.rounded_rectangle(box, radius=radius, fill=(18, 24, 38), outline=(52, 74, 104), width=2)


def sun_icon(x, y, r, color=AMBER, w=2):
    d.ellipse([x - r, y - r, x + r, y + r], outline=color, width=w)
    for k in range(8):
        a = math.radians(k * 45)
        d.line([x + math.cos(a) * r * 1.5, y + math.sin(a) * r * 1.5,
                x + math.cos(a) * r * 2.0, y + math.sin(a) * r * 2.0], fill=color, width=w)


def wifi_icon(x, y, r, w=2):
    for i in range(3):
        rr_ = r * (1 - 0.16 * i)
        d.arc([x - rr_, y - rr_ + i * r * 0.2, x + rr_, y + rr_ * 1.6], -140, -40,
              fill=ACCENT, width=w)
    d.ellipse([x - r * .17, y + r * .55, x + r * .17, y + r * .55 + r * .34], fill=ACCENT)


def battery_icon(x, y, w, h, pct, lw=2):
    d.rounded_rectangle([x, y, x + w, y + h], radius=h * .32, outline=(126, 227, 139), width=lw)
    d.rounded_rectangle([x + w + h * .12, y + h * .28, x + w + h * .32, y + h * .72],
                        radius=h * .12, fill=(126, 227, 139))
    fillw = max(0, (w - h * .4) * pct / 100)
    if fillw:
        d.rounded_rectangle([x + h * .2, y + h * .2, x + h * .2 + fillw, y + h * .8],
                            radius=h * .22, fill=(126, 227, 139))


# ---------------- drawOverlays ----------------
landscape = W > H
short_side = min(W, H)
margin = max(dp(12), short_side * 0.018)
left, right = margin, W - margin
top, bottom = margin, H - margin
gap = margin * 0.9
half = (right - left - gap) / 2
card_width = min(half, W * (0.345 if landscape else 0.46))


def weather_card(l, t, w):
    unit = w / 20.0
    pad = unit * 0.6
    inner = w - pad * 2
    pad_top, pad_bot = unit * 0.6, unit * 0.55
    g = unit * 0.16

    f_temp = font(unit * 2.15, True)
    f_desc = font(unit * 0.62)
    temp_h = text_h(f_temp)
    line_h = text_h(f_desc)
    icon = unit * 1.25
    head = max(icon, temp_h)
    forecast_h = unit * 2.35
    before_sun = unit * 0.5
    sun_h = unit * 1.9
    content = (head + g + line_h + g + line_h + g + line_h
               + g + forecast_h + before_sun + sun_h)
    ch = pad_top + content + pad_bot
    card([l, t, l + w, t + ch], unit * 0.75)

    y = t + pad_top
    sx, sy = l + pad + icon / 2, y + head / 2
    for i in range(3):
        a = math.radians(i * 60)
        d.line([sx - math.cos(a) * icon / 2.4, sy - math.sin(a) * icon / 2.4,
                sx + math.cos(a) * icon / 2.4, sy + math.sin(a) * icon / 2.4],
               fill=(200, 220, 240), width=max(2, int(unit * 0.12)))
    d.text((l + pad + icon + unit * 0.3, y + head / 2), "-3°", fill=TEXT, anchor="lm", font=f_temp)
    y += head + g

    d.text((l + pad, baseline(y, f_desc)), "Снег", fill=(235, 242, 252), font=f_desc, anchor="ls")
    y += line_h + g
    d.text((l + pad, baseline(y, f_desc)),
           ellipsize("Солнечногорский р-н", f_desc, inner - unit * 1.4),
           fill=MUTED, font=f_desc, anchor="ls")
    y += line_h + g
    d.text((l + pad, baseline(y, f_desc)), "Макс -1°  Мин -5°",
           fill=(200, 214, 232), font=f_desc, anchor="ls")
    y += line_h + g

    col = min(unit * 2.0, inner / 4)
    block_w = col * 4
    block_left = l + pad + (inner - block_w) / 2
    f_lab, f_val = font(unit * 0.43), font(unit * 0.46)
    lab_h, val_h = text_h(f_lab), text_h(f_val)
    icon_s = min(unit * 0.82, forecast_h - lab_h - val_h - unit * 0.25)
    yy = y
    for i in range(4):
        ccx = block_left + col * i + col / 2
        d.text((ccx, baseline(yy, f_lab)), ["Ср", "Чт", "Пт", "Сб"][i],
               fill=MUTED, font=f_lab, anchor="ms")
        yy2 = yy + lab_h + unit * 0.08
        d.ellipse([ccx - icon_s / 2, yy2, ccx + icon_s / 2, yy2 + icon_s],
                  outline=(200, 220, 240), width=2)
        d.text((ccx, baseline(yy2 + icon_s + unit * 0.06, f_val)), f"{1 - i}° -{5 + i}°",
               fill=TEXT, font=f_val, anchor="ms")
    y += forecast_h + g + before_sun

    f_lab2, f_val2 = font(unit * 0.43), font(unit * 0.58, True)
    lab2 = text_h(f_lab2)
    center = l + pad + inner / 2
    d.text((l + pad, baseline(y, f_lab2)), "Восход", fill=MUTED, font=f_lab2, anchor="ls")
    d.text((l + pad, baseline(y + lab2 + unit * 0.12, f_val2)), "08:50",
           fill=ACCENT, font=f_val2, anchor="ls")
    d.text((l + pad + inner, baseline(y, f_lab2)), "Закат", fill=MUTED, font=f_lab2, anchor="rs")
    d.text((l + pad + inner, baseline(y + lab2 + unit * 0.08, f_val2)), "15:56",
           fill=TEXT, font=f_val2, anchor="rs")
    sun_icon(center, y + lab2 / 2, unit * 0.62 * .17, w=max(2, int(unit * .07)))
    bar_y = y + lab2 + unit * 0.85
    for k in range(120):
        t2 = k / 119
        c = (int(ACCENT[0] * (1 - t2) + AMBER[0] * t2),
             int(ACCENT[1] * (1 - t2) + AMBER[1] * t2),
             int(ACCENT[2] * (1 - t2) + AMBER[2] * t2))
        d.line([l + pad + inner * t2, bar_y, l + pad + inner * (t2 + 1 / 119), bar_y],
               fill=c, width=max(2, int(unit * .1)))
    return ch


def time_card(l, t, w):
    unit = w / 20.0
    pad = unit * 0.6
    f_time = font(unit * 2.8, True)
    f_day, f_date = font(unit * 0.72), font(unit * 0.62)
    th, dh, dath = text_h(f_time), text_h(f_day), text_h(f_date)
    ch = pad * 2 + th + unit * 0.16 + dh + unit * 0.1 + dath
    card([l, t, l + w, t + ch], unit * 0.75)
    line = t + pad
    d.text((l + pad, baseline(line, f_time)), "17:11", fill=TEXT, font=f_time, anchor="ls")
    line += th + unit * 0.16
    d.text((l + pad, baseline(line, f_day)), "Среда", fill=(200, 212, 230), font=f_day, anchor="ls")
    line += dh + unit * 0.1
    d.text((l + pad, baseline(line, f_date)), "09.12.2026", fill=MUTED, font=f_date, anchor="ls")
    return ch


def status_pills(m, name, pill_top):
    unit = max(dp(12), min(W, H) / 62.0)
    ph = unit * 2.2
    f = font(unit * 0.88)
    wifi_w = min(W * 0.30, unit * 3.2 + d.textlength(name, font=f))
    bat_w = unit * 5.6
    le, re = m, W - m

    d.rounded_rectangle([le, pill_top, le + wifi_w, pill_top + ph], radius=ph / 2,
                        fill=(18, 24, 38), outline=(52, 74, 104), width=2)
    wifi_icon(le + unit, pill_top + ph / 2, unit * 0.84, w=max(2, int(unit * .12)))
    d.text((le + unit * 2.1, pill_top + ph / 2), ellipsize(name, f, wifi_w - unit * 2.7),
           fill=TEXT, anchor="lm", font=f)

    d.rounded_rectangle([re - bat_w, pill_top, re, pill_top + ph], radius=ph / 2,
                        fill=(18, 24, 38), outline=(52, 74, 104), width=2)
    battery_icon(re - bat_w + unit * .85, pill_top + unit * .68,
                 unit * 1.65, unit * .9, 100, lw=max(2, int(unit * .1)))
    d.text((re - bat_w + unit * 2.9, pill_top + ph / 2), "100%",
           fill=TEXT, anchor="lm", font=f)


def moon_card(l, t, w):
    unit = w / 8.6
    ph = unit * 4.9
    card([l, t, l + w, t + ph], unit * 1.0)
    size = unit * 1.75
    mcx, mcy = l + w / 2, t + unit * 0.55 + size / 2
    d.ellipse([mcx - size / 2, mcy - size / 2, mcx + size / 2, mcy + size / 2], fill=(52, 60, 78))
    d.pieslice([mcx - size / 2, mcy - size / 2, mcx + size / 2, mcy + size / 2],
               90, 270, fill=(232, 240, 255))
    f_name, f_det = font(unit * 0.72), font(unit * 0.56)
    inner = w - unit * 1.1
    name_top = mcy + size / 2 + unit * 0.3
    d.text((mcx, baseline(name_top, f_name)), ellipsize("Новолуние", f_name, inner),
           fill=TEXT, font=f_name, anchor="ms")
    det_top = name_top + text_h(f_name) + unit * 0.16
    d.text((mcx, baseline(det_top, f_det)),
           ellipsize("0% · полнолуние 15 дн.", f_det, inner), fill=MUTED, font=f_det, anchor="ms")


wb = weather_card(left, top, card_width)
tb = time_card(right - card_width, top, card_width)
status_pills(margin, NAME, top + max(wb, tb) + margin * 0.6)

moon_w = min(card_width * 0.52, W * 0.13)
moon_card(left, bottom - moon_w * 0.92, moon_w)

gs = max(dp(14), min(W, H) / 90.0)
gx, gy = right - gs * 2, bottom - dp(56)
d.ellipse([gx - gs, gy - gs, gx + gs, gy + gs], outline=(150, 170, 200), width=3)

name = "preview-landscape.png" if landscape else "preview-portrait.png"
img.save(name)
img.resize((W // 2, H // 2), Image.LANCZOS).save(name.replace(".png", "-small.png"))
print(name, "size", (W, H), "card", round(card_width), "px", "unit@weather",
      round(card_width / 21.0, 1), "px")
