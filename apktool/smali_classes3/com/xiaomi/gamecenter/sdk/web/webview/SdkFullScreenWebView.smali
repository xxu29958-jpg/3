.class public Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;
.super Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x88f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->f:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "mio_base_fullscreen_webview"

    invoke-static {p1, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const-string v0, "webView"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    const-string v0, "base_progress"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->b:Lcom/xiaomi/gamecenter/sdk/web/webview/MiProgressView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->e()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->t:Landroid/view/View$OnKeyListener;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/CornerWebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/MainHandler;->a(Landroid/content/Context;)V

    return-void
.end method
