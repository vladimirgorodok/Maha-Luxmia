.class public final Lcom/personal/clock/LocationHelper;
.super Ljava/lang/Object;
.source "LocationHelper.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/personal/clock/LocationHelper$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLocationHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LocationHelper.kt\ncom/personal/clock/LocationHelper\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,84:1\n1#2:85\n1855#3,2:86\n*S KotlinDebug\n*F\n+ 1 LocationHelper.kt\ncom/personal/clock/LocationHelper\n*L\n61#1:86,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \u00112\u00020\u0001:\u0001\u0011B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0018\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0002\u0010\u0008J\u0006\u0010\u000f\u001a\u00020\u0007J\u0006\u0010\u0010\u001a\u00020\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0004\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/personal/clock/LocationHelper;",
        "",
        "context",
        "Landroid/content/Context;",
        "onLocation",
        "Lkotlin/Function2;",
        "",
        "",
        "(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)V",
        "listener",
        "Landroid/location/LocationListener;",
        "mainHandler",
        "Landroid/os/Handler;",
        "manager",
        "Landroid/location/LocationManager;",
        "start",
        "stop",
        "Companion",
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
.field public static final Companion:Lcom/personal/clock/LocationHelper$Companion;


# instance fields
.field private final context:Landroid/content/Context;

.field private listener:Landroid/location/LocationListener;

.field private final mainHandler:Landroid/os/Handler;

.field private final manager:Landroid/location/LocationManager;

.field private final onLocation:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/personal/clock/LocationHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/personal/clock/LocationHelper$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/personal/clock/LocationHelper;->Companion:Lcom/personal/clock/LocationHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "onLocation"    # Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Double;",
            "-",
            "Ljava/lang/Double;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLocation"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/personal/clock/LocationHelper;->context:Landroid/content/Context;

    .line 16
    iput-object p2, p0, Lcom/personal/clock/LocationHelper;->onLocation:Lkotlin/jvm/functions/Function2;

    .line 18
    iget-object v0, p0, Lcom/personal/clock/LocationHelper;->context:Landroid/content/Context;

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.location.LocationManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/personal/clock/LocationHelper;->manager:Landroid/location/LocationManager;

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/personal/clock/LocationHelper;->mainHandler:Landroid/os/Handler;

    .line 14
    return-void
.end method

.method public static final synthetic access$getOnLocation$p(Lcom/personal/clock/LocationHelper;)Lkotlin/jvm/functions/Function2;
    .locals 1
    .param p0, "$this"    # Lcom/personal/clock/LocationHelper;

    .line 14
    iget-object v0, p0, Lcom/personal/clock/LocationHelper;->onLocation:Lkotlin/jvm/functions/Function2;

    return-object v0
.end method


