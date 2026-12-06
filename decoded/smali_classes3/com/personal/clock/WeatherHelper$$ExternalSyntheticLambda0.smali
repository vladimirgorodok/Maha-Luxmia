.class public final synthetic Lcom/personal/clock/WeatherHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:D

.field public final synthetic f$1:D

.field public final synthetic f$2:Lcom/personal/clock/WeatherHelper;


# direct methods
.method public synthetic constructor <init>(DDLcom/personal/clock/WeatherHelper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/personal/clock/WeatherHelper$$ExternalSyntheticLambda0;->f$0:D

    iput-wide p3, p0, Lcom/personal/clock/WeatherHelper$$ExternalSyntheticLambda0;->f$1:D

    iput-object p5, p0, Lcom/personal/clock/WeatherHelper$$ExternalSyntheticLambda0;->f$2:Lcom/personal/clock/WeatherHelper;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-wide v0, p0, Lcom/personal/clock/WeatherHelper$$ExternalSyntheticLambda0;->f$0:D

    iget-wide v2, p0, Lcom/personal/clock/WeatherHelper$$ExternalSyntheticLambda0;->f$1:D

    iget-object v4, p0, Lcom/personal/clock/WeatherHelper$$ExternalSyntheticLambda0;->f$2:Lcom/personal/clock/WeatherHelper;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/personal/clock/WeatherHelper;->$r8$lambda$LxRqnrzS-sk3Ch4fuIs6cZetHpY(DDLcom/personal/clock/WeatherHelper;)V

    return-void
.end method
