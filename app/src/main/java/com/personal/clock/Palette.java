package com.personal.clock;

import android.graphics.Color;
import kotlin.KotlinVersion;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: Palette.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b*\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0086\b\u0018\u0000 32\u00020\u0001:\u00013Bm\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\f\u001a\u00020\u0003\u0012\u0006\u0010\r\u001a\u00020\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u0003\u0012\u0006\u0010\u000f\u001a\u00020\u0003¢\u0006\u0002\u0010\u0010J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\t\u0010#\u001a\u00020\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0003HÆ\u0003J\t\u0010%\u001a\u00020\u0003HÆ\u0003J\t\u0010&\u001a\u00020\u0003HÆ\u0003J\t\u0010'\u001a\u00020\u0003HÆ\u0003J\t\u0010(\u001a\u00020\u0003HÆ\u0003J\t\u0010)\u001a\u00020\u0003HÆ\u0003J\t\u0010*\u001a\u00020\u0003HÆ\u0003J\t\u0010+\u001a\u00020\u0003HÆ\u0003J\u008b\u0001\u0010,\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u00032\b\b\u0002\u0010\u000f\u001a\u00020\u0003HÆ\u0001J\u0013\u0010-\u001a\u00020.2\b\u0010/\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00100\u001a\u00020\u0003HÖ\u0001J\t\u00101\u001a\u000202HÖ\u0001R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0012R\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0012R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0012R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0012R\u0011\u0010\u000f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0012R\u0011\u0010\r\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0012R\u0011\u0010\u000e\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0012¨\u00064"}, d2 = {"Lcom/personal/clock/Palette;", "", "bgCenter", "", "bgEdge", "ring", "innerRing", "tick", "hourTick", "accent", "accentGlow", "hourHand", "minuteHand", "secondHand", "text", "numberBase", "(IIIIIIIIIIIII)V", "getAccent", "()I", "getAccentGlow", "getBgCenter", "getBgEdge", "getHourHand", "getHourTick", "getInnerRing", "getMinuteHand", "getNumberBase", "getRing", "getSecondHand", "getText", "getTick", "component1", "component10", "component11", "component12", "component13", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "toString", "", "Companion", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final /* data */ class Palette {
    private final int accent;
    private final int accentGlow;
    private final int bgCenter;
    private final int bgEdge;
    private final int hourHand;
    private final int hourTick;
    private final int innerRing;
    private final int minuteHand;
    private final int numberBase;
    private final int ring;
    private final int secondHand;
    private final int text;
    private final int tick;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final Palette NIGHT = new Palette(Color.parseColor("#0B1222"), Color.parseColor("#03050B"), Color.parseColor("#22314A"), Color.parseColor("#162138"), Color.parseColor("#3B4D69"), Color.parseColor("#7186A3"), Color.parseColor("#7FB0FF"), Color.parseColor("#4C7FD6"), Color.parseColor("#E8F0FF"), Color.parseColor("#C9D8F2"), Color.parseColor("#69D8FF"), Color.argb(120, 226, 236, KotlinVersion.MAX_COMPONENT_VALUE), Color.argb(26, 210, 225, KotlinVersion.MAX_COMPONENT_VALUE));
    private static final Palette TWILIGHT = new Palette(Color.parseColor("#2A1726"), Color.parseColor("#0B060E"), Color.parseColor("#53354C"), Color.parseColor("#3A2437"), Color.parseColor("#7C546B"), Color.parseColor("#C08A96"), Color.parseColor("#FF9E7A"), Color.parseColor("#E8634F"), Color.parseColor("#FFF0E8"), Color.parseColor("#F2D3CC"), Color.parseColor("#FFC189"), Color.argb(125, KotlinVersion.MAX_COMPONENT_VALUE, 226, 216), Color.argb(28, KotlinVersion.MAX_COMPONENT_VALUE, 224, 210));
    private static final Palette DAY = new Palette(Color.parseColor("#15324F"), Color.parseColor("#061321"), Color.parseColor("#34557A"), Color.parseColor("#21405F"), Color.parseColor("#587797"), Color.parseColor("#A8C1DC"), Color.parseColor("#FFC46B"), Color.parseColor("#D98A36"), Color.parseColor("#F5F9FF"), Color.parseColor("#DDE8F6"), Color.parseColor("#7FE3FF"), Color.argb(130, 235, 244, KotlinVersion.MAX_COMPONENT_VALUE), Color.argb(30, 225, 238, KotlinVersion.MAX_COMPONENT_VALUE));

    /* Дополнительные статические темы (не по солнцу). */
    private static final Palette LIGHT = new Palette(Color.parseColor("#F4F7FB"), Color.parseColor("#DCE6F2"), Color.parseColor("#9FB4CC"), Color.parseColor("#C3D2E4"), Color.parseColor("#AEBFD4"), Color.parseColor("#7C93AD"), Color.parseColor("#1565C0"), Color.parseColor("#5C93D6"), Color.parseColor("#22303F"), Color.parseColor("#33465C"), Color.parseColor("#D81B60"), Color.argb(220, 40, 55, 70), Color.argb(150, 60, 80, 100));
    private static final Palette GLASS = new Palette(Color.argb(200, 30, 48, 66), Color.argb(215, 16, 28, 40), Color.parseColor("#9FD8FF"), Color.argb(150, 120, 190, 235), Color.parseColor("#7FB6DE"), Color.parseColor("#BFE6FF"), Color.parseColor("#8FE8FF"), Color.parseColor("#5FC8E6"), Color.argb(235, 235, 248, 255), Color.argb(210, 200, 230, 250), Color.parseColor("#B0F0FF"), Color.argb(150, 235, 246, 255), Color.argb(70, 220, 240, 255));
    private static final Palette AURORA = new Palette(Color.parseColor("#071426"), Color.parseColor("#020610"), Color.parseColor("#2E5C6E"), Color.parseColor("#20384A"), Color.parseColor("#4F8C7A"), Color.parseColor("#8FD9B6"), Color.parseColor("#66F0B0"), Color.parseColor("#7A6BFF"), Color.parseColor("#E8FFF4"), Color.parseColor("#BFF0E0"), Color.parseColor("#FF8FE0"), Color.argb(150, 220, 255, 240), Color.argb(40, 150, 255, 210));

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getBgCenter() {
        return this.bgCenter;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final int getMinuteHand() {
        return this.minuteHand;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final int getSecondHand() {
        return this.secondHand;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final int getText() {
        return this.text;
    }

    /* JADX INFO: renamed from: component13, reason: from getter */
    public final int getNumberBase() {
        return this.numberBase;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getBgEdge() {
        return this.bgEdge;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getRing() {
        return this.ring;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final int getInnerRing() {
        return this.innerRing;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final int getTick() {
        return this.tick;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final int getHourTick() {
        return this.hourTick;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final int getAccent() {
        return this.accent;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final int getAccentGlow() {
        return this.accentGlow;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final int getHourHand() {
        return this.hourHand;
    }

    public final Palette copy(int bgCenter, int bgEdge, int ring, int innerRing, int tick, int hourTick, int accent, int accentGlow, int hourHand, int minuteHand, int secondHand, int text, int numberBase) {
        return new Palette(bgCenter, bgEdge, ring, innerRing, tick, hourTick, accent, accentGlow, hourHand, minuteHand, secondHand, text, numberBase);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Palette)) {
            return false;
        }
        Palette palette = (Palette) other;
        return this.bgCenter == palette.bgCenter && this.bgEdge == palette.bgEdge && this.ring == palette.ring && this.innerRing == palette.innerRing && this.tick == palette.tick && this.hourTick == palette.hourTick && this.accent == palette.accent && this.accentGlow == palette.accentGlow && this.hourHand == palette.hourHand && this.minuteHand == palette.minuteHand && this.secondHand == palette.secondHand && this.text == palette.text && this.numberBase == palette.numberBase;
    }

    public int hashCode() {
        return (((((((((((((((((((((((Integer.hashCode(this.bgCenter) * 31) + Integer.hashCode(this.bgEdge)) * 31) + Integer.hashCode(this.ring)) * 31) + Integer.hashCode(this.innerRing)) * 31) + Integer.hashCode(this.tick)) * 31) + Integer.hashCode(this.hourTick)) * 31) + Integer.hashCode(this.accent)) * 31) + Integer.hashCode(this.accentGlow)) * 31) + Integer.hashCode(this.hourHand)) * 31) + Integer.hashCode(this.minuteHand)) * 31) + Integer.hashCode(this.secondHand)) * 31) + Integer.hashCode(this.text)) * 31) + Integer.hashCode(this.numberBase);
    }

    public String toString() {
        return "Palette(bgCenter=" + this.bgCenter + ", bgEdge=" + this.bgEdge + ", ring=" + this.ring + ", innerRing=" + this.innerRing + ", tick=" + this.tick + ", hourTick=" + this.hourTick + ", accent=" + this.accent + ", accentGlow=" + this.accentGlow + ", hourHand=" + this.hourHand + ", minuteHand=" + this.minuteHand + ", secondHand=" + this.secondHand + ", text=" + this.text + ", numberBase=" + this.numberBase + ")";
    }

    public Palette(int bgCenter, int bgEdge, int ring, int innerRing, int tick, int hourTick, int accent, int accentGlow, int hourHand, int minuteHand, int secondHand, int text, int numberBase) {
        this.bgCenter = bgCenter;
        this.bgEdge = bgEdge;
        this.ring = ring;
        this.innerRing = innerRing;
        this.tick = tick;
        this.hourTick = hourTick;
        this.accent = accent;
        this.accentGlow = accentGlow;
        this.hourHand = hourHand;
        this.minuteHand = minuteHand;
        this.secondHand = secondHand;
        this.text = text;
        this.numberBase = numberBase;
    }

    /* JADX INFO: compiled from: Palette.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0004\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\f\u001a\u00020\u00042\u0006\u0010\r\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0015J \u0010\u0016\u001a\u00020\u00122\u0006\u0010\u0017\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u00122\u0006\u0010\u000e\u001a\u00020\u000fH\u0002R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0006R\u0011\u0010\t\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u0006¨\u0006\u0019"}, d2 = {"Lcom/personal/clock/Palette$Companion;", "", "()V", "DAY", "Lcom/personal/clock/Palette;", "getDAY", "()Lcom/personal/clock/Palette;", "NIGHT", "getNIGHT", "TWILIGHT", "getTWILIGHT", "blend", "a", "b", "t", "", "fromHour", "hour", "", "fromSolarElevation", "elevationDegrees", "", "mix", "c1", "c2", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final Palette getNIGHT() {
            return Palette.NIGHT;
        }

        public final Palette getTWILIGHT() {
            return Palette.TWILIGHT;
        }

        public final Palette getDAY() {
            return Palette.DAY;
        }

        public final Palette getLIGHT() {
            return Palette.LIGHT;
        }

        public final Palette getGLASS() {
            return Palette.GLASS;
        }

        public final Palette getAURORA() {
            return Palette.AURORA;
        }

        /* Тема по имени. "" / "auto" / null -> null (тема по солнцу). */
        public final Palette byName(String name) {
            if (name == null) {
                return null;
            }
            switch (name) {
                case "night":
                    return getNIGHT();
                case "twilight":
                    return getTWILIGHT();
                case "day":
                    return getDAY();
                case "light":
                    return getLIGHT();
                case "glass":
                    return getGLASS();
                case "aurora":
                    return getAURORA();
                default:
                    return null;
            }
        }

        /* HUD-палитра из выбранного оттенка (hue) + яркости/насыщенности.
           hue: 0 = авто (текущая палитра), иначе фиксированный акцент. */
        public final Palette fromHue(int hue, int brightness, int saturation) {
            float bright = RangesKt.coerceIn(brightness / 100.0f, 0.0f, 2.0f);
            float sat = RangesKt.coerceIn(saturation / 100.0f, 0.0f, 1.5f);
            int accent = hue != 0 ? hue : Color.parseColor("#7FB0FF");
            int a = adjust(accent, bright, sat);
            int glow = adjust(lighten(accent, 0.35f), bright, sat);
            int dark = adjust(darken(accent, 0.72f), bright, sat);
            int darkest = adjust(darken(accent, 0.86f), bright, sat);
            int text = adjust(lighten(accent, 0.75f), bright, sat);
            return new Palette(darkest, darkest, a, dark, dark, a, a, glow, text, adjust(lighten(accent, 0.6f), bright, sat), adjust(lighten(accent, 0.85f), bright, sat), text, withAlphaLocal(text, 40));
        }

        private final int adjust(int color, float bright, float sat) {
            float hsvHue = 0.0f;
            float[] hsv = new float[3];
            Color.colorToHSV(color, hsv);
            hsv[1] = RangesKt.coerceIn(hsv[1] * sat, 0.0f, 1.0f);
            hsv[2] = RangesKt.coerceIn(hsv[2] * bright, 0.0f, 1.0f);
            return Color.HSVToColor(Color.alpha(color), hsv);
        }

        private final int lighten(int color, float t) {
            float[] hsv = new float[3];
            Color.colorToHSV(color, hsv);
            hsv[2] = RangesKt.coerceIn(hsv[2] + (t * (1.0f - hsv[2])), 0.0f, 1.0f);
            hsv[1] = RangesKt.coerceIn(hsv[1] * (1.0f - (0.5f * t)), 0.0f, 1.0f);
            return Color.HSVToColor(Color.alpha(color), hsv);
        }

        private final int darken(int color, float t) {
            float[] hsv = new float[3];
            Color.colorToHSV(color, hsv);
            hsv[2] = RangesKt.coerceIn(hsv[2] * (1.0f - t), 0.0f, 1.0f);
            return Color.HSVToColor(Color.alpha(color), hsv);
        }

        private final int withAlphaLocal(int color, int alpha) {
            return Color.argb(alpha, Color.red(color), Color.green(color), Color.blue(color));
        }

        public final Palette fromSolarElevation(double elevationDegrees) {
            if (elevationDegrees <= -12.0d) {
                return getNIGHT();
            }
            if (elevationDegrees <= -2.0d) {
                return blend(getNIGHT(), getTWILIGHT(), RangesKt.coerceIn((float) ((12.0d + elevationDegrees) / 10.0d), 0.0f, 1.0f));
            }
            if (elevationDegrees <= 8.0d) {
                return getTWILIGHT();
            }
            if (elevationDegrees <= 20.0d) {
                return blend(getTWILIGHT(), getDAY(), RangesKt.coerceIn((float) ((elevationDegrees - 8.0d) / 12.0d), 0.0f, 1.0f));
            }
            return getDAY();
        }

        public final Palette fromHour(int hour) {
            double elevation = Math.sin((((double) (hour - 6)) / 12.0d) * 3.141592653589793d) * 60.0d;
            return fromSolarElevation(elevation);
        }

        public final Palette blend(Palette a, Palette b, float t) {
            Intrinsics.checkNotNullParameter(a, "a");
            Intrinsics.checkNotNullParameter(b, "b");
            return new Palette(mix(a.getBgCenter(), b.getBgCenter(), t), mix(a.getBgEdge(), b.getBgEdge(), t), mix(a.getRing(), b.getRing(), t), mix(a.getInnerRing(), b.getInnerRing(), t), mix(a.getTick(), b.getTick(), t), mix(a.getHourTick(), b.getHourTick(), t), mix(a.getAccent(), b.getAccent(), t), mix(a.getAccentGlow(), b.getAccentGlow(), t), mix(a.getHourHand(), b.getHourHand(), t), mix(a.getMinuteHand(), b.getMinuteHand(), t), mix(a.getSecondHand(), b.getSecondHand(), t), mix(a.getText(), b.getText(), t), mix(a.getNumberBase(), b.getNumberBase(), t));
        }

        private final int mix(int c1, int c2, float t) {
            return Color.argb(RangesKt.coerceIn(MathKt.roundToInt(Color.alpha(c1) + ((Color.alpha(c2) - Color.alpha(c1)) * t)), 0, KotlinVersion.MAX_COMPONENT_VALUE), RangesKt.coerceIn(MathKt.roundToInt(Color.red(c1) + ((Color.red(c2) - Color.red(c1)) * t)), 0, KotlinVersion.MAX_COMPONENT_VALUE), RangesKt.coerceIn(MathKt.roundToInt(Color.green(c1) + ((Color.green(c2) - Color.green(c1)) * t)), 0, KotlinVersion.MAX_COMPONENT_VALUE), RangesKt.coerceIn(MathKt.roundToInt(Color.blue(c1) + ((Color.blue(c2) - Color.blue(c1)) * t)), 0, KotlinVersion.MAX_COMPONENT_VALUE));
        }
    }
}
