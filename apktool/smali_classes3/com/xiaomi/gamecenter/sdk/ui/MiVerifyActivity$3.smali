.class public Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4d8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestNewVerifyId;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->b(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getMiAppInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v6

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->c(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;

    move-result-object v7

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->d(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;

    move-result-object v8

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->e(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;

    move-result-object v9

    invoke-direct/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestNewVerifyId;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestNewVerifyId;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, ""

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    const/4 v1, -0x1

    move v3, v0

    goto :goto_1

    :cond_1
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;

    invoke-direct {v1, v3}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;-><init>(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->a()I

    move-result v3

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->b()Z

    move-result v5
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->h()Ljava/lang/String;

    move-result-object v4

    const-string v6, "verify errcode====="

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    :catch_0
    move-object v1, v5

    :catch_1
    move v5, v0

    :catch_2
    const/4 v3, -0x2

    :goto_0
    move v10, v5

    move-object v5, v1

    move v1, v3

    move v3, v10

    :goto_1
    if-nez v5, :cond_2

    const/4 v1, -0x3

    :cond_2
    new-instance v5, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->c(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->e(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->d(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a(Ljava/lang/String;)V

    if-eqz v3, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v1, 0x7eb

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    const/4 v0, 0x1

    :goto_2
    invoke-virtual {v5, v0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->b(Z)V

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;->a:Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const/16 v3, 0x197

    if-ne v1, v3, :cond_4

    goto :goto_2

    :cond_4
    :goto_3
    return-void
.end method