# virtual methods
.method public final start()V
    .locals 18

    .line 29
    move-object/from16 v1, p0

    const-string v2, "gps"

    const-string v3, "network"

    sget-object v0, Lcom/personal/clock/LocationHelper;->Companion:Lcom/personal/clock/LocationHelper$Companion;

    iget-object v4, v1, Lcom/personal/clock/LocationHelper;->context:Landroid/content/Context;

    invoke-virtual {v0, v4}, Lcom/personal/clock/LocationHelper$Companion;->hasPermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 31
    :cond_0
    nop

    .line 32
    :try_start_0
    iget-object v0, v1, Lcom/personal/clock/LocationHelper;->manager:Landroid/location/LocationManager;

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    if-nez v0, :cond_1

    .line 33
    iget-object v0, v1, Lcom/personal/clock/LocationHelper;->manager:Landroid/location/LocationManager;

    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    goto :goto_0

    .line 34
    :catch_0
    move-exception v0

    .line 35
    .local v0, "e":Ljava/lang/SecurityException;
    const/4 v4, 0x0

    move-object v0, v4

    .line 31
    .end local v0    # "e":Ljava/lang/SecurityException;
    :goto_0
    move-object v4, v0

    .line 37
    .local v4, "last":Landroid/location/Location;
    if-eqz v4, :cond_2

    move-object v0, v4

    .line 85
    .local v0, "it":Landroid/location/Location;
    const/4 v5, 0x0

    .line 37
    .local v5, "$i$a$-let-LocationHelper$start$1":I
    iget-object v6, v1, Lcom/personal/clock/LocationHelper;->onLocation:Lkotlin/jvm/functions/Function2;

    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .end local v0    # "it":Landroid/location/Location;
    .end local v5    # "$i$a$-let-LocationHelper$start$1":I
    :cond_2
    new-instance v0, Lcom/personal/clock/LocationHelper$start$callback$1;

    invoke-direct {v0, v1}, Lcom/personal/clock/LocationHelper$start$callback$1;-><init>(Lcom/personal/clock/LocationHelper;)V

    move-object v5, v0

    .line 51
    .local v5, "callback":Lcom/personal/clock/LocationHelper$start$callback$1;
    move-object v0, v5

    check-cast v0, Landroid/location/LocationListener;

    iput-object v0, v1, Lcom/personal/clock/LocationHelper;->listener:Landroid/location/LocationListener;

    .line 53
    iget-object v0, v1, Lcom/personal/clock/LocationHelper;->context:Landroid/content/Context;

    const-string v6, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v0, v6}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    move v6, v0

    .line 55
    .local v6, "fine":Z
    if-eqz v6, :cond_4

    .line 56
    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_2

    .line 58
    :cond_4
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 55
    :goto_2
    move-object v2, v0

    .line 61
    .local v2, "providers":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 86
    .local v7, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object/from16 v16, v9

    check-cast v16, Ljava/lang/String;

    .local v16, "provider":Ljava/lang/String;
    const/16 v17, 0x0

    .line 62
    .local v17, "$i$a$-forEach-LocationHelper$start$2":I
    nop

    .line 63
    :try_start_1
    iget-object v10, v1, Lcom/personal/clock/LocationHelper;->manager:Landroid/location/LocationManager;

    const-wide/32 v12, 0x927c0

    const/high16 v14, 0x447a0000    # 1000.0f

    move-object v15, v5

    check-cast v15, Landroid/location/LocationListener;

    move-object/from16 v11, v16

    invoke-virtual/range {v10 .. v15}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    .line 66
    :catch_1
    move-exception v0

    goto :goto_4

    .line 64
    :catch_2
    move-exception v0

    .line 69
    :goto_4
    nop

    .line 86
    .end local v16    # "provider":Ljava/lang/String;
    .end local v17    # "$i$a$-forEach-LocationHelper$start$2":I
    nop

    .end local v9    # "element$iv":Ljava/lang/Object;
    goto :goto_3

    .line 87
    :cond_5
    nop

    .line 70
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    return-void
.end method

.method public final stop()V
    .locals 3

    .line 73
    iget-object v0, p0, Lcom/personal/clock/LocationHelper;->listener:Landroid/location/LocationListener;

    if-eqz v0, :cond_0

    .local v0, "current":Landroid/location/LocationListener;
    const/4 v1, 0x0

    .line 74
    .local v1, "$i$a$-let-LocationHelper$stop$1":I
    nop

    .line 75
    :try_start_0
    iget-object v2, p0, Lcom/personal/clock/LocationHelper;->manager:Landroid/location/LocationManager;

    invoke-virtual {v2, v0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 76
    :catch_0
    move-exception v2

    .line 79
    :goto_0
    nop

    .line 73
    .end local v0    # "current":Landroid/location/LocationListener;
    .end local v1    # "$i$a$-let-LocationHelper$stop$1":I
    nop

    .line 80
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/personal/clock/LocationHelper;->listener:Landroid/location/LocationListener;

    .line 81
    iget-object v1, p0, Lcom/personal/clock/LocationHelper;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 82
    return-void
.end method
