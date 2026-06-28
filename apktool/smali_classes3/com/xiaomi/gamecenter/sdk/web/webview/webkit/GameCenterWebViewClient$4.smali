.class public Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->show_dialog(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$4;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object v0, v2, p1

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$4;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Landroid/content/DialogInterface;

    aput-object v0, v7, v3

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, p1

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x8cd

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$4;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$002(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;I)I

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$4;->a:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$102(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;I)I

    return-void
.end method
