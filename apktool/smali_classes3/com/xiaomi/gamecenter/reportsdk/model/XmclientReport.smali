.class public Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;
.super Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;


# instance fields
.field public adsCv:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "cv"
    .end annotation
.end field

.field public adsId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "adId"
    .end annotation
.end field

.field public adsType:Ljava/lang/String;

.field public cid:Ljava/lang/String;

.field public curPage:Ljava/lang/String;

.field public curPageId:Ljava/lang/String;

.field public from:Ljava/lang/String;

.field public fromId:Ljava/lang/String;

.field public fromLabel:Ljava/lang/String;

.field public moduleId:Ljava/lang/String;

.field public origin:Ljava/lang/String;

.field public position:Ljava/lang/String;

.field public pp1:Ljava/lang/String;

.field public pp2:Ljava/lang/String;

.field public tm:Ljava/lang/String;

.field public tt:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;-><init>(Landroid/content/Context;)V

    const-string p1, "game_center"

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->setAc(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object p1

    iget-object p1, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->uid:Ljava/lang/String;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->curPageId:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->getType()Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportUtils;->getSecurityParameters(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->setPp1(Ljava/lang/String;)V

    const/4 v0, 0x1

    aget-object p1, p1, v0

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->setPp2(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->setTm(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getAdsCv()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->adsCv:Ljava/lang/String;

    return-object v0
.end method

.method public getAdsId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->adsId:Ljava/lang/String;

    return-object v0
.end method

.method public getAdsType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->adsType:Ljava/lang/String;

    return-object v0
.end method

.method public getCid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->cid:Ljava/lang/String;

    return-object v0
.end method

.method public getCurPage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->curPage:Ljava/lang/String;

    return-object v0
.end method

.method public getCurPageId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->curPageId:Ljava/lang/String;

    return-object v0
.end method

.method public getFrom()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->from:Ljava/lang/String;

    return-object v0
.end method

.method public getFromId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->fromId:Ljava/lang/String;

    return-object v0
.end method

.method public getFromLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->fromLabel:Ljava/lang/String;

    return-object v0
.end method

.method public getModuleId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->moduleId:Ljava/lang/String;

    return-object v0
.end method

.method public getOrigin()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->origin:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->position:Ljava/lang/String;

    return-object v0
.end method

.method public getPp1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->pp1:Ljava/lang/String;

    return-object v0
.end method

.method public getPp2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->pp2:Ljava/lang/String;

    return-object v0
.end method

.method public getTm()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->tm:Ljava/lang/String;

    return-object v0
.end method

.method public getTt()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->tt:Ljava/lang/String;

    return-object v0
.end method

.method public setAdsCv(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->adsCv:Ljava/lang/String;

    return-void
.end method

.method public setAdsId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->adsId:Ljava/lang/String;

    return-void
.end method

.method public setAdsType(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->adsType:Ljava/lang/String;

    return-void
.end method

.method public setCid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->cid:Ljava/lang/String;

    return-void
.end method

.method public setCurPage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->curPage:Ljava/lang/String;

    return-void
.end method

.method public setCurPageId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->curPageId:Ljava/lang/String;

    return-void
.end method

.method public setFrom(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->from:Ljava/lang/String;

    return-void
.end method

.method public setFromId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->fromId:Ljava/lang/String;

    return-void
.end method

.method public setFromLabel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->fromLabel:Ljava/lang/String;

    return-void
.end method

.method public setModuleId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->moduleId:Ljava/lang/String;

    return-void
.end method

.method public setOrigin(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->origin:Ljava/lang/String;

    return-void
.end method

.method public setPosition(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->position:Ljava/lang/String;

    return-void
.end method

.method public setPp1(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->pp1:Ljava/lang/String;

    return-void
.end method

.method public setPp2(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->pp2:Ljava/lang/String;

    return-void
.end method

.method public setTm(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->tm:Ljava/lang/String;

    return-void
.end method

.method public setTt(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/XmclientReport;->tt:Ljava/lang/String;

    return-void
.end method
