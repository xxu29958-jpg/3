.class public Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/xiaomi/gamecenter/sdk/log/MonitorData;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/xiaomi/gamecenter/sdk/log/MonitorData;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;",
            ">;",
            "Lcom/xiaomi/gamecenter/sdk/log/MonitorData;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->a:Ljava/util/List;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->b:Lcom/xiaomi/gamecenter/sdk/log/MonitorData;

    return-void
.end method


# virtual methods
.method public a()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->a:Ljava/util/List;

    return-object v0
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/log/MonitorData;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->b:Lcom/xiaomi/gamecenter/sdk/log/MonitorData;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->a:Ljava/util/List;

    return-void
.end method

.method public b()Lcom/xiaomi/gamecenter/sdk/log/MonitorData;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->b:Lcom/xiaomi/gamecenter/sdk/log/MonitorData;

    return-object v0
.end method

.method public c()Lorg/json/JSONObject;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lorg/json/JSONObject;

    const/4 v4, 0x0

    const/16 v5, 0x3bc

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    return-object v0

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :try_start_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->a:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;->a()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    const-string v3, "logList"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->b:Lcom/xiaomi/gamecenter/sdk/log/MonitorData;

    if-eqz v0, :cond_2

    const-string v3, "monitorInfo"

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/log/MonitorData;->d()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object v1

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "UploadJsonPayMonitorEntity_toJson_ex:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V

    return-object v1
.end method
