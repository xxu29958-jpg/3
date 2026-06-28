.class public Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/reportsdk/Report;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field public P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    return-void
.end method


# virtual methods
.method public create()Lcom/xiaomi/gamecenter/reportsdk/Report;
    .locals 2

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/Report;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/reportsdk/Report;-><init>()V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/Report;->apply(Lcom/xiaomi/gamecenter/reportsdk/ReportParams;)V

    return-object v0
.end method

.method public setAction(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->action:Ljava/lang/String;

    return-object p0
.end method

.method public setAdsCv(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->adsCv:Ljava/lang/String;

    return-object p0
.end method

.method public setAdsId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->adsId:Ljava/lang/String;

    return-object p0
.end method

.method public setAdsType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->adsType:Ljava/lang/String;

    return-object p0
.end method

.method public setCid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->cid:Ljava/lang/String;

    return-object p0
.end method

.method public setClient(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->client:Ljava/lang/String;

    return-object p0
.end method

.method public setCurPage(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->curPage:Ljava/lang/String;

    return-object p0
.end method

.method public setCurPageId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->curPageId:Ljava/lang/String;

    return-object p0
.end method

.method public setCurPagePkgName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->curPagePkgName:Ljava/lang/String;

    return-object p0
.end method

.method public setDownloadMode(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->tt:Ljava/lang/String;

    return-object p0
.end method

.method public setFrom(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->from:Ljava/lang/String;

    return-object p0
.end method

.method public setFromId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->fromId:Ljava/lang/String;

    return-object p0
.end method

.method public setFromLabel(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->fromLabel:Ljava/lang/String;

    return-object p0
.end method

.method public setModuleId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->moduleId:Ljava/lang/String;

    return-object p0
.end method

.method public setOriginManual(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->originManual:Ljava/lang/String;

    return-object p0
.end method

.method public setPosition(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->position:Ljava/lang/String;

    return-object p0
.end method

.method public setTrace(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->trace:Ljava/lang/String;

    return-object p0
.end method

.method public setType(Lcom/xiaomi/gamecenter/reportsdk/ReportType;)Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    return-object p0
.end method
