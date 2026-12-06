package com.personal.clock;

import java.time.LocalDate;
import java.time.ZoneId;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HamiliyaDayCode.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bJ\u0018\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\b2\b\b\u0002\u0010\u000b\u001a\u00020\bJ\u0010\u0010\f\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0002J\u0010\u0010\u000e\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0002J\u0006\u0010\u000f\u001a\u00020\bR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/personal/clock/HamiliyaDayCode;", "", "()V", "MOSCOW", "Ljava/time/ZoneId;", "dateDigit", "", "date", "Ljava/time/LocalDate;", "dayCode", "birthDate", "today", "digitSum", "value", "reduce", "todayMoscow", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class HamiliyaDayCode {
    public static final HamiliyaDayCode INSTANCE = new HamiliyaDayCode();
    private static final ZoneId MOSCOW;

    private HamiliyaDayCode() {
    }

    static {
        ZoneId zoneIdOf = ZoneId.of("Europe/Moscow");
        Intrinsics.checkNotNullExpressionValue(zoneIdOf, "of(...)");
        MOSCOW = zoneIdOf;
    }

    public final LocalDate todayMoscow() {
        LocalDate localDateNow = LocalDate.now(MOSCOW);
        Intrinsics.checkNotNullExpressionValue(localDateNow, "now(...)");
        return localDateNow;
    }

    public static /* synthetic */ int dayCode$default(HamiliyaDayCode hamiliyaDayCode, LocalDate localDate, LocalDate localDate2, int i, Object obj) {
        if ((i & 2) != 0) {
            localDate2 = hamiliyaDayCode.todayMoscow();
        }
        return hamiliyaDayCode.dayCode(localDate, localDate2);
    }

    public final int dayCode(LocalDate birthDate, LocalDate today) {
        Intrinsics.checkNotNullParameter(birthDate, "birthDate");
        Intrinsics.checkNotNullParameter(today, "today");
        return reduce(dateDigit(today) + dateDigit(birthDate));
    }

    public final int dateDigit(LocalDate date) {
        Intrinsics.checkNotNullParameter(date, "date");
        return reduce(digitSum(date.getDayOfMonth()) + digitSum(date.getMonthValue()) + digitSum(date.getYear()));
    }

    private final int digitSum(int value) {
        int sum = 0;
        for (int remaining = value; remaining > 0; remaining /= 10) {
            sum += remaining % 10;
        }
        return sum;
    }

    private final int reduce(int value) {
        int current = value;
        while (current > 9) {
            current = digitSum(current);
        }
        return current;
    }
}
