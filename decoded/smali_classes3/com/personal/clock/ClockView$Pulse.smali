.class final Lcom/personal/clock/ClockView$Pulse;
.super Ljava/lang/Object;
.source "ClockView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/personal/clock/ClockView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pulse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000bJ\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\nH\u00c6\u0003J;\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\r\u00a8\u0006!"
    }
    d2 = {
        "Lcom/personal/clock/ClockView$Pulse;",
        "",
        "number",
        "",
        "hand",
        "Lcom/personal/clock/ClockView$Hand;",
        "startedAt",
        "",
        "duration",
        "power",
        "",
        "(ILcom/personal/clock/ClockView$Hand;JJF)V",
        "getDuration",
        "()J",
        "getHand",
        "()Lcom/personal/clock/ClockView$Hand;",
        "getNumber",
        "()I",
        "getPower",
        "()F",
        "getStartedAt",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private final duration:J

.field private final hand:Lcom/personal/clock/ClockView$Hand;

.field private final number:I

.field private final power:F

.field private final startedAt:J


# direct methods
.method public constructor <init>(ILcom/personal/clock/ClockView$Hand;JJF)V
    .locals 1
    .param p1, "number"    # I
    .param p2, "hand"    # Lcom/personal/clock/ClockView$Hand;
    .param p3, "startedAt"    # J
    .param p5, "duration"    # J
    .param p7, "power"    # F

    const-string v0, "hand"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput p1, p0, Lcom/personal/clock/ClockView$Pulse;->number:I

    .line 50
    iput-object p2, p0, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    .line 51
    iput-wide p3, p0, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    .line 52
    iput-wide p5, p0, Lcom/personal/clock/ClockView$Pulse;->duration:J

    .line 53
    iput p7, p0, Lcom/personal/clock/ClockView$Pulse;->power:F

    .line 48
    return-void
.end method

.method public static synthetic copy$default(Lcom/personal/clock/ClockView$Pulse;ILcom/personal/clock/ClockView$Hand;JJFILjava/lang/Object;)Lcom/personal/clock/ClockView$Pulse;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/personal/clock/ClockView$Pulse;->number:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    :cond_1
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget-wide p5, p0, Lcom/personal/clock/ClockView$Pulse;->duration:J

    :cond_3
    move-wide v2, p5

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p7, p0, Lcom/personal/clock/ClockView$Pulse;->power:F

    :cond_4
    move v4, p7

    move-object p2, p0

    move p3, p1

    move-object p4, p9

    move-wide p5, v0

    move-wide p7, v2

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/personal/clock/ClockView$Pulse;->copy(ILcom/personal/clock/ClockView$Hand;JJF)Lcom/personal/clock/ClockView$Pulse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/personal/clock/ClockView$Pulse;->number:I

    return v0
.end method

.method public final component2()Lcom/personal/clock/ClockView$Hand;
    .locals 1

    iget-object v0, p0, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    return-object v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/personal/clock/ClockView$Pulse;->duration:J

    return-wide v0
.end method

.method public final component5()F
    .locals 1

    iget v0, p0, Lcom/personal/clock/ClockView$Pulse;->power:F

    return v0
.end method

.method public final copy(ILcom/personal/clock/ClockView$Hand;JJF)Lcom/personal/clock/ClockView$Pulse;
    .locals 10

    const-string v0, "hand"

    move-object v9, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/personal/clock/ClockView$Pulse;

    move-object v1, v0

    move v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/personal/clock/ClockView$Pulse;-><init>(ILcom/personal/clock/ClockView$Hand;JJF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/personal/clock/ClockView$Pulse;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/personal/clock/ClockView$Pulse;

    iget v3, p0, Lcom/personal/clock/ClockView$Pulse;->number:I

    iget v4, v1, Lcom/personal/clock/ClockView$Pulse;->number:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    iget-object v4, v1, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    iget-wide v5, v1, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/personal/clock/ClockView$Pulse;->duration:J

    iget-wide v5, v1, Lcom/personal/clock/ClockView$Pulse;->duration:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/personal/clock/ClockView$Pulse;->power:F

    iget v1, v1, Lcom/personal/clock/ClockView$Pulse;->power:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDuration()J
    .locals 2

    .line 52
    iget-wide v0, p0, Lcom/personal/clock/ClockView$Pulse;->duration:J

    return-wide v0
.end method

.method public final getHand()Lcom/personal/clock/ClockView$Hand;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    return-object v0
.end method

.method public final getNumber()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/personal/clock/ClockView$Pulse;->number:I

    return v0
.end method

.method public final getPower()F
    .locals 1

    .line 53
    iget v0, p0, Lcom/personal/clock/ClockView$Pulse;->power:F

    return v0
.end method

.method public final getStartedAt()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/personal/clock/ClockView$Pulse;->number:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    invoke-virtual {v2}, Lcom/personal/clock/ClockView$Hand;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/personal/clock/ClockView$Pulse;->duration:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/personal/clock/ClockView$Pulse;->power:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/personal/clock/ClockView$Pulse;->number:I

    iget-object v1, p0, Lcom/personal/clock/ClockView$Pulse;->hand:Lcom/personal/clock/ClockView$Hand;

    iget-wide v2, p0, Lcom/personal/clock/ClockView$Pulse;->startedAt:J

    iget-wide v4, p0, Lcom/personal/clock/ClockView$Pulse;->duration:J

    iget v6, p0, Lcom/personal/clock/ClockView$Pulse;->power:F

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Pulse(number="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", hand="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", startedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", duration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", power="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
