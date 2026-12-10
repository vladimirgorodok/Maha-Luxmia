"""Макет 1:1 с ClockView (актуальная геометрия).

python3 preview_overlays.py 2000x1250 1.0 "Vladimir Tab"
"""
import math
import sys

from PIL import Image, ImageDraw, ImageFont

FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONT_B = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"

spec = sys.argv[1] if len(sys.argv) > 1 else "2000x1250"
W, H = (int(v) for v in spec.split("x"))
DENS = float(sys.argv[2]) if len(sys.argv) > 2 else 1.0
WIFI = sys.argv[3] if len(sys.argv) > 3 else "Vladimir Tab"

TEXT, ACCENT, AMBER, MUTED = (232, 240, 255), (127, 176, 255), (255, 196, 107), (160, 175, 195)
BG_C, BG_E = (11, 18, 34), (3, 5, 11)

DP = DENS
U = max(16 * DP, min(W, H) / 28.0)


def font(size, bold=False):
    return ImageFont.truetype(FONT_B if bold else FONT, max(6, int(round(size))))


def th(f):
    a, de = f.getmetrics()
    return a + de


def bl(top, f):
    a, _ = f.getmetrics()
    return top + a


img = Image.new("RGB", (W, H), BG_E)
d = ImageDraw.Draw(img)
for i in range(220, 0, -1):
    t = i / 220
    col = tuple(int(BG_E[k] + (BG_C[k] - BG_E[k]) * (1 - t)) for k in range(3))
    rad = 0.75 * max(W, H) * t
    d.ellipse([W / 2 - rad, H / 2 - rad, W / 2 + rad, H / 2 + rad], fill=col)

landscape = W > H
margin = U * 0.55
left, right = margin, W - margin
top, bottom = margin, H - margin

# ---- radius/weather (как dialRadius + weatherCardWidth) ----
def dial_no_card(W, H):
    return max(60 * DP, (min(W, H) / 2.0 - 30 * DP) / 1.13)

def weather_w(W, H):
    if W > H:
        strip = (W / 2.0 - dial_no_card(W, H) * 1.13 - U * 0.5) - left
        return max(strip, max(200 * DP, U * 6.4))
    return min(W * 0.30, U * 9.5)

weather_w_val = weather_w(W, H)
# height measure
_pad = U * 0.6; _gap = U * 0.14
_temp_h = (U * 1.4) * 1.30; _line_h = (U * 0.42) * 1.30
_head = max(U * 1.0, _temp_h)
_fc = 4 * U * 1.05
_content = _head + _gap + _line_h + _gap + _line_h + _gap + _line_h + _gap + _fc + U * 0.5 + U * 1.75
weather_h_est = _pad * 2 + _content
_corner = math.hypot(W / 2.0 - (left + weather_w_val), H / 2.0 - (top + weather_h_est))
_clear = (_corner - U * 0.45) / 1.13
radius = min(dial_no_card(W, H), _clear) if _clear > 60 * DP else dial_no_card(W, H)
ring = radius * 1.13
gap = U * 0.5

cx, cy = W / 2, H / 2
d.ellipse([cx - radius, cy - radius, cx + radius, cy + radius], outline=ACCENT, width=4)
for i in range(60):
    a = math.radians(i * 6 - 90)
    r1 = radius * (.94 if i % 5 else .88)
    d.line([cx + math.cos(a) * r1, cy + math.sin(a) * r1,
            cx + math.cos(a) * radius * .985, cy + math.sin(a) * radius * .985],
           fill=(140, 180, 230), width=max(1, int(1.3 * DENS)))
f_lab = font(26 * DP * 1.15)
f_maj = font(42 * DP * 1.15, True)
for i in range(12):
    a = math.radians(i * 30 - 90)
    x, y = cx + math.cos(a) * ring, cy + math.sin(a) * ring
    d.text((x, y), "12" if i == 0 else str(i), fill=TEXT, anchor="mm",
           font=f_maj if i % 3 == 0 else f_lab)
d.ellipse([cx - 11 * DENS, cy - 11 * DENS, cx + 11 * DENS, cy + 11 * DENS], fill=ACCENT)


def ellipsize(text, f, maxw):
    if d.textlength(text, font=f) <= maxw:
        return text
    while text and d.textlength(text + "…", font=f) > maxw:
        text = text[:-1]
    return text + "…"


def card(box, r):
    d.rounded_rectangle(box, radius=r, fill=(18, 24, 38), outline=(52, 74, 104), width=2)


def sun_icon(x, y, r, w=2):
    d.ellipse([x - r, y - r, x + r, y + r], outline=AMBER, width=w)
    for k in range(8):
        a = math.radians(k * 45)
        d.line([x + math.cos(a) * r * 1.5, y + math.sin(a) * r * 1.5,
                x + math.cos(a) * r * 2.0, y + math.sin(a) * r * 2.0], fill=AMBER, width=w)


