.class public final Lcom/personal/clock/ClockActivity$weatherRefresh$1;
.super Ljava/lang/Object;
.source "ClockActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/personal/clock/ClockActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/personal/clock/ClockActivity$weatherRefresh$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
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


# instance fields
.field final synthetic this$0:Lcom/personal/clock/ClockActivity;


# direct methods
.method constructor <init>(Lcom/personal/clock/ClockActivity;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/personal/clock/ClockActivity;

    iput-object p1, p0, Lcom/personal/clock/ClockActivity$weatherRefresh$1;->this$0:Lcom/personal/clock/ClockActivity;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 54
    iget-object v0, p0, Lcom/personal/clock/ClockActivity$weatherRefresh$1;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v0}, Lcom/personal/clock/ClockActivity;->access$getLastLatitude$p(Lcom/personal/clock/ClockActivity;)Ljava/lang/Double;

    move-result-object v0

    .line 55
    .local v0, "latitude":Ljava/lang/Double;
    iget-object v1, p0, Lcom/personal/clock/ClockActivity$weatherRefresh$1;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v1}, Lcom/personal/clock/ClockActivity;->access$getLastLongitude$p(Lcom/personal/clock/ClockActivity;)Ljava/lang/Double;

    move-result-object v1

    .line 56
    .local v1, "longitude":Ljava/lang/Double;
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 57
    iget-object v2, p0, Lcom/personal/clock/ClockActivity$weatherRefresh$1;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v2}, Lcom/personal/clock/ClockActivity;->access$getWeatherHelper$p(Lcom/personal/clock/ClockActivity;)Lcom/personal/clock/WeatherHelper;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, "weatherHelper"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/personal/clock/WeatherHelper;->fetch(DD)V

    .line 58
    iget-object v2, p0, Lcom/personal/clock/ClockActivity$weatherRefresh$1;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v2, v3, v4}, Lcom/personal/clock/ClockActivity;->access$setLastWeatherRequest$p(Lcom/personal/clock/ClockActivity;J)V

    .line 60
    :cond_1
    iget-object v2, p0, Lcom/personal/clock/ClockActivity$weatherRefresh$1;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v2}, Lcom/personal/clock/ClockActivity;->access$getMainHandler$p(Lcom/personal/clock/ClockActivity;)Landroid/os/Handler;

    move-result-object v2

    move-object v3, p0

    check-cast v3, Ljava/lang/Runnable;

    const-wide/32 v4, 0xdbba0

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 61
    return-void
.end method
