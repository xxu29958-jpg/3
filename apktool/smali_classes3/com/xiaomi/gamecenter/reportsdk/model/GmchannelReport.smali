.class public Lcom/xiaomi/gamecenter/reportsdk/model/GmchannelReport;
.super Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;


# instance fields
.field public j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;-><init>(Landroid/content/Context;)V

    const-string p1, "gm_channel"

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->setAc(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getJ()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/GmchannelReport;->j:Ljava/lang/String;

    return-object v0
.end method

.method public setJ(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/model/GmchannelReport;->j:Ljava/lang/String;

    return-void
.end method