def wifi_icon(x, bottom, r, w):
    dot_r = max(1.5 * DENS, r * 0.14)
    d.ellipse([x - dot_r, bottom - dot_r * 2, x + dot_r, bottom], fill=ACCENT)
    dot_y = bottom - dot_r
    for i in range(3):
        rr_ = r * (1 - 0.28 * i)
        d.arc([x - rr_, dot_y - rr_, x + rr_, dot_y + rr_], 225, 315, fill=ACCENT, width=w)


def battery_icon(x, y, w, h, pct):
    d.rounded_rectangle([x, y, x + w, y + h], radius=h * .32, outline=(126, 227, 139), width=2)
    d.rounded_rectangle([x + w + 1.2 * DENS, y + h * .28, x + w + 3.2 * DENS, y + h * .72],
                        radius=DENS, fill=(126, 227, 139))
    fillw = max(0, (w - 3.2 * DENS) * pct / 100)
    if fillw:
        d.rounded_rectangle([x + 1.9 * DENS, y + 1.9 * DENS, x + 1.9 * DENS + fillw,
                             y + h - 1.9 * DENS], radius=h * .2, fill=(126, 227, 139))


# ---- погода: узкая колонка ----
weather_w = weather_w_val

pad = U * 0.6
f_temp = font(U * 1.4, True)
f_desc = font(U * 0.42)
temp_h, line_h = th(f_temp), th(f_desc)
icon = U * 1.45
head = max(icon, temp_h)
g = U * 0.14
f_city = font(U * 0.48, True)
city_h = th(f_city)
forecast_rows = 4
forecast_row_h = U * 1.05
forecast_h = forecast_rows * forecast_row_h
before_sun = U * 0.5
sun_h = U * 2.0
weather_h = pad * 2 + head + g + line_h + g + city_h + g + line_h + g + forecast_h + before_sun + sun_h
card([left, top, left + weather_w, top + weather_h], U * 0.7)

y = top + pad
sx, sy = left + pad + icon / 2, y + head / 2
for i in range(3):
    a = math.radians(i * 60)
    d.line([sx - math.cos(a) * icon / 2.4, sy - math.sin(a) * icon / 2.4,
            sx + math.cos(a) * icon / 2.4, sy + math.sin(a) * icon / 2.4],
           fill=(200, 220, 240), width=3)
d.text((left + pad + icon + U * .3, y + head / 2), "-4°", fill=TEXT, anchor="lm", font=f_temp)
y += head + g
d.text((left + pad, bl(y, f_desc)), "Снег", fill=(235, 242, 252), font=f_desc, anchor="ls")
y += line_h + g
d.text((left + pad, bl(y, f_city)),
       ellipsize("Солнечногорский р-н", f_city, weather_w - pad * 2 - U * .6),
       fill=(200, 214, 232), font=f_city, anchor="ls")
y += city_h + g
d.text((left + pad, bl(y, f_desc)), "Макс -1°  Мин -5°", fill=(200, 214, 232), font=f_desc, anchor="ls")
y += line_h + g

inner = weather_w - pad * 2
f_lab, f_val = font(U * .42), font(U * .42)
lab_h = th(f_lab)
icon_s = min(U * .62, forecast_row_h * .72)
for i in range(4):
    row_top = y + forecast_row_h * i
    cy = row_top + forecast_row_h / 2
    d.text((left + pad, cy), ["Ср", "Чт", "Пт", "Сб"][i], fill=MUTED, font=f_lab, anchor="lm")
    d.text((left + pad + inner - icon_s - U * .25, cy), f"{1 - i}° -{5 + i}°",
           fill=TEXT, font=f_val, anchor="rm")
    d.ellipse([left + pad + inner - icon_s, cy - icon_s / 2,
               left + pad + inner, cy + icon_s / 2],
              outline=(200, 220, 240), width=max(2, int(U * .05)))
y += forecast_h + g + before_sun

f_lab2, f_val2 = font(U * .38), font(U * .55, True)
lab2 = th(f_lab2); val2h = th(f_val2)
lineGap = U * .22
labelBase = bl(y, f_lab2)
valueBase = labelBase + f_lab2.getmetrics()[1] + lineGap + f_val2.getmetrics()[0]
center = left + pad + inner / 2
d.text((left + pad, labelBase), "Восход", fill=MUTED, font=f_lab2, anchor="ls")
d.text((left + pad, valueBase), "08:50", fill=ACCENT, font=f_val2, anchor="ls")
d.text((left + pad + inner, labelBase), "Закат", fill=MUTED, font=f_lab2, anchor="rs")
d.text((left + pad + inner, valueBase), "15:56", fill=TEXT, font=f_val2, anchor="rs")
sun_icon(center, (y + (valueBase + f_val2.getmetrics()[1])) / 2, U * .9 * .20, w=max(2, int(U * .09)))
bar_y = valueBase + f_val2.getmetrics()[1] + U * .35
for k in range(120):
    t2 = k / 119
    c = tuple(int(ACCENT[j] * (1 - t2) + AMBER[j] * t2) for j in range(3))
    d.line([left + pad + inner * t2, bar_y, left + pad + inner * (t2 + 1 / 119), bar_y],
           fill=c, width=max(2, int(U * .08)))

