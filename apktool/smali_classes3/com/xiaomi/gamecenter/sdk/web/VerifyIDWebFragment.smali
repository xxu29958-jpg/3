.class public Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;
.super Landroid/app/Fragment;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnKeyListener;
.implements Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Lcom/xiaomi/gamecenter/sdk/web/b;

.field private k:I

.field private l:I

.field private m:Z

.field private n:Ljava/lang/String;

.field private o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

.field private p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

.field private q:Landroid/widget/FrameLayout;

.field private r:Landroid/view/View$OnKeyListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->n:Ljava/lang/String;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;-><init>(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->r:Landroid/view/View$OnKeyListener;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    return-object p0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->n:Ljava/lang/String;

    return-object p1
.end method

.method private a(I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x883

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return-void
.end method

.method private b(I)I
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x884

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    const-string v0, "pay"

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x7e6

    if-ne p1, v0, :cond_1

    const/16 p1, 0xbd6

    return p1

    :cond_1
    const/16 v0, 0x7e7

    if-ne p1, v0, :cond_2

    const/16 p1, 0xbd7

    return p1

    :cond_2
    const/16 v0, 0x7e8

    if-ne p1, v0, :cond_3

    const/16 p1, 0xbd8

    return p1

    :cond_3
    const/16 v0, 0x7e9

    if-ne p1, v0, :cond_4

    const/16 p1, 0xbd9

    return p1

    :cond_4
    const/16 v0, 0x7ea

    if-ne p1, v0, :cond_5

    const/16 p1, 0xbda

    return p1

    :cond_5
    const/16 v0, 0x7eb

    if-ne p1, v0, :cond_6

    const/16 p1, 0xbdb

    return p1

    :cond_6
    const/4 p1, -0x1

    :cond_7
    return p1
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x885

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    return-object p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->n:Ljava/lang/String;

    return-object p0
.end method

.method private e()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x87f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "cp"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/web/b;->a()V

    :cond_1
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void

    :cond_2
    const-string v0, "payFinish"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/web/b;->b()V

    :cond_3
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void

    :cond_4
    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->k:I

    const/16 v1, 0x194

    if-eq v0, v1, :cond_6

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/web/b;->b()V

    :cond_5
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void

    :cond_6
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setVisibility(I)V

    const-string v0, "login"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->a:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->h()V

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->g()V

    return-void
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x886

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->e()V

    return-void
.end method

.method private f()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x880

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    const-string v2, "VerifyWebView"

    invoke-virtual {v0, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_1
    :goto_0
    return-void
.end method

.method private g()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x881

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setVisibility(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;->setVisibility(I)V

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    if-nez v1, :cond_5

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v1, v3, p0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;-><init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    const-string v1, "pay"

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "\u60a8\u672a\u5b8c\u6210\u771f\u5b9e\u8eab\u4efd\u767b\u8bb0\uff0c\u6839\u636e\u56fd\u5bb6\u89c4\u5b9a\uff0c\u65e0\u6cd5\u4e3a\u6e38\u620f\u5145\u503c"

    const-string v3, "\u53d6\u6d88\u652f\u4ed8"

    goto :goto_1

    :cond_2
    const-string v1, "login"

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "\u9000\u51fa\u6e38\u620f"

    if-nez v1, :cond_4

    const-string v1, "visitorNoTimeLeft"

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    const-string v1, "\u60a8\u672a\u5b8c\u6210\u771f\u5b9e\u8eab\u4efd\u767b\u8bb0\uff0c\u6839\u636e\u56fd\u5bb6\u89c4\u5b9a\uff0c\u65e0\u6cd5\u7ee7\u7eed\u64cd\u4f5c"

    goto :goto_1

    :cond_4
    :goto_0
    const-string v1, "\u60a8\u672a\u5b8c\u6210\u771f\u5b9e\u8eab\u4efd\u767b\u8bb0\uff0c\u6839\u636e\u56fd\u5bb6\u89c4\u5b9a\uff0c\u65e0\u6cd5\u767b\u5f55\u6e38\u620f"

    :goto_1
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    invoke-virtual {v4, v1}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;->setTipText(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;->setOkBtnText(Ljava/lang/String;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    const/high16 v4, 0x43a30000    # 326.0f

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/DensityUtils;->a(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->q:Landroid/widget/FrameLayout;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;->setVisibility(I)V

    const/16 v0, 0x89f

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->b(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a(I)V

    return-void
.end method

.method private h()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x882

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setVisibility(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;->setVisibility(I)V

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    if-nez v1, :cond_2

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v1, v3, p0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;-><init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    const/high16 v4, 0x43a30000    # 326.0f

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/DensityUtils;->a(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->q:Landroid/widget/FrameLayout;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;->setVisibility(I)V

    const/16 v0, 0x8a0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->b(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a(I)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public a(Landroid/webkit/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public a(Landroid/webkit/WebView;I)V
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 p1, 0x1

    aput-object v0, v2, p1

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v7, v9

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, p1

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x87c

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getMiprogress()Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

    move-result-object p1

    if-eqz p1, :cond_3

    if-lez p2, :cond_1

    const/16 v0, 0x64

    if-ge p2, v0, :cond_1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;->isShown()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1, v9}, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;->setVisibility(I)V

    :cond_2
    :goto_0
    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;->setProgress(I)V

    :cond_3
    :goto_1
    return-void
.end method

.method public a(Landroid/webkit/WebView;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method

.method public a(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0

    return-void
.end method

.method public a(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public a(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/web/b;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x87d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "success"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    const/16 v3, 0x7ed

    if-eqz v1, :cond_2

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/web/b;->b()V

    :cond_1
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void

    :cond_2
    const-string v1, "successWithToast"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const-string v1, "\u5df2\u4e3a\u60a8\u4fdd\u5b58\u5728\u5c0f\u5b9d\u7bb1-\u4f18\u60e0\u5238\u4e2d"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/web/b;->b()V

    :cond_3
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void

    :cond_4
    const-string v0, "closed"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x7e7

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->e()V

    :cond_5
    :goto_0
    return-void
.end method

.method public a(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public b()V
    .locals 0

    return-void
.end method

.method public b(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public b(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public c(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public c()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public d()Landroid/view/View$OnKeyListener;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->r:Landroid/view/View$OnKeyListener;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/view/View;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x87b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/BtnClickUtil;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    const/16 v3, 0x8

    const/16 v4, 0x7ea

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;->getOkBtnId()I

    move-result v1

    if-ne p1, v1, :cond_3

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x7e9

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/web/b;->a()V

    :cond_2
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void

    :cond_3
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;->getVerifyBtnId()I

    move-result v1

    if-ne p1, v1, :cond_4

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->o:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;

    invoke-virtual {p1, v3}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdTipDialogLayout;->setVisibility(I)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1, v8}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setVisibility(I)V

    return-void

    :cond_4
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;->getVisitorBtnId()I

    move-result v1

    if-ne p1, v1, :cond_7

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->d:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->h:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->e:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->d:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v1, v3, v0, v8}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->h:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f:Ljava/lang/String;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->e:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->a:Z

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a(Z)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->g:Ljava/lang/String;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x7ed

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->j:Lcom/xiaomi/gamecenter/sdk/web/b;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/web/b;->b()V

    :cond_5
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f()V

    return-void

    :cond_6
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const-string v1, "\u83b7\u53d6\u8d26\u53f7\u4fe1\u606f\u5931\u8d25,\u65e0\u6cd5\u8fdb\u5165\u6e38\u5ba2\u6a21\u5f0f"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_7
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;->getVerifyBtnId()I

    move-result v0

    if-ne p1, v0, :cond_8

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->p:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;

    invoke-virtual {p1, v3}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyIdVisitorDialogLayout;->setVisibility(I)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1, v8}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setVisibility(I)V

    :cond_8
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x878

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    const/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setFlags(II)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_url"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_code"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->k:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_bgUrl"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->c:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_configId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->l:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_actionType"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_visitorMode"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->m:Z

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_session"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->e:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_openId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->f:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_uId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->h:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->g:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getMiAppInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->d:Ljava/lang/String;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 9

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p2, 0x2

    aput-object p3, v1, p2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p3, Landroid/view/LayoutInflater;

    aput-object p3, v6, v8

    const-class p3, Landroid/view/ViewGroup;

    aput-object p3, v6, p1

    const-class p3, Landroid/os/Bundle;

    aput-object p3, v6, p2

    const-class v7, Landroid/view/View;

    const/4 v4, 0x0

    const/16 v5, 0x879

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p3, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p3, :cond_0

    iget-object p1, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    return-object p1

    :cond_0
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->q:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;-><init>(Landroid/content/Context;)V

    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p2

    const/high16 p3, 0x43a00000    # 320.0f

    invoke-static {p2, p3}, Lcom/xiaomi/gamecenter/sdk/utils/DensityUtils;->a(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p3

    const/high16 v0, 0x43960000    # 300.0f

    invoke-static {p3, v0}, Lcom/xiaomi/gamecenter/sdk/utils/DensityUtils;->a(Landroid/content/Context;F)I

    move-result p3

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p2, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0x11

    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    :cond_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1, v8}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setBackgroundColor(I)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p3

    const-string v0, "view_dimen_10"

    invoke-static {p3, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->h(Landroid/content/Context;Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setCorner(F)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->r:Landroid/view/View$OnKeyListener;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->q:Landroid/widget/FrameLayout;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    const-string p2, "test"

    const/4 p3, 0x0

    invoke-virtual {p1, p0, p3, p2, p3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->c(Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p2, 0x7e6

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->q:Landroid/widget/FrameLayout;

    return-object p1
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 p1, 0x1

    aput-object v0, v2, p1

    const/4 v0, 0x2

    aput-object p3, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/view/View;

    aput-object v1, v7, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, p1

    const-class v1, Landroid/view/KeyEvent;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x87e

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const-string v0, "visitorNoTimeLeft"

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->i:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return p1

    :cond_1
    const/4 v0, 0x4

    if-ne p2, v0, :cond_2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_2

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p3, 0x7e8

    invoke-virtual {p2, p3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->e()V

    return p1

    :cond_2
    return v9
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v2

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x87a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method
