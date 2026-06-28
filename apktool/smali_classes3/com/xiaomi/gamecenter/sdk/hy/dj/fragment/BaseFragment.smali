.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;
.super Landroid/app/Fragment;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field protected a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

.field public b:Landroid/app/ProgressDialog;

.field public c:Landroid/os/CountDownTimer;

.field private d:[Ljava/lang/String;

.field private e:Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

.field private f:J

.field private g:Landroid/os/Bundle;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method

.method private b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2c8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->e:Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    instance-of v1, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;

    if-eqz v1, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->d:[Ljava/lang/String;

    aget-object v0, v3, v0

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v0, "hydj"

    const-string v1, "purchase should be instance of OrderPurchase"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2c1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0xbf4

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b(I)V

    return-void
.end method

.method public a(I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x2c2

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b(I)V

    return-void
.end method

.method public a(ILjava/lang/String;)V
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    const/4 v0, 0x1

    aput-object p2, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v9

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x2c6

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_1
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->c:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->c:Landroid/os/CountDownTimer;

    :cond_2
    iget-wide v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->f:J

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/CallModel;->a(J)Lcom/xiaomi/gamecenter/sdk/hy/dj/a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/a;->a(ILjava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1, v9, v9}, Landroid/app/Activity;->overridePendingTransition(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method public a(ILjava/lang/String;Ljava/lang/String;)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p2, v2, v0

    const/4 v4, 0x2

    aput-object p3, v2, v4

    move v5, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    aput-object v1, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x2c3

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xfac

    if-ne p1, v0, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0xc3

    invoke-virtual {p0, p2, p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a(ILjava/lang/String;)V

    return-void

    :cond_1
    const/16 p3, 0xfad

    if-ne p1, p3, :cond_2

    const/16 p1, 0xc4

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a(ILjava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/lang/String;JJ)V
    .locals 10

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    new-instance v1, Ljava/lang/Long;

    invoke-direct {v1, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v5, 0x1

    aput-object v0, v3, v5

    const/4 v0, 0x2

    aput-object v1, v3, v0

    move v1, v5

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v8, v4

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v8, v1

    aput-object v2, v8, v0

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x2c4

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    move-object v2, v4

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    const-string v1, "\u6b63\u5728\u67e5\u8be2\u8ba2\u5355\u4fe1\u606f..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->c:Landroid/os/CountDownTimer;

    if-nez v0, :cond_1

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;

    move-object v7, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment$1;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;JJLjava/lang/String;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->c:Landroid/os/CountDownTimer;

    invoke-virtual {v1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public b(I)V
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x2c5

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_1
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->c:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->c:Landroid/os/CountDownTimer;

    :cond_2
    iget-wide v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->f:J

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/CallModel;->a(J)Lcom/xiaomi/gamecenter/sdk/hy/dj/a;

    move-result-object v0

    const/16 v1, 0xa9

    if-eq p1, v1, :cond_4

    const/16 v1, 0xb5

    if-eq p1, v1, :cond_4

    const/16 v1, 0xb1

    if-eq p1, v1, :cond_4

    const/16 v1, 0xad

    if-eq p1, v1, :cond_4

    const/16 v1, 0xbb

    if-eq p1, v1, :cond_4

    const/16 v1, 0xbf

    if-ne p1, v1, :cond_3

    goto :goto_0

    :cond_3
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/config/ResultCode;->a:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, p1, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/a;->a(ILjava/lang/String;)V

    goto :goto_1

    :cond_4
    :goto_0
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->e:Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;->d()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/a;->a(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1, v9, v9}, Landroid/app/Activity;->overridePendingTransition(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2c0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "_bundle"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->g:Landroid/os/Bundle;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->g:Landroid/os/Bundle;

    :cond_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->g:Landroid/os/Bundle;

    const-string v0, "_appinfo"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->e()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->d:[Ljava/lang/String;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->g:Landroid/os/Bundle;

    const-string v1, "_purchase"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->e:Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->c()J

    move-result-wide v0

    iput-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->f:J

    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    const-string v1, "\u6b63\u5728\u83b7\u53d6\u8ba2\u5355\u4fe1\u606f..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v8}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->e:Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    invoke-direct {v0, v1, p1, v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;-><init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->b()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2c7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "_bundle"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/BaseFragment;->g:Landroid/os/Bundle;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method
