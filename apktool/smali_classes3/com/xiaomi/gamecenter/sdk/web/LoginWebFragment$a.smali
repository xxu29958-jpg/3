.class public Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;


# direct methods
.method private constructor <init>(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;-><init>(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x876

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoginWebFragment onPageFinished "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MiGameSDK"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, p1

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x877

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoginWebFragment shouldOverrideUrlLoading loadUrl:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MiGameSDK"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/e;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->b(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)V

    return p1

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Landroid/webkit/WebView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/e;

    move-result-object p2

    invoke-interface {p2, v1}, Lcom/xiaomi/gamecenter/sdk/web/e;->a(Ljava/lang/String;)V

    return p1

    :cond_2
    const-string v0, "http://127.0.0.1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "#"

    const-string v3, "?"

    invoke-virtual {p2, v0, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string v0, "code"

    invoke-virtual {p2, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "state"

    invoke-virtual {p2, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "error"

    invoke-virtual {p2, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    const-string v4, "error_description"

    invoke-virtual {p2, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->e(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/e;

    move-result-object p2

    if-eqz p2, :cond_4

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/e;

    move-result-object p2

    invoke-interface {p2, v0, v1, v1, v1}, Lcom/xiaomi/gamecenter/sdk/web/e;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/e;

    move-result-object p2

    if-eqz p2, :cond_4

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/e;

    move-result-object p2

    invoke-interface {p2, v1}, Lcom/xiaomi/gamecenter/sdk/web/e;->a(Ljava/lang/String;)V

    :cond_4
    :goto_0
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->b(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)V

    goto :goto_1

    :cond_5
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :goto_1
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->requestFocus()Z

    return p1
.end method
