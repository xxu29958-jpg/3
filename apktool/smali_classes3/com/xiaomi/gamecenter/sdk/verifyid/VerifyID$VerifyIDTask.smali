.class public Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VerifyIDTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public varargs a([Ljava/lang/Integer;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, [Ljava/lang/Integer;

    aput-object p1, v6, v2

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x860

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean v0, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const-string p1, ""

    :try_start_0
    new-instance v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestNewVerifyId;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Landroid/app/Activity;

    move-result-object v4

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->d:Ljava/lang/String;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->b(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->b:Ljava/lang/String;

    iget-object v8, v2, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->c:Ljava/lang/String;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->c(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Ljava/lang/String;

    move-result-object v9

    invoke-direct/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestNewVerifyId;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestNewVerifyId;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "verify result====="

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public a(Ljava/lang/String;)V
    .locals 20

    move-object/from16 v7, p1

    const-string v8, "VerifyIDTask_verify_errcode="

    const/4 v9, 0x1

    new-array v0, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v7, v0, v10

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v9, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v5, v10

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x861

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super/range {p0 .. p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, -0x2

    const/4 v3, -0x1

    const-string v4, ""

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    move v0, v3

    move v6, v10

    goto :goto_2

    :cond_1
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;

    invoke-direct {v6, v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;-><init>(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->a()I

    move-result v0

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->b()Z

    move-result v5
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v7, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->g()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;Ljava/lang/String;)Ljava/lang/String;

    iget-object v7, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->e()I

    move-result v11

    invoke-static {v7, v11}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;I)I

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/verifyid/MessageVerifyId;->h()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v19, v6

    move v6, v5

    move-object/from16 v5, v19

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    move-object v6, v5

    :goto_0
    move v5, v10

    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "VerifyIDTask_onPostExecute_Exception:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V

    move-object v0, v6

    move v6, v5

    move-object v5, v0

    move v0, v2

    :goto_2
    if-nez v5, :cond_2

    const/4 v0, -0x3

    :cond_2
    move v14, v0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->d(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;->closeProgress()V

    const-string v0, "login"

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->d:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    iget-object v7, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->b(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Landroid/app/Activity;

    move-result-object v8

    invoke-virtual {v8}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const/16 v11, 0x194

    if-ne v14, v11, :cond_3

    move v11, v9

    goto :goto_3

    :cond_3
    move v11, v10

    :goto_3
    invoke-direct {v5, v7, v8, v11, v10}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;)V

    :cond_4
    new-instance v5, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    iget-object v7, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->b:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->c(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v11, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->c:Ljava/lang/String;

    invoke-direct {v5, v7, v8, v11}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a(Ljava/lang/String;)V

    if-eqz v6, :cond_6

    if-eqz v0, :cond_5

    invoke-virtual {v5, v9}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->b(Z)V

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Ljava/lang/String;)V

    :cond_5
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->d(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;->onSuccess()V

    return-void

    :cond_6
    const/16 v4, 0x197

    if-ne v14, v4, :cond_8

    if-eqz v0, :cond_7

    invoke-virtual {v5, v10}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->b(Z)V

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Ljava/lang/String;)V

    :cond_7
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->d(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;->onSuccess()V

    return-void

    :cond_8
    if-eq v14, v2, :cond_a

    if-eq v14, v3, :cond_a

    const/16 v0, 0x196

    if-ne v14, v0, :cond_9

    goto :goto_4

    :cond_9
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Landroid/app/Activity;

    move-result-object v11

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-virtual {v0, v14}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(I)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->d:Ljava/lang/String;

    iget-object v15, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->b:Ljava/lang/String;

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->c:Ljava/lang/String;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->c(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Ljava/lang/String;

    move-result-object v17

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->d(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;

    move-result-object v18

    move-object/from16 v16, v0

    invoke-static/range {v11 .. v18}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;)V

    return-void

    :cond_a
    :goto_4
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a:Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->d(Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;)Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;->onSuccess()V

    return-void
.end method

.method public synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, [Ljava/lang/Object;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/Object;

    const/4 v4, 0x0

    const/16 v5, 0x863

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/Object;

    return-object p1

    :cond_0
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a([Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/Object;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x862

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID$VerifyIDTask;->a(Ljava/lang/String;)V

    return-void
.end method
