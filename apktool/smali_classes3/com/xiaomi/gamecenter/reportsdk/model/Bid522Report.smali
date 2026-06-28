.class public Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;
.super Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;


# instance fields
.field public appid:Ljava/lang/String;

.field public bidImei:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "imei"
    .end annotation
.end field

.field public channelId:Ljava/lang/String;

.field public cpChannel:Ljava/lang/String;

.field public md5imei:Ljava/lang/String;

.field public mid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;-><init>(Landroid/content/Context;)V

    const-string v0, "bid522"

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->setAc(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->imei:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->bidImei:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->imei:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->index:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->setType(Lcom/xiaomi/gamecenter/reportsdk/ReportType;)V

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ext:Lcom/xiaomi/gamecenter/reportsdk/model/EXT;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ext:Lcom/xiaomi/gamecenter/reportsdk/model/EXT;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->packageName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAppid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->appid:Ljava/lang/String;

    return-object v0
.end method

.method public getBidImei()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->bidImei:Ljava/lang/String;

    return-object v0
.end method

.method public getChannelId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->channelId:Ljava/lang/String;

    return-object v0
.end method

.method public getCpChannel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->cpChannel:Ljava/lang/String;

    return-object v0
.end method

.method public getMd5imei()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->md5imei:Ljava/lang/String;

    return-object v0
.end method

.method public getMid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->mid:Ljava/lang/String;

    return-object v0
.end method

.method public setAppid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->appid:Ljava/lang/String;

    return-void
.end method

.method public setBidImei(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->bidImei:Ljava/lang/String;

    return-void
.end method

.method public setChannelId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->channelId:Ljava/lang/String;

    return-void
.end method

.method public setCpChannel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->cpChannel:Ljava/lang/String;

    return-void
.end method

.method public setMd5imei(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->md5imei:Ljava/lang/String;

    return-void
.end method

.method public setMid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;->mid:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    const-string v0, ""

    const-string v1, "ext"

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toJson()Ljava/lang/String;

    move-result-object v2

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    goto :goto_1

    :catchall_1
    move-exception v3

    move-object v4, v3

    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_1

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    new-instance v3, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report$1;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report$1;-><init>(Lcom/xiaomi/gamecenter/reportsdk/model/Bid522Report;)V

    invoke-virtual {v3}, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_3

    const-string v4, "&"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_2
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3

    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
