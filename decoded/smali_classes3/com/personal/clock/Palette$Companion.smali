.class public final Lcom/personal/clock/Palette$Companion;
.super Ljava/lang/Object;
.source "Palette.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/personal/clock/Palette;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0004\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\u00042\u0006\u0010\r\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0015J \u0010\u0016\u001a\u00020\u00122\u0006\u0010\u0017\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u00122\u0006\u0010\u000e\u001a\u00020\u000fH\u0002R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0011\u0010\t\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0006\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/personal/clock/Palette$Companion;",
        "",
        "()V",
        "DAY",
        "Lcom/personal/clock/Palette;",
        "getDAY",
        "()Lcom/personal/clock/Palette;",
        "NIGHT",
        "getNIGHT",
        "TWILIGHT",
        "getTWILIGHT",
        "blend",
        "a",
        "b",
        "t",
        "",
        "fromHour",
        "hour",
        "",
        "fromSolarElevation",
        "elevationDegrees",
        "",
        "mix",
        "c1",
        "c2",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/personal/clock/Palette$Companion;-><init>()V

    return-void
.end method

.method private final mix(IIF)I
    .locals 8
    .param p1, "c1"    # I
    .param p2, "c2"    # I
    .param p3, "t"    # F

    .line 105
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p3

    add-float/2addr v0, v1

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 106
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    mul-float/2addr v4, p3

    add-float/2addr v3, v4

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v3

    invoke-static {v3, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 107
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    mul-float/2addr v5, p3

    add-float/2addr v4, v5

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    invoke-static {v4, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    .line 108
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    int-to-float v5, v5

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    sub-int/2addr v6, v7

    int-to-float v6, v6

    mul-float/2addr v6, p3

    add-float/2addr v5, v6

    invoke-static {v5}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v5

    invoke-static {v5, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 104
    invoke-static {v0, v3, v4, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 109
    return v0
.end method


# virtual methods
.method public final blend(Lcom/personal/clock/Palette;Lcom/personal/clock/Palette;F)Lcom/personal/clock/Palette;
    .locals 19
    .param p1, "a"    # Lcom/personal/clock/Palette;
    .param p2, "b"    # Lcom/personal/clock/Palette;
    .param p3, "t"    # F

    move-object/from16 v0, p0

    move/from16 v1, p3

    const-string v2, "a"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "b"

    move-object/from16 v4, p2

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    new-instance v2, Lcom/personal/clock/Palette;

    .line 89
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getBgCenter()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getBgCenter()I

    move-result v6

    invoke-direct {v0, v5, v6, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v6

    .line 90
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getBgEdge()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getBgEdge()I

    move-result v7

    invoke-direct {v0, v5, v7, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v7

    .line 91
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getRing()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getRing()I

    move-result v8

    invoke-direct {v0, v5, v8, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v8

    .line 92
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getInnerRing()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getInnerRing()I

    move-result v9

    invoke-direct {v0, v5, v9, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v9

    .line 93
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getTick()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getTick()I

    move-result v10

    invoke-direct {v0, v5, v10, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v10

    .line 94
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getHourTick()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getHourTick()I

    move-result v11

    invoke-direct {v0, v5, v11, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v11

    .line 95
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v12

    invoke-direct {v0, v5, v12, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v12

    .line 96
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getAccentGlow()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getAccentGlow()I

    move-result v13

    invoke-direct {v0, v5, v13, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v13

    .line 97
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v14

    invoke-direct {v0, v5, v14, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v14

    .line 98
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getMinuteHand()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getMinuteHand()I

    move-result v15

    invoke-direct {v0, v5, v15, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v15

    .line 99
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getSecondHand()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getSecondHand()I

    move-result v3

    invoke-direct {v0, v5, v3, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v16

    .line 100
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getText()I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getText()I

    move-result v5

    invoke-direct {v0, v3, v5, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v17

    .line 101
    invoke-virtual/range {p1 .. p1}, Lcom/personal/clock/Palette;->getNumberBase()I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/Palette;->getNumberBase()I

    move-result v5

    invoke-direct {v0, v3, v5, v1}, Lcom/personal/clock/Palette$Companion;->mix(IIF)I

    move-result v18

    .line 88
    move-object v5, v2

    invoke-direct/range {v5 .. v18}, Lcom/personal/clock/Palette;-><init>(IIIIIIIIIIIII)V

    .line 102
    return-object v2
.end method

.method public final fromHour(I)Lcom/personal/clock/Palette;
    .locals 4
    .param p1, "hour"    # I

    .line 84
    add-int/lit8 v0, p1, -0x6

    int-to-double v0, v0

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    div-double/2addr v0, v2

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    mul-double/2addr v0, v2

    .line 85
    .local v0, "elevation":D
    invoke-virtual {p0, v0, v1}, Lcom/personal/clock/Palette$Companion;->fromSolarElevation(D)Lcom/personal/clock/Palette;

    move-result-object v2

    return-object v2
.end method

.method public final fromSolarElevation(D)Lcom/personal/clock/Palette;
    .locals 9
    .param p1, "elevationDegrees"    # D

    .line 71
    nop

    .line 72
    const-wide/high16 v0, -0x3fd8000000000000L    # -12.0

    cmpg-double v0, p1, v0

    if-gtz v0, :cond_0

    invoke-virtual {p0}, Lcom/personal/clock/Palette$Companion;->getNIGHT()Lcom/personal/clock/Palette;

    move-result-object v0

    goto :goto_0

    .line 73
    :cond_0
    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    cmpg-double v0, p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const-wide/high16 v3, 0x4028000000000000L    # 12.0

    if-gtz v0, :cond_1

    .line 74
    invoke-virtual {p0}, Lcom/personal/clock/Palette$Companion;->getNIGHT()Lcom/personal/clock/Palette;

    move-result-object v0

    invoke-virtual {p0}, Lcom/personal/clock/Palette$Companion;->getTWILIGHT()Lcom/personal/clock/Palette;

    move-result-object v5

    add-double/2addr v3, p1

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    div-double/2addr v3, v6

    double-to-float v3, v3

    invoke-static {v3, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 73
    invoke-virtual {p0, v0, v5, v1}, Lcom/personal/clock/Palette$Companion;->blend(Lcom/personal/clock/Palette;Lcom/personal/clock/Palette;F)Lcom/personal/clock/Palette;

    move-result-object v0

    goto :goto_0

    .line 76
    :cond_1
    const-wide/high16 v5, 0x4020000000000000L    # 8.0

    cmpg-double v0, p1, v5

    if-gtz v0, :cond_2

    invoke-virtual {p0}, Lcom/personal/clock/Palette$Companion;->getTWILIGHT()Lcom/personal/clock/Palette;

    move-result-object v0

    goto :goto_0

    .line 77
    :cond_2
    const-wide/high16 v7, 0x4034000000000000L    # 20.0

    cmpg-double v0, p1, v7

    if-gtz v0, :cond_3

    .line 78
    invoke-virtual {p0}, Lcom/personal/clock/Palette$Companion;->getTWILIGHT()Lcom/personal/clock/Palette;

    move-result-object v0

    invoke-virtual {p0}, Lcom/personal/clock/Palette$Companion;->getDAY()Lcom/personal/clock/Palette;

    move-result-object v7

    sub-double v5, p1, v5

    div-double/2addr v5, v3

    double-to-float v3, v5

    invoke-static {v3, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 77
    invoke-virtual {p0, v0, v7, v1}, Lcom/personal/clock/Palette$Companion;->blend(Lcom/personal/clock/Palette;Lcom/personal/clock/Palette;F)Lcom/personal/clock/Palette;

    move-result-object v0

    goto :goto_0

    .line 80
    :cond_3
    invoke-virtual {p0}, Lcom/personal/clock/Palette$Companion;->getDAY()Lcom/personal/clock/Palette;

    move-result-object v0

    .line 81
    :goto_0
    return-object v0
.end method

.method public final getDAY()Lcom/personal/clock/Palette;
    .locals 1

    .line 55
    invoke-static {}, Lcom/personal/clock/Palette;->access$getDAY$cp()Lcom/personal/clock/Palette;

    move-result-object v0

    return-object v0
.end method

.method public final getNIGHT()Lcom/personal/clock/Palette;
    .locals 1

    .line 23
    invoke-static {}, Lcom/personal/clock/Palette;->access$getNIGHT$cp()Lcom/personal/clock/Palette;

    move-result-object v0

    return-object v0
.end method

.method public final getTWILIGHT()Lcom/personal/clock/Palette;
    .locals 1

    .line 39
    invoke-static {}, Lcom/personal/clock/Palette;->access$getTWILIGHT$cp()Lcom/personal/clock/Palette;

    move-result-object v0

    return-object v0
.end method
