package com.personal.clock;

/**
 * Фаза Луны без сети: синодический месяц от опорного новолуния
 * (2000-01-06 18:14 UTC). Даёт освещённость, название фазы,
 * растущая/убывающая и дни до полнолуния.
 */
public final class Moon {

    private static final double SYNODIC = 29.530588853d;
    private static final long REFERENCE_NEW_MOON_MS = 947182440000L;

    public final double phase;        // 0 — новолуние, 0.5 — полнолуние
    public final double illumination; // 0..1
    public final boolean waxing;
    public final String name;
    public final int daysToFull;

    private Moon(double phase, double illumination, boolean waxing, String name, int daysToFull) {
        this.phase = phase;
        this.illumination = illumination;
        this.waxing = waxing;
        this.name = name;
        this.daysToFull = daysToFull;
    }

    public static Moon now() {
        return at(System.currentTimeMillis());
    }

    public static Moon at(long utcMillis) {
        double days = (utcMillis - REFERENCE_NEW_MOON_MS) / 86_400_000d;
        double raw = days / SYNODIC;
        double phase = raw - Math.floor(raw);
        double illumination = (1 - Math.cos(2 * Math.PI * phase)) / 2;
        boolean waxing = phase < 0.5;
        double toFull = (0.5 - phase + 1.0) % 1.0;
        int daysToFull = (int) Math.round(toFull * SYNODIC);
        return new Moon(phase, illumination, waxing, nameFor(phase), daysToFull);
    }

    private static String nameFor(double phase) {
        // 8 фаз по 1/8 периода
        int bucket = (int) Math.floor((phase + 1.0 / 16) * 8) % 8;
        switch (bucket) {
            case 0:
                return "Новолуние";
            case 1:
                return "Растущий серп";
            case 2:
                return "Первая четверть";
            case 3:
                return "Растущая Луна";
            case 4:
                return "Полнолуние";
            case 5:
                return "Убывающая Луна";
            case 6:
                return "Последняя четверть";
            default:
                return "Убывающий серп";
        }
    }

    /** Процент освещённости для подписи. */
    public int illuminationPercent() {
        return (int) Math.round(illumination * 100);
    }
}
