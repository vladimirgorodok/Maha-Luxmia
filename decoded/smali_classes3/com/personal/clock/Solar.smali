.class public final Lcom/personal/clock/Solar;
.super Ljava/lang/Object;
.source "Solar.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/personal/clock/Solar$SunTimes;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u000bB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0008J\u001e\u0010\t\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0008\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/personal/clock/Solar;",
        "",
        "()V",
        "elevationDegrees",
        "",
        "latitude",
        "longitude",
        "utcMillis",
        "",
        "sunTimes",
        "Lcom/personal/clock/Solar$SunTimes;",
        "SunTimes",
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
.field public static final INSTANCE:Lcom/personal/clock/Solar;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/personal/clock/Solar;

    invoke-direct {v0}, Lcom/personal/clock/Solar;-><init>()V

    sput-object v0, Lcom/personal/clock/Solar;->INSTANCE:Lcom/personal/clock/Solar;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final elevationDegrees(DDJ)D
    .locals 34
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D
    .param p5, "utcMillis"    # J

    .line 72
    move-wide/from16 v0, p5

    long-to-double v2, v0

    const-wide v4, 0x4194997000000000L    # 8.64E7

    div-double/2addr v2, v4

    const-wide v4, 0x41429ec5c0000000L    # 2440587.5

    add-double/2addr v2, v4

    .line 73
    .local v2, "julianDay":D
    const-wide v4, 0x4142b42c80000000L    # 2451545.0

    sub-double v4, v2, v4

    .line 75
    .local v4, "n":D
    const-wide v6, 0x3fef8a6c6a8c65d4L    # 0.9856474

    mul-double/2addr v6, v4

    const-wide v8, 0x4071875c28f5c28fL    # 280.46

    add-double/2addr v6, v8

    const-wide v8, 0x4076800000000000L    # 360.0

    rem-double/2addr v6, v8

    .line 76
    .local v6, "meanLongitude":D
    const-wide/16 v10, 0x0

    cmpg-double v12, v6, v10

    if-gez v12, :cond_0

    add-double/2addr v6, v8

    .line 78
    :cond_0
    const-wide v12, 0x3fef8a09a3edb072L    # 0.9856003

    mul-double/2addr v12, v4

    const-wide v14, 0x40765872b020c49cL    # 357.528

    add-double/2addr v12, v14

    rem-double/2addr v12, v8

    .line 79
    .local v12, "meanAnomaly":D
    cmpg-double v14, v12, v10

    if-gez v14, :cond_1

    add-double/2addr v12, v8

    .line 80
    :cond_1
    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    .line 83
    .local v8, "g":D
    const-wide v14, 0x3ffea3d70a3d70a4L    # 1.915

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    mul-double v16, v16, v14

    add-double v16, v6, v16

    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    mul-double/2addr v14, v8

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    const-wide v18, 0x3f947ae147ae147bL    # 0.02

    mul-double v14, v14, v18

    add-double v16, v16, v14

    .line 82
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v14

    .line 85
    .local v14, "eclipticLongitude":D
    const-wide v16, 0x3e9ad7f29abcaf48L    # 4.0E-7

    mul-double v16, v16, v4

    const-wide v18, 0x403770624dd2f1aaL    # 23.439

    sub-double v18, v18, v16

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v16

    .line 87
    .local v16, "obliquity":D
    nop

    .line 88
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v20

    mul-double v10, v18, v20

    .line 89
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    .line 87
    nop

    .line 91
    .local v0, "rightAscension":D
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v18

    mul-double v10, v10, v18

    invoke-static {v10, v11}, Ljava/lang/Math;->asin(D)D

    move-result-wide v10

    .line 93
    .local v10, "declination":D
    const-wide v18, 0x403810d25beae7e6L    # 24.06570982441908

    mul-double v18, v18, v4

    const-wide v20, 0x4032b2872397ac26L    # 18.697374558

    add-double v18, v18, v20

    const-wide/high16 v20, 0x4038000000000000L    # 24.0

    rem-double v18, v18, v20

    .line 94
    .local v18, "gmst":D
    const-wide/16 v22, 0x0

    cmpg-double v22, v18, v22

    if-gez v22, :cond_2

    add-double v18, v18, v20

    .line 96
    :cond_2
    const-wide/high16 v20, 0x402e000000000000L    # 15.0

    mul-double v20, v20, v18

    add-double v20, v20, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v22

    sub-double v20, v20, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v20

    .line 97
    .local v20, "hourAngle":D
    :goto_0
    const-wide v22, 0x400921fb54442d18L    # Math.PI

    cmpl-double v22, v20, v22

    const-wide v23, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v22, :cond_3

    sub-double v20, v20, v23

    goto :goto_0

    .line 98
    :cond_3
    :goto_1
    const-wide v25, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    cmpg-double v22, v20, v25

    if-gez v22, :cond_4

    add-double v20, v20, v23

    goto :goto_1

    .line 100
    :cond_4
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v22

    .line 101
    .local v22, "lat":D
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->sin(D)D

    move-result-wide v24

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v26

    mul-double v24, v24, v26

    .line 102
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->cos(D)D

    move-result-wide v26

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v28

    mul-double v26, v26, v28

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v28

    mul-double v26, v26, v28

    .line 101
    add-double v24, v24, v26

    .line 104
    .local v24, "sinElevation":D
    const-wide/high16 v30, -0x4010000000000000L    # -1.0

    const-wide/high16 v32, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v28, v24

    invoke-static/range {v28 .. v33}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->asin(D)D

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v26

    return-wide v26
