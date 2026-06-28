.class public Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->xmsdkReport(Lcom/xiaomi/gamecenter/reportsdk/ReportType;ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field final synthetic c:I

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;Ljava/lang/String;Lcom/xiaomi/gamecenter/reportsdk/ReportType;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->e:Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->b:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    iput p4, p0, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->c:I

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7a2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->oneTrackNotInited()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    :cond_1
    :try_start_0
    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->e:Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->a(Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setClient(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->a:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setStep(Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->d()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->ver:Ljava/lang/String;

    iget-object v1, v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->imei:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/Client;->d:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->imei:Ljava/lang/String;

    :cond_3
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setAppid(Ljava/lang/String;)V

    :cond_4
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setUid(Ljava/lang/String;)V

    :cond_5
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->e:Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->a(Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/Client;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setCID(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setCpChannel(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->b:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-eqz v1, :cond_6

    :goto_0
    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setType(Lcom/xiaomi/gamecenter/reportsdk/ReportType;)V

    goto :goto_1

    :cond_6
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LOGIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    goto :goto_0

    :goto_1
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/Client;->f:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setMd5imei(Ljava/lang/String;)V

    :cond_7
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->getOAID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setOaid(Ljava/lang/String;)V

    :cond_8
    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->c:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->c:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setNum(Ljava/lang/String;)V

    :cond_9
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->e()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->index:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->g()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->jarver:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->getExt()Lcom/xiaomi/gamecenter/reportsdk/model/EXT;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_a

    iput-object v3, v1, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->sext:Ljava/lang/String;

    :cond_a
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->e:Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->a(Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->packageName:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->f()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->from:Ljava/lang/String;

    :cond_b
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->d:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils$3;->d:Ljava/lang/String;

    iput-object v3, v1, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->exStack:Ljava/lang/String;

    :cond_c
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->send()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    return-void
.end method
