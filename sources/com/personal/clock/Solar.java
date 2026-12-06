package com.personal.clock;

import java.util.Calendar;
import java.util.TimeZone;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: Solar.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001:\u0001\u000bB\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\bJ\u001e\u0010\t\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\b¨\u0006\f"}, d2 = {"Lcom/personal/clock/Solar;", "", "()V", "elevationDegrees", "", "latitude", "longitude", "utcMillis", "", "sunTimes", "Lcom/personal/clock/Solar$SunTimes;", "SunTimes", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class Solar {
    public static final Solar INSTANCE = new Solar();

    private Solar() {
    }

    /* JADX INFO: compiled from: Solar.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0019\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0010\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u0007J\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u0007J&\u0010\f\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\rJ\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\u0006\u0010\u0007R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\t\u0010\u0007¨\u0006\u0015"}, d2 = {"Lcom/personal/clock/Solar$SunTimes;", "", "sunriseUtcMillis", "", "sunsetUtcMillis", "(Ljava/lang/Long;Ljava/lang/Long;)V", "getSunriseUtcMillis", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getSunsetUtcMillis", "component1", "component2", "copy", "(Ljava/lang/Long;Ljava/lang/Long;)Lcom/personal/clock/Solar$SunTimes;", "equals", "", "other", "hashCode", "", "toString", "", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final /* data */ class SunTimes {
        private final Long sunriseUtcMillis;
        private final Long sunsetUtcMillis;

        public static /* synthetic */ SunTimes copy$default(SunTimes sunTimes, Long l, Long l2, int i, Object obj) {
            if ((i & 1) != 0) {
                l = sunTimes.sunriseUtcMillis;
            }
            if ((i & 2) != 0) {
                l2 = sunTimes.sunsetUtcMillis;
            }
            return sunTimes.copy(l, l2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Long getSunriseUtcMillis() {
            return this.sunriseUtcMillis;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Long getSunsetUtcMillis() {
            return this.sunsetUtcMillis;
        }

        public final SunTimes copy(Long sunriseUtcMillis, Long sunsetUtcMillis) {
            return new SunTimes(sunriseUtcMillis, sunsetUtcMillis);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SunTimes)) {
                return false;
            }
            SunTimes sunTimes = (SunTimes) other;
            return Intrinsics.areEqual(this.sunriseUtcMillis, sunTimes.sunriseUtcMillis) && Intrinsics.areEqual(this.sunsetUtcMillis, sunTimes.sunsetUtcMillis);
        }

        public int hashCode() {
            return ((this.sunriseUtcMillis == null ? 0 : this.sunriseUtcMillis.hashCode()) * 31) + (this.sunsetUtcMillis != null ? this.sunsetUtcMillis.hashCode() : 0);
        }

        public String toString() {
            return "SunTimes(sunriseUtcMillis=" + this.sunriseUtcMillis + ", sunsetUtcMillis=" + this.sunsetUtcMillis + ")";
        }

        public SunTimes(Long sunriseUtcMillis, Long sunsetUtcMillis) {
            this.sunriseUtcMillis = sunriseUtcMillis;
            this.sunsetUtcMillis = sunsetUtcMillis;
        }
    }

    public final SunTimes sunTimes(double latitude, double longitude, long utcMillis) {
        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        calendar.setTimeInMillis(utcMillis);
        calendar.set(11, 12);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        long noonUtc = calendar.getTimeInMillis();
        double julianDay = (noonUtc / 8.64E7d) + 2440587.5d;
        double n = julianDay - 2451545.0d;
        double meanLongitude = ((0.9856474d * n) + 280.46d) % 360.0d;
        if (meanLongitude < 0.0d) {
            meanLongitude += 360.0d;
        }
        double meanAnomaly = ((0.9856003d * n) + 357.528d) % 360.0d;
        if (meanAnomaly < 0.0d) {
            meanAnomaly += 360.0d;
        }
        double g = Math.toRadians(meanAnomaly);
        double eclipticLongitude = Math.toRadians(meanLongitude + (Math.sin(g) * 1.915d) + (Math.sin(2.0d * g) * 0.02d));
        double obliquity = Math.toRadians(23.439d - (4.0E-7d * n));
        double rightAscensionDegrees = Math.toDegrees(Math.atan2(Math.cos(obliquity) * Math.sin(eclipticLongitude), Math.cos(eclipticLongitude)));
        double declination = Math.asin(Math.sin(obliquity) * Math.sin(eclipticLongitude));
        double equationOfTime = meanLongitude - rightAscensionDegrees;
        while (equationOfTime > 180.0d) {
            equationOfTime -= 360.0d;
        }
        while (equationOfTime < -180.0d) {
            equationOfTime += 360.0d;
        }
        double rightAscensionDegrees2 = noonUtc;
        double d = 3600000L;
        long solarNoonUtc = (long) ((rightAscensionDegrees2 - ((longitude / 15.0d) * d)) - ((equationOfTime / 15.0d) * 60000));
        double lat = Math.toRadians(latitude);
        double cosHourAngle = (Math.sin(Math.toRadians(-0.833d)) - (Math.sin(lat) * Math.sin(declination))) / (Math.cos(lat) * Math.cos(declination));
        if (cosHourAngle <= 1.0d && cosHourAngle >= -1.0d) {
            long halfDayMillis = (long) ((Math.toDegrees(Math.acos(cosHourAngle)) / 15.0d) * d);
            return new SunTimes(Long.valueOf(solarNoonUtc - halfDayMillis), Long.valueOf(solarNoonUtc + halfDayMillis));
        }
        return new SunTimes(null, null);
    }

    public final double elevationDegrees(double latitude, double longitude, long utcMillis) {
        double julianDay = (utcMillis / 8.64E7d) + 2440587.5d;
        double n = julianDay - 2451545.0d;
        double meanLongitude = ((0.9856474d * n) + 280.46d) % 360.0d;
        if (meanLongitude < 0.0d) {
            meanLongitude += 360.0d;
        }
        double meanAnomaly = ((0.9856003d * n) + 357.528d) % 360.0d;
        if (meanAnomaly < 0.0d) {
            meanAnomaly += 360.0d;
        }
        double g = Math.toRadians(meanAnomaly);
        double eclipticLongitude = Math.toRadians(meanLongitude + (Math.sin(g) * 1.915d) + (Math.sin(2.0d * g) * 0.02d));
        double obliquity = Math.toRadians(23.439d - (4.0E-7d * n));
        double rightAscension = Math.atan2(Math.cos(obliquity) * Math.sin(eclipticLongitude), Math.cos(eclipticLongitude));
        double declination = Math.asin(Math.sin(obliquity) * Math.sin(eclipticLongitude));
        double gmst = ((24.06570982441908d * n) + 18.697374558d) % 24.0d;
        if (gmst < 0.0d) {
            gmst += 24.0d;
        }
        double hourAngle = Math.toRadians(((15.0d * gmst) + longitude) - Math.toDegrees(rightAscension));
        while (hourAngle > 3.141592653589793d) {
            hourAngle -= 6.283185307179586d;
        }
        while (hourAngle < -3.141592653589793d) {
            hourAngle += 6.283185307179586d;
        }
        double lat = Math.toRadians(latitude);
        double sinElevation = (Math.sin(lat) * Math.sin(declination)) + (Math.cos(lat) * Math.cos(declination) * Math.cos(hourAngle));
        return Math.toDegrees(Math.asin(RangesKt.coerceIn(sinElevation, -1.0d, 1.0d)));
    }
}