.end method

.method public final sunTimes(DDJ)Lcom/personal/clock/Solar$SunTimes;
    .locals 38
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D
    .param p5, "utcMillis"    # J

    .line 18
    const-string v0, "UTC"

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    .line 19
    .local v0, "calendar":Ljava/util/Calendar;
    move-wide/from16 v1, p5

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 20
    const/16 v3, 0xb

    const/16 v4, 0xc

    invoke-virtual {v0, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 21
    const/4 v3, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/util/Calendar;->set(II)V

    .line 22
    const/16 v4, 0xd

    invoke-virtual {v0, v4, v3}, Ljava/util/Calendar;->set(II)V

    .line 23
    const/16 v4, 0xe

    invoke-virtual {v0, v4, v3}, Ljava/util/Calendar;->set(II)V

    .line 24
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    .line 26
    .local v3, "noonUtc":J
    long-to-double v5, v3

    const-wide v7, 0x4194997000000000L    # 8.64E7

    div-double/2addr v5, v7

    const-wide v7, 0x41429ec5c0000000L    # 2440587.5

    add-double/2addr v5, v7

    .line 27
    .local v5, "julianDay":D
    const-wide v7, 0x4142b42c80000000L    # 2451545.0

    sub-double v7, v5, v7

    .line 29
    .local v7, "n":D
    const-wide v9, 0x3fef8a6c6a8c65d4L    # 0.9856474

    mul-double/2addr v9, v7

    const-wide v11, 0x4071875c28f5c28fL    # 280.46

    add-double/2addr v9, v11

    const-wide v11, 0x4076800000000000L    # 360.0

    rem-double/2addr v9, v11

    .line 30
    .local v9, "meanLongitude":D
    const-wide/16 v13, 0x0

    cmpg-double v15, v9, v13

    if-gez v15, :cond_0

    add-double/2addr v9, v11

    .line 32
    :cond_0
    const-wide v15, 0x3fef8a09a3edb072L    # 0.9856003

    mul-double/2addr v15, v7

    const-wide v17, 0x40765872b020c49cL    # 357.528

    add-double v15, v15, v17

    rem-double/2addr v15, v11

    .line 33
    .local v15, "meanAnomaly":D
    cmpg-double v13, v15, v13

    if-gez v13, :cond_1

    add-double/2addr v15, v11

    .line 34
    :cond_1
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v13

    .line 37
    .local v13, "g":D
    const-wide v17, 0x3ffea3d70a3d70a4L    # 1.915

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v19

    mul-double v19, v19, v17

    add-double v19, v9, v19

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    mul-double v17, v17, v13

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    const-wide v21, 0x3f947ae147ae147bL    # 0.02

    mul-double v17, v17, v21

    add-double v19, v19, v17

    .line 36
    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v17

    .line 39
    .local v17, "eclipticLongitude":D
    const-wide v19, 0x3e9ad7f29abcaf48L    # 4.0E-7

    mul-double v19, v19, v7

    const-wide v21, 0x403770624dd2f1aaL    # 23.439

    sub-double v21, v21, v19

    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v19

    .line 42
    .local v19, "obliquity":D
    nop

    .line 43
    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->cos(D)D

    move-result-wide v21

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v23

    mul-double v11, v21, v23

    .line 44
    move-object/from16 v21, v0

    .end local v0    # "calendar":Ljava/util/Calendar;
    .local v21, "calendar":Ljava/util/Calendar;
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    invoke-static {v11, v12, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    .line 41
    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    .line 47
    .local v0, "rightAscensionDegrees":D
    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v22

    mul-double v11, v11, v22

    invoke-static {v11, v12}, Ljava/lang/Math;->asin(D)D

    move-result-wide v11

    .line 49
    .local v11, "declination":D
    sub-double v22, v9, v0

    .line 50
    .local v22, "equationOfTime":D
    :goto_0
    const-wide v27, 0x4066800000000000L    # 180.0

    cmpl-double v2, v22, v27

    if-lez v2, :cond_2

    const-wide v24, 0x4076800000000000L    # 360.0

    sub-double v22, v22, v24

    goto :goto_0

    :cond_2
    const-wide v24, 0x4076800000000000L    # 360.0

    .line 51
    :goto_1
    const-wide v26, -0x3f99800000000000L    # -180.0

    cmpg-double v2, v22, v26

    if-gez v2, :cond_3

    add-double v22, v22, v24

    goto :goto_1

    .line 53
    :cond_3
    move-wide/from16 v24, v0

    .end local v0    # "rightAscensionDegrees":D
    .local v24, "rightAscensionDegrees":D
    long-to-double v0, v3

    const-wide/high16 v26, 0x402e000000000000L    # 15.0

    div-double v28, p3, v26

    move-wide/from16 v30, v3

    .end local v3    # "noonUtc":J
    .local v30, "noonUtc":J
    const-wide/32 v2, 0x36ee80

    long-to-double v2, v2

    mul-double v28, v28, v2

    sub-double v0, v0, v28

    div-double v28, v22, v26

    move-wide/from16 v32, v5

    .end local v5    # "julianDay":D
    .local v32, "julianDay":D
    const-wide/32 v4, 0xea60

    long-to-double v4, v4

    mul-double v28, v28, v4

    sub-double v0, v0, v28

    .line 54
    double-to-long v0, v0

    .line 52
    nop

    .line 56
    .local v0, "solarNoonUtc":J
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 58
    .local v4, "lat":D
    const-wide v28, -0x40155810624dd2f2L    # -0.833

    invoke-static/range {v28 .. v29}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v28

    invoke-static/range {v28 .. v29}, Ljava/lang/Math;->sin(D)D

    move-result-wide v28

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v34

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v36

    mul-double v34, v34, v36

    sub-double v28, v28, v34

    .line 59
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v34

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v36

    mul-double v34, v34, v36

    .line 57
    div-double v28, v28, v34

    .line 61
    .local v28, "cosHourAngle":D
    const-wide/high16 v34, 0x3ff0000000000000L    # 1.0

    cmpl-double v6, v28, v34

    move-wide/from16 v34, v4

    .end local v4    # "lat":D
    .local v34, "lat":D
    const/4 v4, 0x0

    if-lez v6, :cond_4

    new-instance v2, Lcom/personal/clock/Solar$SunTimes;

    invoke-direct {v2, v4, v4}, Lcom/personal/clock/Solar$SunTimes;-><init>(Ljava/lang/Long;Ljava/lang/Long;)V

    return-object v2

    .line 62
    :cond_4
    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    cmpg-double v5, v28, v5

    if-gez v5, :cond_5

    new-instance v2, Lcom/personal/clock/Solar$SunTimes;

    invoke-direct {v2, v4, v4}, Lcom/personal/clock/Solar$SunTimes;-><init>(Ljava/lang/Long;Ljava/lang/Long;)V

    return-object v2

    .line 64
    :cond_5
    invoke-static/range {v28 .. v29}, Ljava/lang/Math;->acos(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    div-double v4, v4, v26

    mul-double/2addr v4, v2

    double-to-long v2, v4

    .line 65
    .local v2, "halfDayMillis":J
    new-instance v4, Lcom/personal/clock/Solar$SunTimes;

    .line 66
    sub-long v5, v0, v2

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 67
    add-long v26, v0, v2

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 65
    invoke-direct {v4, v5, v6}, Lcom/personal/clock/Solar$SunTimes;-><init>(Ljava/lang/Long;Ljava/lang/Long;)V

    return-object v4
.end method
