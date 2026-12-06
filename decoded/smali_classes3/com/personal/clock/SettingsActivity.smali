.class public final Lcom/personal/clock/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/personal/clock/SettingsActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSettingsActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingsActivity.kt\ncom/personal/clock/SettingsActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,98:1\n1#2:99\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/personal/clock/SettingsActivity;",
        "Landroid/app/Activity;",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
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
.field private static final BACKGROUND_COLOR:I = -0xf4ede0

.field public static final Companion:Lcom/personal/clock/SettingsActivity$Companion;

.field private static final DEFAULT_BIRTH_DATE:Ljava/time/LocalDate;

.field private static final HINT_COLOR:I = -0x81735a

.field public static final KEY_BIRTH_DATE:Ljava/lang/String; = "birth_date"

.field private static final LABEL_COLOR:I = -0x463923

.field public static final PREFS_NAME:Ljava/lang/String; = "clock_prefs"

.field private static final TITLE_COLOR:I = -0x150e01


# direct methods
.method public static synthetic $r8$lambda$fZeS4R3GILHCo4NDwPNMLDzAQPY(Landroid/widget/DatePicker;Landroid/content/SharedPreferences;Lcom/personal/clock/SettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/personal/clock/SettingsActivity;->onCreate$lambda$8$lambda$7(Landroid/widget/DatePicker;Landroid/content/SharedPreferences;Lcom/personal/clock/SettingsActivity;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/personal/clock/SettingsActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/personal/clock/SettingsActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/personal/clock/SettingsActivity;->Companion:Lcom/personal/clock/SettingsActivity$Companion;

    .line 91
    const/16 v0, 0x7c6

    const/4 v1, 0x1

    invoke-static {v0, v1, v1}, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;

    move-result-object v0

    const-string v1, "of(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/personal/clock/SettingsActivity;->DEFAULT_BIRTH_DATE:Ljava/time/LocalDate;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private static final onCreate$dp(FI)I
    .locals 1
    .param p0, "density"    # F
    .param p1, "value"    # I

    .line 29
    int-to-float v0, p1

    mul-float/2addr v0, p0

    float-to-int v0, v0

    return v0
.end method

.method private static final onCreate$lambda$8$lambda$7(Landroid/widget/DatePicker;Landroid/content/SharedPreferences;Lcom/personal/clock/SettingsActivity;Landroid/view/View;)V
    .locals 4
    .param p0, "$picker"    # Landroid/widget/DatePicker;
    .param p1, "$prefs"    # Landroid/content/SharedPreferences;
    .param p2, "this$0"    # Lcom/personal/clock/SettingsActivity;
    .param p3, "it"    # Landroid/view/View;

    const-string v0, "$picker"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Landroid/widget/DatePicker;->getYear()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/DatePicker;->getMonth()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Landroid/widget/DatePicker;->getDayOfMonth()I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;

    move-result-object v0

    .line 75
    .local v0, "date":Ljava/time/LocalDate;
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "birth_date"

    invoke-virtual {v0}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    const/4 v1, -0x1

    invoke-virtual {p2, v1}, Lcom/personal/clock/SettingsActivity;->setResult(I)V

    .line 77
    invoke-virtual {p2}, Lcom/personal/clock/SettingsActivity;->finish()V

    .line 78
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 14
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    const-string v0, "clock_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/personal/clock/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 23
    .local v0, "prefs":Landroid/content/SharedPreferences;
    const-string v2, "birth_date"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 24
    .local v2, "storedBirthDate":Ljava/lang/String;
    nop

    .line 25
    if-eqz v2, :cond_1

    .line 24
    nop

    .line 25
    move-object v4, v2

    .line 99
    .local v4, "it":Ljava/lang/String;
    const/4 v5, 0x0

    .line 25
    .local v5, "$i$a$-let-SettingsActivity$onCreate$initialDate$1":I
    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, p0

    check-cast v6, Lcom/personal/clock/SettingsActivity;

    .line 99
    .local v6, "$this$onCreate_u24lambda_u241_u24lambda_u240":Lcom/personal/clock/SettingsActivity;
    const/4 v7, 0x0

    .line 25
    .local v7, "$i$a$-runCatching-SettingsActivity$onCreate$initialDate$1$1":I
    move-object v8, v4

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    move-result-object v8

    .end local v6    # "$this$onCreate_u24lambda_u241_u24lambda_u240":Lcom/personal/clock/SettingsActivity;
    .end local v7    # "$i$a$-runCatching-SettingsActivity$onCreate$initialDate$1$1":I
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v6

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v6}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    :goto_0
    invoke-static {v6}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_1

    :cond_0
    move-object v3, v6

    :goto_1
    check-cast v3, Ljava/time/LocalDate;

    .line 24
    .end local v4    # "it":Ljava/lang/String;
    .end local v5    # "$i$a$-let-SettingsActivity$onCreate$initialDate$1":I
    if-eqz v3, :cond_1

    goto :goto_2

    .line 26
    :cond_1
    sget-object v3, Lcom/personal/clock/SettingsActivity;->DEFAULT_BIRTH_DATE:Ljava/time/LocalDate;

    .line 24
    :goto_2
    nop

    .line 28
    .local v3, "initialDate":Ljava/time/LocalDate;
    invoke-virtual {p0}, Lcom/personal/clock/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    .line 31
    .local v4, "density":F
    new-instance v5, Landroid/widget/LinearLayout;

    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v6, v5

    .local v6, "$this$onCreate_u24lambda_u242":Landroid/widget/LinearLayout;
    const/4 v7, 0x0

    .line 32
    .local v7, "$i$a$-apply-SettingsActivity$onCreate$layout$1":I
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 33
    const/16 v9, 0x18

    invoke-static {v4, v9}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v10

    const/16 v11, 0x20

    invoke-static {v4, v11}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v11

    invoke-static {v4, v9}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v12

    invoke-static {v4, v9}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v13

    invoke-virtual {v6, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 34
    const v10, -0xf4ede0

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 35
    nop

    .line 31
    .end local v6    # "$this$onCreate_u24lambda_u242":Landroid/widget/LinearLayout;
    .end local v7    # "$i$a$-apply-SettingsActivity$onCreate$layout$1":I
    nop

    .line 37
    .local v5, "layout":Landroid/widget/LinearLayout;
    new-instance v6, Landroid/widget/TextView;

    move-object v7, p0

    check-cast v7, Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v7, v6

    .local v7, "$this$onCreate_u24lambda_u243":Landroid/widget/TextView;
    const/4 v10, 0x0

    .line 38
    .local v10, "$i$a$-apply-SettingsActivity$onCreate$1":I
    const-string v11, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    const/high16 v11, 0x41b00000    # 22.0f

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 40
    const v11, -0x150e01

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    nop

    .line 37
    .end local v7    # "$this$onCreate_u24lambda_u243":Landroid/widget/TextView;
    .end local v10    # "$i$a$-apply-SettingsActivity$onCreate$1":I
    check-cast v6, Landroid/view/View;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    new-instance v6, Landroid/widget/TextView;

    move-object v7, p0

    check-cast v7, Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v7, v6

    .local v7, "$this$onCreate_u24lambda_u244":Landroid/widget/TextView;
    const/4 v10, 0x0

    .line 44
    .local v10, "$i$a$-apply-SettingsActivity$onCreate$2":I
    const-string v11, "\u0414\u0430\u0442\u0430 \u0440\u043e\u0436\u0434\u0435\u043d\u0438\u044f"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 46
    const v11, -0x463923

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    const/16 v11, 0x1c

    invoke-static {v4, v11}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v11

    const/16 v12, 0xa

    invoke-static {v4, v12}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v12

    invoke-virtual {v7, v1, v11, v1, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 48
    nop

    .line 43
    .end local v7    # "$this$onCreate_u24lambda_u244":Landroid/widget/TextView;
    .end local v10    # "$i$a$-apply-SettingsActivity$onCreate$2":I
    check-cast v6, Landroid/view/View;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 50
    new-instance v6, Landroid/widget/DatePicker;

    move-object v7, p0

    check-cast v7, Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/DatePicker;-><init>(Landroid/content/Context;)V

    move-object v7, v6

    .local v7, "$this$onCreate_u24lambda_u245":Landroid/widget/DatePicker;
    const/4 v10, 0x0

    .line 51
    .local v10, "$i$a$-apply-SettingsActivity$onCreate$picker$1":I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Landroid/widget/DatePicker;->setMaxDate(J)V

    .line 52
    invoke-virtual {v3}, Ljava/time/LocalDate;->getYear()I

    move-result v11

    invoke-virtual {v3}, Ljava/time/LocalDate;->getMonthValue()I

    move-result v12

    sub-int/2addr v12, v8

    invoke-virtual {v3}, Ljava/time/LocalDate;->getDayOfMonth()I

    move-result v8

    invoke-virtual {v7, v11, v12, v8}, Landroid/widget/DatePicker;->updateDate(III)V

    .line 53
    nop

    .line 50
    .end local v7    # "$this$onCreate_u24lambda_u245":Landroid/widget/DatePicker;
    .end local v10    # "$i$a$-apply-SettingsActivity$onCreate$picker$1":I
    nop

    .line 54
    .local v6, "picker":Landroid/widget/DatePicker;
    nop

    .line 55
    move-object v7, v6

    check-cast v7, Landroid/view/View;

    .line 56
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 57
    nop

    .line 58
    nop

    .line 56
    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    .line 54
    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v7, Landroid/widget/TextView;

    move-object v8, p0

    check-cast v8, Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v8, v7

    .local v8, "$this$onCreate_u24lambda_u246":Landroid/widget/TextView;
    const/4 v12, 0x0

    .line 63
    .local v12, "$i$a$-apply-SettingsActivity$onCreate$3":I
    const-string v13, "\u041a\u043e\u0434 \u0434\u043d\u044f = \u0446\u0438\u0444\u0440\u0430 \u0441\u0435\u0433\u043e\u0434\u043d\u044f\u0448\u043d\u0435\u0439 \u0434\u0430\u0442\u044b (\u043f\u043e \u041c\u043e\u0441\u043a\u0432\u0435) + \u0446\u0438\u0444\u0440\u0430 \u0434\u0430\u0442\u044b \u0440\u043e\u0436\u0434\u0435\u043d\u0438\u044f, \u0441\u0432\u0435\u0434\u0451\u043d\u043d\u0430\u044f \u043a \u043e\u0434\u043d\u043e\u0439 \u0446\u0438\u0444\u0440\u0435. \u041e\u043d \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u043a\u0440\u0443\u043f\u043d\u043e \u043d\u0430 \u0446\u0438\u0444\u0435\u0440\u0431\u043b\u0430\u0442\u0435 \u0438 \u0432\u0441\u043f\u044b\u0445\u0438\u0432\u0430\u0435\u0442, \u043a\u043e\u0433\u0434\u0430 \u0441\u0442\u0440\u0435\u043b\u043a\u0430 \u043f\u0440\u043e\u0445\u043e\u0434\u0438\u0442 \u044d\u0442\u0443 \u0446\u0438\u0444\u0440\u0443."

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 67
    const v13, -0x81735a

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 68
    const/16 v13, 0x10

    invoke-static {v4, v13}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v13

    invoke-virtual {v8, v1, v13, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 69
    nop

    .line 62
    .end local v8    # "$this$onCreate_u24lambda_u246":Landroid/widget/TextView;
    .end local v12    # "$i$a$-apply-SettingsActivity$onCreate$3":I
    check-cast v7, Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    new-instance v1, Landroid/widget/Button;

    move-object v7, p0

    check-cast v7, Landroid/content/Context;

    invoke-direct {v1, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v7, v1

    .local v7, "$this$onCreate_u24lambda_u248":Landroid/widget/Button;
    const/4 v8, 0x0

    .line 72
    .local v8, "$i$a$-apply-SettingsActivity$onCreate$4":I
    const-string v12, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v7, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 73
    new-instance v12, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v12, v6, v0, p0}, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;-><init>(Landroid/widget/DatePicker;Landroid/content/SharedPreferences;Lcom/personal/clock/SettingsActivity;)V

    invoke-virtual {v7, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    nop

    .line 71
    .end local v7    # "$this$onCreate_u24lambda_u248":Landroid/widget/Button;
    .end local v8    # "$i$a$-apply-SettingsActivity$onCreate$4":I
    check-cast v1, Landroid/view/View;

    .line 79
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 80
    nop

    .line 81
    nop

    .line 79
    invoke-direct {v7, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 82
    nop

    .line 99
    move-object v8, v7

    .local v8, "$this$onCreate_u24lambda_u249":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, 0x0

    .line 82
    .local v10, "$i$a$-apply-SettingsActivity$onCreate$5":I
    invoke-static {v4, v9}, Lcom/personal/clock/SettingsActivity;->onCreate$dp(FI)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .end local v8    # "$this$onCreate_u24lambda_u249":Landroid/widget/LinearLayout$LayoutParams;
    .end local v10    # "$i$a$-apply-SettingsActivity$onCreate$5":I
    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v7, Landroid/view/ViewGroup$LayoutParams;

    .line 71
    invoke-virtual {v5, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    move-object v1, v5

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/personal/clock/SettingsActivity;->setContentView(Landroid/view/View;)V

    .line 85
    return-void
.end method
