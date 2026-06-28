.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;


# direct methods
.method private constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;)V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, p1

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2e6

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
    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    const-string v0, "migamesdk://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string v0, "result"

    invoke-virtual {p2, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "closed"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;)V

    goto :goto_0

    :cond_1
    const-string v0, "success"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->b(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;)Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/a;

    move-result-object p2

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/a;->b()V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const-string v1, "WEBVIEW"

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/FragmentTransaction;->commit()I

    goto :goto_0

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->getView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->getView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment;->getView()Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a$1;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWebFragment$a;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_3
    :goto_0
    return p1
.end method
