.class public final Lcom/personal/clock/Solar$SunTimes;
.super Ljava/lang/Object;
.source "Solar.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/personal/clock/Solar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SunTimes"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0010\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0007J&\u0010\u000c\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\rJ\u0013\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0006\u0010\u0007R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\t\u0010\u0007\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/personal/clock/Solar$SunTimes;",
        "",
        "sunriseUtcMillis",
        "",
        "sunsetUtcMillis",
        "(Ljava/lang/Long;Ljava/lang/Long;)V",
        "getSunriseUtcMillis",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "getSunsetUtcMillis",
        "component1",
        "component2",
        "copy",
        "(Ljava/lang/Long;Ljava/lang/Long;)Lcom/personal/clock/Solar$SunTimes;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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
.field private final sunriseUtcMillis:Ljava/lang/Long;

.field private final sunsetUtcMillis:Ljava/lang/Long;


# direct methods
.method public constructor <init>(Ljava/lang/Long;Ljava/lang/Long;)V
    .locals 0
    .param p1, "sunriseUtcMillis"    # Ljava/lang/Long;
    .param p2, "sunsetUtcMillis"    # Ljava/lang/Long;

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    iput-object p2, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    return-void
.end method

.method public static synthetic copy$default(Lcom/personal/clock/Solar$SunTimes;Ljava/lang/Long;Ljava/lang/Long;ILjava/lang/Object;)Lcom/personal/clock/Solar$SunTimes;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/personal/clock/Solar$SunTimes;->copy(Ljava/lang/Long;Ljava/lang/Long;)Lcom/personal/clock/Solar$SunTimes;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    return-object v0
.end method

.method public final component2()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    return-object v0
.end method

.method public final copy(Ljava/lang/Long;Ljava/lang/Long;)Lcom/personal/clock/Solar$SunTimes;
    .locals 1

    new-instance v0, Lcom/personal/clock/Solar$SunTimes;

    invoke-direct {v0, p1, p2}, Lcom/personal/clock/Solar$SunTimes;-><init>(Ljava/lang/Long;Ljava/lang/Long;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/personal/clock/Solar$SunTimes;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/personal/clock/Solar$SunTimes;

    iget-object v3, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    iget-object v4, v1, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    iget-object v1, v1, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getSunriseUtcMillis()Ljava/lang/Long;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    return-object v0
.end method

.method public final getSunsetUtcMillis()Ljava/lang/Long;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v2, v1

    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/personal/clock/Solar$SunTimes;->sunriseUtcMillis:Ljava/lang/Long;

    iget-object v1, p0, Lcom/personal/clock/Solar$SunTimes;->sunsetUtcMillis:Ljava/lang/Long;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SunTimes(sunriseUtcMillis="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", sunsetUtcMillis="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
