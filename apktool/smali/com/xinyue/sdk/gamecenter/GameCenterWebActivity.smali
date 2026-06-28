.class public Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;
.super Landroid/app/Activity;
.source "GameCenterWebActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity$XinyueJsBridge;
    }
.end annotation


# static fields
.field public static final EXTRA_LOAD_LOCAL:Ljava/lang/String; = "extra_load_local"

.field public static final EXTRA_URL:Ljava/lang/String; = "extra_url"

.field private static final TAG:Ljava/lang/String; = "GameCenterWebActivity"


# instance fields
.field private webView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 29
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 30
    invoke-virtual {p0, p1}, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->setRequestedOrientation(I)V

    const/4 p1, 0x1

    .line 32
    invoke-virtual {p0, p1}, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->requestWindowFeature(I)Z

    .line 33
    invoke-virtual {p0}, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 35
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    .line 36
    invoke-virtual {p0, v0}, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->setContentView(Landroid/view/View;)V

    .line 38
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 39
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 40
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 41
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 42
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 43
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 45
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    .line 46
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 48
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Landroid/webkit/WebViewClient;

    invoke-direct {v1}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 49
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Landroid/webkit/WebChromeClient;

    invoke-direct {v1}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 52
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity$XinyueJsBridge;

    invoke-direct {v1, p0}, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity$XinyueJsBridge;-><init>(Landroid/app/Activity;)V

    const-string v2, "xinyue"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0}, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "extra_load_local"

    .line 55
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v1, "extra_url"

    .line 56
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_1

    if-nez v0, :cond_0

    const-string v0, "file:///android_asset/index.html"

    .line 61
    :cond_0
    iget-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 65
    iget-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 128
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public reloadErrorUrl()V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {v0}, Landroid/webkit/WebView;->reload()V

    :cond_0
    return-void
.end method
