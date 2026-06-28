.class public Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field public P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    return-void
.end method


# virtual methods
.method public create()Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport;
    .locals 2

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport;-><init>()V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport;->apply(Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;)V

    return-object v0
.end method

.method public setAction(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->action:Ljava/lang/String;

    return-object p0
.end method

.method public setClient(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->client:Ljava/lang/String;

    return-object p0
.end method

.method public setCurPageId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->curPageid:Ljava/lang/String;

    return-object p0
.end method

.method public setFromApp(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->fromApp:Ljava/lang/String;

    return-object p0
.end method

.method public setFromPkgName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->fromPkgName:Ljava/lang/String;

    return-object p0
.end method

.method public setImei(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->iuid:Ljava/lang/String;

    return-object p0
.end method

.method public setInstallType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->installtype:Ljava/lang/String;

    return-object p0
.end method

.method public setLoginStatus(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->loginstatus:Ljava/lang/String;

    return-object p0
.end method

.method public setMiPkgName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->mipackagename:Ljava/lang/String;

    return-object p0
.end method

.method public setOtherPlatform(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->otherplatform:Ljava/lang/String;

    return-object p0
.end method

.method public setPath(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->path:Ljava/lang/String;

    return-object p0
.end method

.method public setPkgName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->packagename:Ljava/lang/String;

    return-object p0
.end method

.method public setPvcode(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->pvcode:Ljava/lang/String;

    return-object p0
.end method

.method public setType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReport$Builder;->P:Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/reportsdk/ReplaceReportParams;->type:Ljava/lang/String;

    return-object p0
.end method
