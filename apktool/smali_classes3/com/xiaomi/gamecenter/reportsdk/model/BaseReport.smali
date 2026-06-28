.class public Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;
.super Ljava/lang/Object;


# instance fields
.field public ac:Ljava/lang/String;

.field public carrier:Ljava/lang/String;

.field public client:Ljava/lang/String;

.field public ext:Lcom/xiaomi/gamecenter/reportsdk/model/EXT;

.field public gmac:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "3gmac"
    .end annotation
.end field

.field public imei:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "IMEI"
    .end annotation
.end field

.field public index:Ljava/lang/String;

.field public jarver:Ljava/lang/String;

.field public noaid:Ljava/lang/String;

.field public type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public ua:Ljava/lang/String;

.field public udid:Ljava/lang/String;

.field public uuid:Ljava/lang/String;

.field public ver:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STATISTICS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getDeviceInfoProvider()Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "ver"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;->getDeviceInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ver:Ljava/lang/String;

    const-string v0, "imei"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;->getDeviceInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->imei:Ljava/lang/String;

    const-string v0, "carrier"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;->getDeviceInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->carrier:Ljava/lang/String;

    const-string v0, "gmac"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;->getDeviceInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->gmac:Ljava/lang/String;

    const-string v0, "ua"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;->getDeviceInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ua:Ljava/lang/String;

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/utils/TelUtils;->getRandomIndex()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->index:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget v0, Lcom/xiaomi/gamecenter/reportsdk/utils/TelUtils;->versionCode:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->jarver:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAc()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ac:Ljava/lang/String;

    return-object v0
.end method

.method public getClient()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->client:Ljava/lang/String;

    return-object v0
.end method

.method public getExt()Lcom/xiaomi/gamecenter/reportsdk/model/EXT;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ext:Lcom/xiaomi/gamecenter/reportsdk/model/EXT;

    return-object v0
.end method

.method public getOaid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->noaid:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lcom/xiaomi/gamecenter/reportsdk/ReportType;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    return-object v0
.end method

.method public getUdid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->udid:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public send()V
    .locals 1

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->sendReport(Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;)V

    return-void
.end method

.method public setAc(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ac:Ljava/lang/String;

    return-void
.end method

.method public setClient(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->client:Ljava/lang/String;

    return-void
.end method

.method public setExt(Lcom/xiaomi/gamecenter/reportsdk/model/EXT;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->ext:Lcom/xiaomi/gamecenter/reportsdk/model/EXT;

    return-void
.end method

.method public setOaid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->noaid:Ljava/lang/String;

    return-void
.end method

.method public setType(Lcom/xiaomi/gamecenter/reportsdk/ReportType;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    return-void
.end method

.method public setUdid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->udid:Ljava/lang/String;

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->uuid:Ljava/lang/String;

    return-void
.end method

.method public toJson()Ljava/lang/String;
    .locals 1

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toJson()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    new-instance v2, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport$1;

    invoke-direct {v2, p0}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport$1;-><init>(Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;)V

    invoke-virtual {v2}, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "&"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
