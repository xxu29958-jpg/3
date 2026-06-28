.class public Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 8

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 p1, 0x1

    new-array v1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p1, [Ljava/lang/Class;

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x494

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;

    move-result-object p1

    const-string v0, "javascript:onKeyboardChange(true);"

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->c(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public b(I)V
    .locals 8

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 p1, 0x1

    new-array v1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p1, [Ljava/lang/Class;

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x495

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;

    move-result-object p1

    const-string v0, "javascript:onKeyboardChange(false);"

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkFullScreenWebView;->c(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
