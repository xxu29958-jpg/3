.class public Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/view/View;

    aput-object v1, v7, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, p1

    const-class v1, Landroid/view/KeyEvent;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x887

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

    if-ne p2, v0, :cond_5

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_5

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/b;

    move-result-object p2

    if-nez p2, :cond_1

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->b(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)V

    return p1

    :cond_1
    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    move-result-object p2

    if-nez p2, :cond_2

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/b;

    move-result-object p2

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/web/b;->a()V

    return p1

    :cond_2
    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p3}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    move-result-object p3

    invoke-virtual {p3}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p3

    if-eqz p3, :cond_4

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p3}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->d(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    if-eqz p2, :cond_3

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p3, p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;Ljava/lang/String;)Ljava/lang/String;

    :cond_3
    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->c(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_4
    new-instance p2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p3, 0x7e8

    invoke-virtual {p2, p3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->e(Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;)V

    :goto_0
    return p1

    :cond_5
    return v9
.end method
