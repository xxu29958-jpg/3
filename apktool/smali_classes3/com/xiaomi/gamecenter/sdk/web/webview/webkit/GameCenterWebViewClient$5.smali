.class public Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/webkit/WebView;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;Ljava/lang/String;Landroid/webkit/WebView;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->b:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/DialogInterface;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8ce

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const-string p1, "dismiss"

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "__msg_type"

    const-string v1, "callback"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "__callback_id"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->a:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "__params"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$200(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "content"

    if-nez v1, :cond_3

    :try_start_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$300(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)[Ljava/lang/String;

    move-result-object v1

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$100(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)I

    move-result v4

    aget-object v1, v1, v4

    const-string v4, ""

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$200(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$200(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)Ljava/util/HashMap;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v4, v6

    :cond_2
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v5, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_3
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$400(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)Landroid/widget/EditText;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$400(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getEditableText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    :goto_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->c:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->access$000(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)I

    move-result v1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v3, "operat"

    const/4 v4, -0x1

    if-ne v4, v1, :cond_5

    :try_start_2
    const-string v1, "ok"

    :goto_1
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_5
    const-string v1, "cancel"
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    :goto_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;->b:Landroid/webkit/WebView;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
