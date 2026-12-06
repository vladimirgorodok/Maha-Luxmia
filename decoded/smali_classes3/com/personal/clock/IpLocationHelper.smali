.class public final Lcom/personal/clock/IpLocationHelper;
.super Ljava/lang/Object;
.source "IpLocationHelper.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIpLocationHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IpLocationHelper.kt\ncom/personal/clock/IpLocationHelper\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,53:1\n1#2:54\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\'\u0012 \u0010\u0002\u001a\u001c\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0012\u0004\u0012\u00020\u00060\u0003\u00a2\u0006\u0002\u0010\u0007J\u0006\u0010\u000c\u001a\u00020\u0006J\u0006\u0010\r\u001a\u00020\u0006R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010\u0002\u001a\u001c\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0012\u0004\u0012\u00020\u00060\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/personal/clock/IpLocationHelper;",
        "",
        "onResult",
        "Lkotlin/Function3;",
        "",
        "",
        "",
        "(Lkotlin/jvm/functions/Function3;)V",
        "executor",
        "Ljava/util/concurrent/ExecutorService;",
        "mainHandler",
        "Landroid/os/Handler;",
        "fetch",
        "shutdown",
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
.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private final mainHandler:Landroid/os/Handler;

.field private final onResult:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$STr7LILADhnN4tPtk9iXz3accoQ(Lcom/personal/clock/IpLocationHelper;Ljava/lang/Double;Ljava/lang/Double;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/personal/clock/IpLocationHelper;->fetch$lambda$3$lambda$2(Lcom/personal/clock/IpLocationHelper;Ljava/lang/Double;Ljava/lang/Double;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VmDtlsR4_Ht3zR9iD9vc688ZGCE(Lcom/personal/clock/IpLocationHelper;)V
    .locals 0

    invoke-static {p0}, Lcom/personal/clock/IpLocationHelper;->fetch$lambda$3(Lcom/personal/clock/IpLocationHelper;)V

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function3;)V
    .locals 2
    .param p1, "onResult"    # Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Ljava/lang/Double;",
            "-",
            "Ljava/lang/Double;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "onResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/personal/clock/IpLocationHelper;->onResult:Lkotlin/jvm/functions/Function3;

    .line 18
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    const-string v1, "newSingleThreadExecutor(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/personal/clock/IpLocationHelper;->executor:Ljava/util/concurrent/ExecutorService;

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/personal/clock/IpLocationHelper;->mainHandler:Landroid/os/Handler;

    .line 15
    return-void
.end method

.method private static final fetch$lambda$3(Lcom/personal/clock/IpLocationHelper;)V
    .locals 11
    .param p0, "this$0"    # Lcom/personal/clock/IpLocationHelper;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    const/4 v0, 0x0

    .line 24
    .local v0, "latitude":Ljava/lang/Double;
    const/4 v1, 0x0

    .line 25
    .local v1, "longitude":Ljava/lang/Double;
    new-instance v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 26
    .local v2, "city":Lkotlin/jvm/internal/Ref$ObjectRef;
    nop

    .line 27
    :try_start_0
    new-instance v3, Ljava/net/URL;

    const-string v4, "https://ipwho.is/"

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 28
    .local v3, "connection":Ljava/net/HttpURLConnection;
    const/16 v4, 0x1770

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 29
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 30
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const-string v5, "getInputStream(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v4, v6, Ljava/io/BufferedReader;

    if-eqz v4, :cond_0

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/io/BufferedReader;

    const/16 v5, 0x2000

    invoke-direct {v4, v6, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v4

    :goto_0
    check-cast v6, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v4, v6

    check-cast v4, Ljava/io/BufferedReader;

    .line 54
    .local v4, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 30
    .local v5, "$i$a$-use-IpLocationHelper$fetch$1$body$1":I
    move-object v7, v4

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-IpLocationHelper$fetch$1$body$1":I
    const/4 v4, 0x0

    :try_start_2
    invoke-static {v6, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v5, v7

    .line 31
    .local v5, "body":Ljava/lang/String;
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 32
    .local v6, "json":Lorg/json/JSONObject;
    const-string v7, "success"

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 33
    const-string v7, "latitude"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    move-object v0, v7

    .line 34
    const-string v7, "longitude"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    move-object v1, v7

    .line 35
    const-string v7, "city"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 54
    move-object v8, v7

    .local v8, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 35
    .local v9, "$i$a$-takeIf-IpLocationHelper$fetch$1$1":I
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    xor-int/lit8 v10, v10, 0x1

    .end local v8    # "it":Ljava/lang/String;
    .end local v9    # "$i$a$-takeIf-IpLocationHelper$fetch$1$1":I
    if-eqz v10, :cond_1

    move-object v4, v7

    :cond_1
    iput-object v4, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local v5    # "body":Ljava/lang/String;
    .end local v6    # "json":Lorg/json/JSONObject;
    goto :goto_1

    .line 30
    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    :catchall_0
    move-exception v4

    .end local v0    # "latitude":Ljava/lang/Double;
    .end local v1    # "longitude":Ljava/lang/Double;
    .end local v2    # "city":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local p0    # "this$0":Lcom/personal/clock/IpLocationHelper;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "latitude":Ljava/lang/Double;
    .restart local v1    # "longitude":Ljava/lang/Double;
    .restart local v2    # "city":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "this$0":Lcom/personal/clock/IpLocationHelper;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v6, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "latitude":Ljava/lang/Double;
    .end local v1    # "longitude":Ljava/lang/Double;
    .end local v2    # "city":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local p0    # "this$0":Lcom/personal/clock/IpLocationHelper;
    throw v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 37
    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local v0    # "latitude":Ljava/lang/Double;
    .restart local v1    # "longitude":Ljava/lang/Double;
    .restart local v2    # "city":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local p0    # "this$0":Lcom/personal/clock/IpLocationHelper;
    :catch_0
    move-exception v3

    .line 40
    :cond_2
    :goto_1
    move-object v3, v0

    .line 41
    .local v3, "lat":Ljava/lang/Double;
    move-object v4, v1

    .line 42
    .local v4, "lon":Ljava/lang/Double;
    if-eqz v3, :cond_3

    if-eqz v4, :cond_3

    .line 43
    iget-object v5, p0, Lcom/personal/clock/IpLocationHelper;->mainHandler:Landroid/os/Handler;

    new-instance v6, Lcom/personal/clock/IpLocationHelper$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v3, v4, v2}, Lcom/personal/clock/IpLocationHelper$$ExternalSyntheticLambda0;-><init>(Lcom/personal/clock/IpLocationHelper;Ljava/lang/Double;Ljava/lang/Double;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 45
    :cond_3
    return-void
.end method

.method private static final fetch$lambda$3$lambda$2(Lcom/personal/clock/IpLocationHelper;Ljava/lang/Double;Ljava/lang/Double;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 2
    .param p0, "this$0"    # Lcom/personal/clock/IpLocationHelper;
    .param p1, "$lat"    # Ljava/lang/Double;
    .param p2, "$lon"    # Ljava/lang/Double;
    .param p3, "$city"    # Lkotlin/jvm/internal/Ref$ObjectRef;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$city"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    iget-object v0, p0, Lcom/personal/clock/IpLocationHelper;->onResult:Lkotlin/jvm/functions/Function3;

    iget-object v1, p3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-interface {v0, p1, p2, v1}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final fetch()V
    .locals 2

    .line 22
    iget-object v0, p0, Lcom/personal/clock/IpLocationHelper;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/personal/clock/IpLocationHelper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/personal/clock/IpLocationHelper$$ExternalSyntheticLambda1;-><init>(Lcom/personal/clock/IpLocationHelper;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 46
    return-void
.end method

.method public final shutdown()V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/personal/clock/IpLocationHelper;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 50
    iget-object v0, p0, Lcom/personal/clock/IpLocationHelper;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 51
    return-void
.end method
