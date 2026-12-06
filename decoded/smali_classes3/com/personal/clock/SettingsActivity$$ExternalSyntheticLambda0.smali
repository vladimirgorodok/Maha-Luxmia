.class public final synthetic Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/DatePicker;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Lcom/personal/clock/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/DatePicker;Landroid/content/SharedPreferences;Lcom/personal/clock/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;->f$0:Landroid/widget/DatePicker;

    iput-object p2, p0, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;->f$2:Lcom/personal/clock/SettingsActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;->f$0:Landroid/widget/DatePicker;

    iget-object v1, p0, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/personal/clock/SettingsActivity$$ExternalSyntheticLambda0;->f$2:Lcom/personal/clock/SettingsActivity;

    invoke-static {v0, v1, v2, p1}, Lcom/personal/clock/SettingsActivity;->$r8$lambda$fZeS4R3GILHCo4NDwPNMLDzAQPY(Landroid/widget/DatePicker;Landroid/content/SharedPreferences;Lcom/personal/clock/SettingsActivity;Landroid/view/View;)V

    return-void
.end method
