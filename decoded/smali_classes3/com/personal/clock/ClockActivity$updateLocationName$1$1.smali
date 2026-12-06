.class public final Lcom/personal/clock/ClockActivity$updateLocationName$1$1;
.super Ljava/lang/Object;
.source "ClockActivity.kt"

# interfaces
.implements Landroid/location/Geocoder$GeocodeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/personal/clock/ClockActivity;->updateLocationName(DD)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0016\u0010\u0006\u001a\u00020\u00032\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0016\u00a8\u0006\n"
    }
    d2 = {
        "com/personal/clock/ClockActivity$updateLocationName$1$1",
        "Landroid/location/Geocoder$GeocodeListener;",
        "onError",
        "",
        "errorMessage",
        "",
        "onGeocode",
        "addresses",
        "",
        "Landroid/location/Address;",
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
.field final synthetic $latitude:D

.field final synthetic $longitude:D

.field final synthetic this$0:Lcom/personal/clock/ClockActivity;


# direct methods
.method public static synthetic $r8$lambda$qeKCiwecTETsvkSpXG1eB28ZLnY(Lcom/personal/clock/ClockActivity;DDLjava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->onGeocode$lambda$1(Lcom/personal/clock/ClockActivity;DDLjava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/personal/clock/ClockActivity;DD)V
    .locals 0
    .param p1, "$receiver"    # Lcom/personal/clock/ClockActivity;
    .param p2, "$latitude"    # D
    .param p4, "$longitude"    # D

    iput-object p1, p0, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->this$0:Lcom/personal/clock/ClockActivity;

    iput-wide p2, p0, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->$latitude:D

    iput-wide p4, p0, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->$longitude:D

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onGeocode$lambda$1(Lcom/personal/clock/ClockActivity;DDLjava/lang/String;)V
    .locals 7
    .param p0, "this$0"    # Lcom/personal/clock/ClockActivity;
    .param p1, "$latitude"    # D
    .param p3, "$longitude"    # D
    .param p5, "$name"    # Ljava/lang/String;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    invoke-static {p0}, Lcom/personal/clock/ClockActivity;->access$getClockView$p(Lcom/personal/clock/ClockActivity;)Lcom/personal/clock/ClockView;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "clockView"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    move-object v1, v0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/personal/clock/ClockView;->setLocation(DDLjava/lang/String;)V

    .line 217
    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 223
    return-void
.end method

.method public onGeocode(Ljava/util/List;)V
    .locals 10
    .param p1, "addresses"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/location/Address;",
            ">;)V"
        }
    .end annotation

    const-string v0, "addresses"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Address;

    if-eqz v0, :cond_1

    .local v0, "it":Landroid/location/Address;
    const/4 v1, 0x0

    .line 212
    .local v1, "$i$a$-let-ClockActivity$updateLocationName$1$1$onGeocode$name$1":I
    invoke-virtual {v0}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Landroid/location/Address;->getSubAdminArea()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Landroid/location/Address;->getAdminArea()Ljava/lang/String;

    move-result-object v2

    .line 211
    .end local v0    # "it":Landroid/location/Address;
    .end local v1    # "$i$a$-let-ClockActivity$updateLocationName$1$1$onGeocode$name$1":I
    :cond_0
    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    move-object v0, v2

    .line 214
    .local v0, "name":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_3

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v1, 0x1

    :goto_2
    if-nez v1, :cond_4

    .line 215
    iget-object v1, p0, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->this$0:Lcom/personal/clock/ClockActivity;

    invoke-static {v1}, Lcom/personal/clock/ClockActivity;->access$getMainHandler$p(Lcom/personal/clock/ClockActivity;)Landroid/os/Handler;

    move-result-object v1

    iget-object v4, p0, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->this$0:Lcom/personal/clock/ClockActivity;

    iget-wide v5, p0, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->$latitude:D

    iget-wide v7, p0, Lcom/personal/clock/ClockActivity$updateLocationName$1$1;->$longitude:D

    new-instance v2, Lcom/personal/clock/ClockActivity$updateLocationName$1$1$$ExternalSyntheticLambda0;

    move-object v3, v2

    move-object v9, v0

    invoke-direct/range {v3 .. v9}, Lcom/personal/clock/ClockActivity$updateLocationName$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/personal/clock/ClockActivity;DDLjava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 219
    :cond_4
    return-void
.end method
