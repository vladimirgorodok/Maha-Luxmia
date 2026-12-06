.class final enum Lcom/personal/clock/ClockView$Hand;
.super Ljava/lang/Enum;
.source "ClockView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/personal/clock/ClockView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Hand"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/personal/clock/ClockView$Hand;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000b\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u001f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/personal/clock/ClockView$Hand;",
        "",
        "duration",
        "",
        "power",
        "",
        "widthFactor",
        "(Ljava/lang/String;IJFF)V",
        "getDuration",
        "()J",
        "getPower",
        "()F",
        "getWidthFactor",
        "HOUR",
        "MINUTE",
        "SECOND",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/personal/clock/ClockView$Hand;

.field public static final enum HOUR:Lcom/personal/clock/ClockView$Hand;

.field public static final enum MINUTE:Lcom/personal/clock/ClockView$Hand;

.field public static final enum SECOND:Lcom/personal/clock/ClockView$Hand;


# instance fields
.field private final duration:J

.field private final power:F

.field private final widthFactor:F


# direct methods
.method private static final synthetic $values()[Lcom/personal/clock/ClockView$Hand;
    .locals 3

    sget-object v0, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    sget-object v1, Lcom/personal/clock/ClockView$Hand;->MINUTE:Lcom/personal/clock/ClockView$Hand;

    sget-object v2, Lcom/personal/clock/ClockView$Hand;->SECOND:Lcom/personal/clock/ClockView$Hand;

    filled-new-array {v0, v1, v2}, [Lcom/personal/clock/ClockView$Hand;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 43
    new-instance v7, Lcom/personal/clock/ClockView$Hand;

    const-string v1, "HOUR"

    const/4 v2, 0x0

    const-wide/16 v3, 0x640

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3fb9999a    # 1.45f

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/personal/clock/ClockView$Hand;-><init>(Ljava/lang/String;IJFF)V

    sput-object v7, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    .line 44
    new-instance v0, Lcom/personal/clock/ClockView$Hand;

    const-string v9, "MINUTE"

    const/4 v10, 0x1

    const-wide/16 v11, 0x44c

    const/high16 v13, 0x3f400000    # 0.75f

    const/high16 v14, 0x3f800000    # 1.0f

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/personal/clock/ClockView$Hand;-><init>(Ljava/lang/String;IJFF)V

    sput-object v0, Lcom/personal/clock/ClockView$Hand;->MINUTE:Lcom/personal/clock/ClockView$Hand;

    .line 45
    new-instance v0, Lcom/personal/clock/ClockView$Hand;

    const-string v2, "SECOND"

    const/4 v3, 0x2

    const-wide/16 v4, 0x258

    const v6, 0x3ee66666    # 0.45f

    const v7, 0x3f0ccccd    # 0.55f

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/personal/clock/ClockView$Hand;-><init>(Ljava/lang/String;IJFF)V

    sput-object v0, Lcom/personal/clock/ClockView$Hand;->SECOND:Lcom/personal/clock/ClockView$Hand;

    invoke-static {}, Lcom/personal/clock/ClockView$Hand;->$values()[Lcom/personal/clock/ClockView$Hand;

    move-result-object v0

    sput-object v0, Lcom/personal/clock/ClockView$Hand;->$VALUES:[Lcom/personal/clock/ClockView$Hand;

    sget-object v0, Lcom/personal/clock/ClockView$Hand;->$VALUES:[Lcom/personal/clock/ClockView$Hand;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/personal/clock/ClockView$Hand;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJFF)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "duration"    # J
    .param p5, "power"    # F
    .param p6, "widthFactor"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JFF)V"
        }
    .end annotation

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-wide p3, p0, Lcom/personal/clock/ClockView$Hand;->duration:J

    iput p5, p0, Lcom/personal/clock/ClockView$Hand;->power:F

    iput p6, p0, Lcom/personal/clock/ClockView$Hand;->widthFactor:F

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/personal/clock/ClockView$Hand;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/personal/clock/ClockView$Hand;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/personal/clock/ClockView$Hand;
    .locals 1

    const-class v0, Lcom/personal/clock/ClockView$Hand;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/personal/clock/ClockView$Hand;

    return-object v0
.end method

.method public static values()[Lcom/personal/clock/ClockView$Hand;
    .locals 1

    sget-object v0, Lcom/personal/clock/ClockView$Hand;->$VALUES:[Lcom/personal/clock/ClockView$Hand;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/personal/clock/ClockView$Hand;

    return-object v0
.end method


# virtual methods
.method public final getDuration()J
    .locals 2

    .line 42
    iget-wide v0, p0, Lcom/personal/clock/ClockView$Hand;->duration:J

    return-wide v0
.end method

.method public final getPower()F
    .locals 1

    .line 42
    iget v0, p0, Lcom/personal/clock/ClockView$Hand;->power:F

    return v0
.end method

.method public final getWidthFactor()F
    .locals 1

    .line 42
    iget v0, p0, Lcom/personal/clock/ClockView$Hand;->widthFactor:F

    return v0
.end method
