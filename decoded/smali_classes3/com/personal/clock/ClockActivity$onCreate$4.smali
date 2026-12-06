.class final Lcom/personal/clock/ClockActivity$onCreate$4;
.super Lkotlin/jvm/internal/Lambda;
.source "ClockActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/personal/clock/ClockActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/Float;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "temperature",
        "",
        "code",
        "",
        "invoke",
        "(Ljava/lang/Float;Ljava/lang/Integer;)V"
    }
    k = 0x3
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
    .locals 1

    iput-object p1, p0, Lcom/personal/clock/ClockActivity$onCreate$4;->this$0:Lcom/personal/clock/ClockActivity;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 90
    move-object v0, p1

    check-cast v0, Ljava/lang/Float;

    move-object v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {p0, v0, v1}, Lcom/personal/clock/ClockActivity$onCreate$4;->invoke(Ljava/lang/Float;Ljava/lang/Integer;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Float;Ljava/lang/Integer;)V
    .locals 1
    .param p1, "temperature"    # Ljava/lang/Float;
    .param p2, "code"    # Ljava/lang/Integer;

    .line 91
    if-nez p1, :cond_0

    if-eqz p2, :cond_2

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/personal/clock/ClockActivity$onCreate$4;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v0}, Lcom/personal/clock/ClockActivity;->access$getClockView$p(Lcom/personal/clock/ClockActivity;)Lcom/personal/clock/ClockView;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "clockView"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-virtual {v0, p1, p2}, Lcom/personal/clock/ClockView;->setWeather(Ljava/lang/Float;Ljava/lang/Integer;)V

    .line 94
    :cond_2
    iget-object v0, p0, Lcom/personal/clock/ClockActivity$onCreate$4;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v0}, Lcom/personal/clock/ClockActivity;->access$getRefreshPending$p(Lcom/personal/clock/ClockActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/personal/clock/ClockActivity$onCreate$4;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v0}, Lcom/personal/clock/ClockActivity;->access$finishRefresh(Lcom/personal/clock/ClockActivity;)V

    .line 95
    :cond_3
    return-void
.end method
