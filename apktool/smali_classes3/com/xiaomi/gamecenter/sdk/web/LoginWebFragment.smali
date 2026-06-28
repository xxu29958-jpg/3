.class public Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;
.super Landroid/app/Fragment;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnKeyListener;
.implements Lcom/xiaomi/gamecenter/sdk/web/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field private static final i:Ljava/lang/String; = "MiGameSDK"


# instance fields
.field private a:Landroid/webkit/WebView;

.field private b:Ljava/lang/String;

.field private c:Lcom/xiaomi/gamecenter/sdk/web/e;

.field private d:I

.field private e:Ljava/lang/String;

.field private f:Landroid/widget/ImageView;

.field private g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

.field private h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->h:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/e;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c:Lcom/xiaomi/gamecenter/sdk/web/e;

    return-object p0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->h:Ljava/lang/String;

    return-object p1
.end method

.method private a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x873

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    const-string v2, "LoginWebView"

    invoke-virtual {v0, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x874

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a()V

    return-void
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Landroid/webkit/WebView;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->h:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->e:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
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

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v7, v9

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, p1

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x871

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->setProgress(I)V

    if-lez p2, :cond_1

    const/16 p1, 0x64

    if-ge p2, p1, :cond_1

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->isShown()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p1, v9}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->setVisibility(I)V

    return-void

    :cond_1
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/web/e;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c:Lcom/xiaomi/gamecenter/sdk/web/e;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x870

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->f:Landroid/widget/ImageView;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne v0, p1, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c:Lcom/xiaomi/gamecenter/sdk/web/e;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/web/e;->b(Ljava/lang/String;)V

    :cond_1
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x86d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    const/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setFlags(II)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_url"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_accountType"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->d:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_state"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->e:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "LoginWebFragment onCreate loadUrl:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "accountType:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->d:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "mState:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->e:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MiGameSDK"

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p3, Landroid/view/LayoutInflater;

    aput-object p3, v6, v8

    const-class p3, Landroid/view/ViewGroup;

    aput-object p3, v6, p1

    const-class p3, Landroid/os/Bundle;

    aput-object p3, v6, p2

    const-class v7, Landroid/view/View;

    const/4 v4, 0x0

    const/16 v5, 0x86e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p3

    iget-boolean v0, p3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    iget-object p1, p3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    return-object p1

    :cond_0
    new-instance p3, Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const-string v0, "#b0000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    new-instance v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, -0x1

    if-ne v0, p2, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const/high16 v3, 0x43fa0000    # 500.0f

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/DensityUtils;->a(Landroid/content/Context;F)I

    move-result v0

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const/high16 v3, 0x44200000    # 640.0f

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/DensityUtils;->a(Landroid/content/Context;F)I

    move-result v0

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move v0, v8

    :goto_0
    const/16 v1, 0xd

    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xe

    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v4, 0xf

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {v4, v3}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$a;-><init>(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$1;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/web/GameSdkChromeClient;

    invoke-direct {v4, p0}, Lcom/xiaomi/gamecenter/sdk/web/GameSdkChromeClient;-><init>(Lcom/xiaomi/gamecenter/sdk/web/a;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3, v8}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    invoke-virtual {v3, v8}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    invoke-virtual {v3, p1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v3, p2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    invoke-virtual {v3, p1}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->clearHistory()V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->clearFormData()V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->clearCache(Z)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    invoke-virtual {p2}, Landroid/webkit/CookieManager;->removeSessionCookie()V

    invoke-virtual {p2}, Landroid/webkit/CookieManager;->removeAllCookie()V

    :cond_2
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/webkit/WebView;->setId(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$1;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment$1;-><init>(Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;)V

    invoke-virtual {p2, v3}, Landroid/webkit/WebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    new-instance p2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {p2, v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    const/4 v5, 0x5

    invoke-virtual {p2, v5, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    new-instance v3, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->f:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    const-string v6, "mio_close"

    invoke-static {v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->f:Landroid/widget/ImageView;

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->f:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setId(I)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->f:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->f:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result p2

    invoke-direct {p1, v0, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-virtual {p1, v4, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;-><init>(Landroid/content/Context;)V

    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p2, v8}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->setClickable(Z)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->setId(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p2, p1}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p1, v8}, Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;->setVisibility(I)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p3, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->f:Landroid/widget/ImageView;

    invoke-virtual {p3, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->g:Lcom/xiaomi/gamecenter/sdk/component/item/MiProgressView;

    invoke-virtual {p3, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "<script>\n        window.location.href=\""

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\";\n    </script>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "UTF-8"

    const/4 v8, 0x0

    const-string v4, "www.mi.com"

    const-string v6, "text/html"

    invoke-virtual/range {v3 .. v8}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/id/WebViewDeviceIdUtil;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/id/WebViewDeviceIdUtil;-><init>()V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/id/WebViewDeviceIdUtil;->b(Landroid/webkit/WebView;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a:Landroid/webkit/WebView;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c:Lcom/xiaomi/gamecenter/sdk/web/e;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/web/e;->a()V

    :cond_3
    return-object p3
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

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/view/View;

    aput-object v1, v7, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, p1

    const-class v1, Landroid/view/KeyEvent;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x872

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
    const/4 v0, 0x4

    if-ne p2, v0, :cond_2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_2

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->c:Lcom/xiaomi/gamecenter/sdk/web/e;

    if-eqz p2, :cond_1

    const/4 p3, 0x0

    invoke-interface {p2, p3}, Lcom/xiaomi/gamecenter/sdk/web/e;->b(Ljava/lang/String;)V

    :cond_1
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->a()V

    return p1

    :cond_2
    return v9
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 9

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v8, 0x1

    aput-object p2, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v2

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x86f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/LoginWebFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method
