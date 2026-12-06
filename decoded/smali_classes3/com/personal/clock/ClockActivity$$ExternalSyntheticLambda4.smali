.class public final synthetic Lcom/personal/clock/ClockActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/personal/clock/ClockActivity;

.field public final synthetic f$1:D

.field public final synthetic f$2:D


# direct methods
.method public synthetic constructor <init>(Lcom/personal/clock/ClockActivity;DD)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/personal/clock/ClockActivity$$ExternalSyntheticLambda4;->f$0:Lcom/personal/clock/ClockActivity;

    iput-wide p2, p0, Lcom/personal/clock/ClockActivity$$ExternalSyntheticLambda4;->f$1:D

    iput-wide p4, p0, Lcom/personal/clock/ClockActivity$$ExternalSyntheticLambda4;->f$2:D

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/personal/clock/ClockActivity$$ExternalSyntheticLambda4;->f$0:Lcom/personal/clock/ClockActivity;

    iget-wide v1, p0, Lcom/personal/clock/ClockActivity$$ExternalSyntheticLambda4;->f$1:D

    iget-wide v3, p0, Lcom/personal/clock/ClockActivity$$ExternalSyntheticLambda4;->f$2:D

    invoke-static {v0, v1, v2, v3, v4}, Lcom/personal/clock/ClockActivity;->$r8$lambda$SRZqA6FIO_64kuqDPpn6ozPHq3M(Lcom/personal/clock/ClockActivity;DD)V

    return-void
.end method
