.class public Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->i()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x55b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a()Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->f(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->e(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;

    move-result-object v1

    const-string v3, "\u8bf7\u7a0d\u7b49"

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->h()Ljava/lang/String;

    move-result-object v1

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->g(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/os/Handler;

    move-result-object v5

    if-eqz v5, :cond_2

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->g(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/os/Handler;

    move-result-object v5

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->g(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/os/Handler;

    move-result-object v6

    const v7, 0x9c40

    invoke-virtual {v6, v7, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_2
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MI:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne v0, v1, :cond_3

    const-string v3, "\u5c0f\u7c73\u7528\u6237"

    goto :goto_0

    :cond_3
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne v0, v1, :cond_4

    const-string v3, "QQ\u7528\u6237"

    goto :goto_0

    :cond_4
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_WX:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne v0, v1, :cond_6

    const-string v3, "\u5fae\u4fe1\u7528\u6237"

    goto :goto_0

    :cond_5
    move-object v3, v4

    :cond_6
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ViewSelectAccount setUserNameAndHeadImg:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MiGameSDK"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->g(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->g(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->g(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/os/Handler;

    move-result-object v1

    const/16 v4, 0x7530

    invoke-virtual {v1, v4, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_7
    :goto_1
    return-void
.end method
