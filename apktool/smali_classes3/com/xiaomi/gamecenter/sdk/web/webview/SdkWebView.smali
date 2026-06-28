.class public Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field public static final i:Ljava/lang/String; = "WFXoOSL49iBaJ713"

.field public static final j:Ljava/lang/String; = "h6FMMA2nnj8zCj656czMSjxcWX"

.field protected static final k:Ljava/lang/String; = "http://127.0.0.1"

.field protected static final l:Ljava/lang/String; = "http://127.0.0.1"

.field protected static final m:Ljava/lang/String; = "http://127.0.0.1"

.field protected static final n:Ljava/lang/String; = "http://127.0.0.1"

.field protected static final o:Ljava/lang/String; = "http://127.0.0.1"


# instance fields
.field protected a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

.field protected b:Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

.field protected c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterChromeClient;

.field protected d:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

.field protected e:Landroid/widget/RelativeLayout;

.field protected f:Landroid/content/Context;

.field protected g:Ljava/lang/String;

.field protected h:Ljava/lang/String;

.field protected p:Z

.field protected q:Ljava/lang/String;

.field protected r:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

.field protected s:Ljava/lang/String;

.field public t:Landroid/view/View$OnKeyListener;

.field private u:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->g:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->h:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->u:Z

    iput-boolean v1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->p:Z

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->r:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$1;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->t:Landroid/view/View$OnKeyListener;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->g:Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->h:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->u:Z

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->p:Z

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->r:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$1;

    invoke-direct {p2, p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$1;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;)V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->t:Landroid/view/View$OnKeyListener;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->u:Z

    return p0
.end method


# virtual methods
.method public a(II)V
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v4

    aput-object v1, v8, v0

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x893

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v4, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->e:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v2, v4, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->e:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-direct {v0, p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public a(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x891

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "mio_base_webview"

    invoke-static {p1, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const-string v0, "base_web_root_layout"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->e:Landroid/widget/RelativeLayout;

    const-string v0, "test_webView"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    const-string v0, "base_progress"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->b:Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->e()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->t:Landroid/view/View$OnKeyListener;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/MainHandler;->a(Landroid/content/Context;)V

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object p3, v1, v4

    const/4 v5, 0x3

    aput-object p4, v1, v5

    move v6, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v0, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    aput-object v7, v0, v2

    const-class v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;

    aput-object v2, v0, v6

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v4

    const-class v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    aput-object v2, v0, v5

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x894

    move-object v2, p0

    move-object v6, v0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p3, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->s:Ljava/lang/String;

    iput-object p4, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->r:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterChromeClient;

    invoke-direct {v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterChromeClient;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterChromeClient;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    move-object v5, v2

    iget-object v2, v5, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    move-object v3, p1

    move-object v4, p2

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;-><init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    move-object v2, v5

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->d:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-virtual {v1, p3}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->setFromPage(Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->d:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterChromeClient;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->g:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p3, v1, p2

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    aput-object v2, v6, v4

    aput-object v0, v6, p2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x896

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    iput-object p3, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->q:Ljava/lang/String;

    const-string p2, "javascript:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    :cond_1
    :goto_0
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    invoke-virtual {p2, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->loadUrl(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->g:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public a(Z)V
    .locals 0

    return-void
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->u:Z

    return v0
.end method

.method public b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x892

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a(Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    const-string v1, "line_view"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->h:Ljava/lang/String;

    return-void
.end method

.method public c()V
    .locals 0

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x898

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x89a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    const-string v1, "javascript:document.write(\"\");"

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x89f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->d:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->keyEvent(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public e()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x89c

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSaveFormData(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    sget-object v4, Landroid/webkit/WebSettings$ZoomDensity;->MEDIUM:Landroid/webkit/WebSettings$ZoomDensity;

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setDefaultZoom(Landroid/webkit/WebSettings$ZoomDensity;)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    invoke-virtual {p0, v3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setLongClickable(Z)V

    invoke-virtual {p0, v3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setScrollbarFadingEnabled(Z)V

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setScrollBarStyle(I)V

    invoke-virtual {p0, v3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setDrawingCacheEnabled(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v1}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " gcvSDK_MI_SP_3.4.7 gc-sdk"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    return-void
.end method

.method public getAppid()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x89b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getMiAppInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFromPage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->s:Ljava/lang/String;

    return-object v0
.end method

.method public getMiprogress()Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->b:Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

    return-object v0
.end method

.method public getNonce()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x899

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x1

    const v1, 0x989680

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x897

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWebClient()Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->d:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    return-object v0
.end method

.method public getWebView()Landroid/webkit/WebView;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    return-object v0
.end method

.method public getWebViewContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x89d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    const-string v1, "back"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p1, v0, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1, v8, v8}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 8

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p5, p6}, Ljava/lang/Long;-><init>(J)V

    const/4 p5, 0x5

    new-array v1, p5, [Ljava/lang/Object;

    const/4 p6, 0x0

    aput-object p1, v1, p6

    const/4 v2, 0x1

    aput-object p2, v1, v2

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    const/4 p4, 0x4

    aput-object v0, v1, p4

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p5, [Ljava/lang/Class;

    const-class p5, Ljava/lang/String;

    aput-object p5, v6, p6

    aput-object p5, v6, v2

    aput-object p5, v6, p2

    aput-object p5, v6, p3

    sget-object p2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, p4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x89e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->f:Landroid/content/Context;

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public setAnswerKeyBack(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->u:Z

    return-void
.end method

.method public setCorner(F)V
    .locals 9

    new-instance v0, Ljava/lang/Float;

    invoke-direct {v0, p1}, Ljava/lang/Float;-><init>(F)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x890

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setCorner(F)V

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->invalidate()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setFromPage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->s:Ljava/lang/String;

    return-void
.end method

.method public setProgressVisible(Z)V
    .locals 10

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x895

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->b:Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    invoke-virtual {v0, v9}, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;->setVisibility(I)V

    return-void

    :cond_1
    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setSdkWebTitle(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public setWebViewBackgroundColor(I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x8a0

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setBackgroundColor(I)V

    :cond_1
    :goto_0
    return-void
.end method
