.class public final Lcom/personal/clock/ClockView$frameCallback$1;
.super Ljava/lang/Object;
.source "ClockView.kt"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/personal/clock/ClockView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/personal/clock/ClockView$frameCallback$1",
        "Landroid/view/Choreographer$FrameCallback;",
        "doFrame",
        "",
        "frameTimeNanos",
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
.field final synthetic this$0:Lcom/personal/clock/ClockView;


# direct methods
.method constructor <init>(Lcom/personal/clock/ClockView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/personal/clock/ClockView;

    iput-object p1, p0, Lcom/personal/clock/ClockView$frameCallback$1;->this$0:Lcom/personal/clock/ClockView;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 2
    .param p1, "frameTimeNanos"    # J

    .line 70
    iget-object v0, p0, Lcom/personal/clock/ClockView$frameCallback$1;->this$0:Lcom/personal/clock/ClockView;

    invoke-static {v0}, Lcom/personal/clock/ClockView;->access$update(Lcom/personal/clock/ClockView;)V

    .line 71
    iget-object v0, p0, Lcom/personal/clock/ClockView$frameCallback$1;->this$0:Lcom/personal/clock/ClockView;

    invoke-virtual {v0}, Lcom/personal/clock/ClockView;->invalidate()V

    .line 72
    iget-object v0, p0, Lcom/personal/clock/ClockView$frameCallback$1;->this$0:Lcom/personal/clock/ClockView;

    invoke-static {v0}, Lcom/personal/clock/ClockView;->access$getChoreographer$p(Lcom/personal/clock/ClockView;)Landroid/view/Choreographer;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 73
    return-void
.end method