# ---- время: по содержимому ----
f_time = font(U * 1.6, True)
f_day = font(U * .52)
f_date = font(U * .45, True)
w_time = max(d.textlength("00:00", font=f_time), d.textlength("Воскресенье", font=f_day),
             d.textlength("00.00.0000", font=f_date)) + U * 1.1
th_t, dh, dath = th(f_time), th(f_day), th(f_date)
time_h = pad * 2 + th_t + U * .18 + dh + U * .18 + dath
tl = right - w_time
card([tl, top, right, top + time_h], U * 0.7)
line = top + pad
d.text((tl + pad, bl(line, f_time)), "21:15", fill=TEXT, font=f_time, anchor="ls")
line += th_t + U * .18
d.text(((tl + right) / 2, bl(line, f_day)), "Среда", fill=(200, 212, 230), font=f_day, anchor="ms")
line += dh + U * .18
d.text(((tl + right) / 2, bl(line, f_date)), "09.12.2026", fill=(200, 214, 232), font=f_date, anchor="ms")

# ---- пилюли ----
pill_h = U * 1.25
f_pill = font(U * .46)
text_top_off = (pill_h - th(f_pill)) / 2
pill_y = top + weather_h + U * .45
txt_w = min(d.textlength(WIFI, font=f_pill), W * 0.30)
pw = U * 1.9 + txt_w + U * .7
d.rounded_rectangle([left, pill_y, left + pw, pill_y + pill_h], radius=pill_h / 2, fill=(18, 24, 38),
                    outline=(52, 74, 104), width=2)
wifiR = U * .5
wifi_icon(left + U * .85, pill_y + pill_h / 2 + wifiR / 2, wifiR, max(2, int(U * .075)))
d.text((left + U * 1.55, bl(pill_y + text_top_off, f_pill)), ellipsize(WIFI, f_pill, txt_w),
       fill=TEXT, font=f_pill, anchor="ls")

iconW = U * .95; iconGap = U * .4
bpw = U * .65 + iconW + iconGap + d.textlength("100%", font=f_pill) + U * .6
bx0 = right - bpw
d.rounded_rectangle([bx0, pill_y, right, pill_y + pill_h], radius=pill_h / 2, fill=(18, 24, 38),
                    outline=(52, 74, 104), width=2)
battery_icon(bx0 + U * .65, pill_y + pill_h * .3, iconW, U * .5, 93)
d.text((bx0 + U * .65 + iconW + iconGap, bl(pill_y + text_top_off, f_pill)), "93%",
       fill=TEXT, font=f_pill, anchor="ls")

# ---- луна: карточка по содержимому ----
detail_txt = "0% · полнолуние 14 дн."
mpad = U * .55; iconR = U * .85; iconBox = iconR * 2; mgap = U * .35
f_n, f_dt = font(U * .46), font(U * .36)
nameW = d.textlength("Новолуние", font=f_n)
detailW = d.textlength(detail_txt, font=f_dt)
nameH, detailH = th(f_n), th(f_dt)
textBlockH = nameH + U * .08 + detailH
textW = max(nameW, detailW)
moon_w = mpad * 2 + iconBox + mgap + textW
moon_h = mpad * 2 + max(iconBox, textBlockH)
mt = bottom - moon_h
card([left, mt, left + moon_w, mt + moon_h], U * 0.7)
mcx, mcy = left + mpad + iconR, mt + moon_h / 2
d.ellipse([mcx - iconR, mcy - iconR, mcx + iconR, mcy + iconR], fill=(52, 60, 78))
d.pieslice([mcx - iconR, mcy - iconR, mcx + iconR, mcy + iconR], 90, 270, fill=(232, 240, 255))
tx = left + mpad + iconBox + mgap
blockTop = mt + (moon_h - textBlockH) / 2
d.text((tx, bl(blockTop, f_n)), "Новолуние", fill=TEXT, font=f_n, anchor="ls")
d.text((tx, bl(blockTop + nameH + U * .08, f_dt)), detail_txt, fill=MUTED, font=f_dt, anchor="ls")

gs = max(14 * DENS, min(W, H) / 90)
gx, gy = right - 14 * DENS, bottom - 56 * DENS
d.ellipse([gx - gs, gy - gs, gx + gs, gy + gs], outline=(150, 170, 200), width=3)

name = "preview-landscape.png" if landscape else "preview-portrait.png"
img.save(name)
img.resize((W // 2, H // 2), Image.LANCZOS).save(name.replace(".png", "-small.png"))
print(name, (W, H), "U", round(U, 1), "radius", round(radius), "weather", round(weather_w),
      "x", round(weather_h), "time", round(w_time), "x", round(time_h))
