.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;
.super Landroid/os/CountDownTimer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a(Ljava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;JJLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;

    iput-object p6, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->a:Ljava/lang/String;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2ca

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->a:Ljava/lang/String;

    const-string v1, "WXMWEB"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v1, 0xae

    :goto_0
    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    goto :goto_1

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->a:Ljava/lang/String;

    const-string v1, "WXNATIVE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v1, 0xb2

    goto :goto_0

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->a:Ljava/lang/String;

    const-string v1, "ALIPAY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v1, 0xaa

    goto :goto_0

    :cond_3
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->a:Ljava/lang/String;

    const-string v1, "PAYECO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v1, 0xbc

    goto :goto_0

    :cond_4
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->a:Ljava/lang/String;

    const-string v1, "SZFPAY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v1, 0xc0

    goto :goto_0

    :cond_5
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v1, 0xb6

    goto :goto_0

    :goto_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;

    const/16 v1, 0xb9

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b(I)V

    return-void
.end method

.method public onTick(J)V
    .locals 8

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p1, p2}, Ljava/lang/Long;-><init>(J)V

    const/4 p1, 0x1

    new-array v1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    aput-object v0, v1, p2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p1, [Ljava/lang/Class;

    sget-object p1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object p1, v6, p2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2c9

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a()V

    return-void
.end method
