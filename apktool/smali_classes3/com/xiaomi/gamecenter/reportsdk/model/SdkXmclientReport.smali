.class public Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;
.super Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;


# instance fields
.field public CID:Ljava/lang/String;

.field public appid:Ljava/lang/String;

.field public cpChannel:Ljava/lang/String;

.field public cuipage:Ljava/lang/String;

.field public cuipageid:Ljava/lang/String;

.field public from:Ljava/lang/String;

.field public position:Ljava/lang/String;

.field public uid:Ljava/lang/String;

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;-><init>(Landroid/content/Context;)V

    const-string p1, "xm_client"

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->setAc(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getAppid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->appid:Ljava/lang/String;

    return-object v0
.end method

.method public getCID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->CID:Ljava/lang/String;

    return-object v0
.end method

.method public getCpChannel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->cpChannel:Ljava/lang/String;

    return-object v0
.end method

.method public getCuipage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->cuipage:Ljava/lang/String;

    return-object v0
.end method

.method public getCuipageid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->cuipageid:Ljava/lang/String;

    return-object v0
.end method

.method public getFrom()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->from:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->position:Ljava/lang/String;

    return-object v0
.end method

.method public getUid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->uid:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->version:Ljava/lang/String;

    return-object v0
.end method

.method public setAppid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->appid:Ljava/lang/String;

    return-void
.end method

.method public setCID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->CID:Ljava/lang/String;

    return-void
.end method

.method public setCpChannel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->cpChannel:Ljava/lang/String;

    return-void
.end method

.method public setCuipage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->cuipage:Ljava/lang/String;

    return-void
.end method

.method public setCuipageid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->cuipageid:Ljava/lang/String;

    return-void
.end method

.method public setFrom(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->from:Ljava/lang/String;

    return-void
.end method

.method public setPosition(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->position:Ljava/lang/String;

    return-void
.end method

.method public setUid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->uid:Ljava/lang/String;

    return-void
.end method

.method public setVersion(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/SdkXmclientReport;->version:Ljava/lang/String;

    return-void
.end method
