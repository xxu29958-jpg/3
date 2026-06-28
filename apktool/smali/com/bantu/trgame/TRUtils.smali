.class public Lcom/bantu/trgame/TRUtils;
.super Ljava/lang/Object;
.source "TRUtils.java"


# static fields
.field private static TAG:Ljava/lang/String; = "TRUtils"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 5
    sget-object v0, Lcom/bantu/trgame/TRUtils;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static trPlatformCall(Ljava/lang/String;)V
    .locals 3

    .line 8
    sget-object v0, Lcom/bantu/trgame/TRUtils;->TAG:Ljava/lang/String;

    const-string v1, "trPlatformCall %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    if-nez v0, :cond_0

    return-void

    .line 14
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 21
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    new-instance v1, Lcom/bantu/trgame/TRUtils$1;

    invoke-direct {v1, v0}, Lcom/bantu/trgame/TRUtils$1;-><init>(Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lcom/bantu/trgame/TRGame;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p0

    .line 16
    sget-object v0, Lcom/bantu/trgame/TRUtils;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
