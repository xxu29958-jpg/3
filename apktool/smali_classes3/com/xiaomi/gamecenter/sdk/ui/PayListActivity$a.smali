.class public Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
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
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs a([Ljava/lang/Integer;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, [Ljava/lang/Integer;

    aput-object p1, v6, v2

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x4fe

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean v0, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestCreateUnifiedOrder;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->e(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->f(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->g(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    move-result-object v4

    invoke-direct {p1, v0, v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestCreateUnifiedOrder;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageRequestCreateUnifiedOrder;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;)V
    .locals 9

    const-string v0, "errcode"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x4fd

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->c(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Landroid/app/ProgressDialog;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->c(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Landroid/app/ProgressDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "\u83b7\u53d6\u652f\u4ed8\u5217\u8868\u5931\u8d25"

    const/16 v4, 0xc0f

    if-eqz v1, :cond_2

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {p1, v4, v2}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;ILjava/lang/String;)V

    return-void

    :cond_2
    const-string v1, "5010"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    const/16 v0, 0x25e

    const-string v1, "\u7528\u6237\u5df2\u8d2d\u4e70"

    invoke-static {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;ILjava/lang/String;)V

    return-void

    :cond_3
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->b(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Ljava/lang/String;)V

    return-void

    :cond_4
    const-string v1, "4010"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "4011"

    if-nez v1, :cond_6

    :try_start_1
    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {p1, v4, v2}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;ILjava/lang/String;)V

    return-void

    :cond_6
    :goto_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "errorMsg"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a$1;

    invoke-direct {v6, p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;Ljava/lang/String;)V

    invoke-static {v1, v0, v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Ljava/lang/String;ZLcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {p1, v4, v2}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;ILjava/lang/String;)V

    return-void
.end method

.method public synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, [Ljava/lang/Object;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/Object;

    const/4 v4, 0x0

    const/16 v5, 0x500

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

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a([Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/Object;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4ff

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a(Ljava/lang/String;)V

    return-void
.end method

.method public onPreExecute()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4fc

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->c(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Landroid/app/ProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->a:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->c(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    :cond_1
    :goto_0
    return-void
.end method
