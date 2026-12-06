.class public final Lcom/personal/clock/HamiliyaDayCode;
.super Ljava/lang/Object;
.source "HamiliyaDayCode.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008J\u0018\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u00082\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0008J\u0010\u0010\u000c\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0002J\u0010\u0010\u000e\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0002J\u0006\u0010\u000f\u001a\u00020\u0008R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/personal/clock/HamiliyaDayCode;",
        "",
        "()V",
        "MOSCOW",
        "Ljava/time/ZoneId;",
        "dateDigit",
        "",
        "date",
        "Ljava/time/LocalDate;",
        "dayCode",
        "birthDate",
        "today",
        "digitSum",
        "value",
        "reduce",
        "todayMoscow",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/personal/clock/HamiliyaDayCode;

.field private static final MOSCOW:Ljava/time/ZoneId;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/personal/clock/HamiliyaDayCode;

    invoke-direct {v0}, Lcom/personal/clock/HamiliyaDayCode;-><init>()V

    sput-object v0, Lcom/personal/clock/HamiliyaDayCode;->INSTANCE:Lcom/personal/clock/HamiliyaDayCode;

    .line 15
    const-string v0, "Europe/Moscow"

    invoke-static {v0}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v0

    const-string v1, "of(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/personal/clock/HamiliyaDayCode;->MOSCOW:Ljava/time/ZoneId;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic dayCode$default(Lcom/personal/clock/HamiliyaDayCode;Ljava/time/LocalDate;Ljava/time/LocalDate;ILjava/lang/Object;)I
    .locals 0

    .line 19
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Lcom/personal/clock/HamiliyaDayCode;->todayMoscow()Ljava/time/LocalDate;

    move-result-object p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/personal/clock/HamiliyaDayCode;->dayCode(Ljava/time/LocalDate;Ljava/time/LocalDate;)I

    move-result p0

    return p0
.end method

.method private final digitSum(I)I
    .locals 3
    .param p1, "value"    # I

    .line 26
    move v0, p1

    .line 27
    .local v0, "remaining":I
    const/4 v1, 0x0

    .line 28
    .local v1, "sum":I
    :goto_0
    if-lez v0, :cond_0

    .line 29
    rem-int/lit8 v2, v0, 0xa

    add-int/2addr v1, v2

    .line 30
    div-int/lit8 v0, v0, 0xa

    goto :goto_0

    .line 32
    :cond_0
    return v1
.end method

.method private final reduce(I)I
    .locals 2
    .param p1, "value"    # I

    .line 36
    move v0, p1

    .line 37
    .local v0, "current":I
    :goto_0
    const/16 v1, 0x9

    if-le v0, v1, :cond_0

    invoke-direct {p0, v0}, Lcom/personal/clock/HamiliyaDayCode;->digitSum(I)I

    move-result v0

    goto :goto_0

    .line 38
    :cond_0
    return v0
.end method


# virtual methods
.method public final dateDigit(Ljava/time/LocalDate;)I
    .locals 2
    .param p1, "date"    # Ljava/time/LocalDate;

    const-string v0, "date"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-virtual {p1}, Ljava/time/LocalDate;->getDayOfMonth()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/personal/clock/HamiliyaDayCode;->digitSum(I)I

    move-result v0

    invoke-virtual {p1}, Ljava/time/LocalDate;->getMonthValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/personal/clock/HamiliyaDayCode;->digitSum(I)I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/time/LocalDate;->getYear()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/personal/clock/HamiliyaDayCode;->digitSum(I)I

    move-result v1

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/personal/clock/HamiliyaDayCode;->reduce(I)I

    move-result v0

    return v0
.end method

.method public final dayCode(Ljava/time/LocalDate;Ljava/time/LocalDate;)I
    .locals 2
    .param p1, "birthDate"    # Ljava/time/LocalDate;
    .param p2, "today"    # Ljava/time/LocalDate;

    const-string v0, "birthDate"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "today"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-virtual {p0, p2}, Lcom/personal/clock/HamiliyaDayCode;->dateDigit(Ljava/time/LocalDate;)I

    move-result v0

    invoke-virtual {p0, p1}, Lcom/personal/clock/HamiliyaDayCode;->dateDigit(Ljava/time/LocalDate;)I

    move-result v1

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/personal/clock/HamiliyaDayCode;->reduce(I)I

    move-result v0

    return v0
.end method

.method public final todayMoscow()Ljava/time/LocalDate;
    .locals 2

    .line 17
    sget-object v0, Lcom/personal/clock/HamiliyaDayCode;->MOSCOW:Ljava/time/ZoneId;

    invoke-static {v0}, Ljava/time/LocalDate;->now(Ljava/time/ZoneId;)Ljava/time/LocalDate;

    move-result-object v0

    const-string v1, "now(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
