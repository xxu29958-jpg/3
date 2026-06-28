.class public Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/pay/b;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Lcom/xiaomi/gamecenter/sdk/pay/b;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->a:Lcom/xiaomi/gamecenter/sdk/pay/b;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closeProgress()V
    .locals 0

    return-void
.end method

.method public onFailure()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4f7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->a:Lcom/xiaomi/gamecenter/sdk/pay/b;

    if-eqz v1, :cond_1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->b:Ljava/lang/String;

    invoke-interface {v1, v3}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1, v0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4f8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->a:Lcom/xiaomi/gamecenter/sdk/pay/b;

    if-eqz v1, :cond_1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->b:Ljava/lang/String;

    invoke-interface {v1, v3}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1, v0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    :cond_1
    :goto_0
    return-void
.end method
