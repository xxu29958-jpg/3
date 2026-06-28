.class public Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(ILjava/lang/String;Lcom/xiaomi/gamecenter/sdk/pay/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/pay/b;

.field final synthetic b:I

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Lcom/xiaomi/gamecenter/sdk/pay/b;I)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->a:Lcom/xiaomi/gamecenter/sdk/pay/b;

    iput p3, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->b:I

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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4f6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->b(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->remove(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->a:Lcom/xiaomi/gamecenter/sdk/pay/b;

    if-eqz v1, :cond_1

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->b:I

    const-string v4, "\u652f\u4ed8\u5931\u8d25"

    invoke-interface {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(ILjava/lang/String;)V

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1, v0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    return-void
.end method

.method public onSuccess()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4f5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->b(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->remove(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->a:Lcom/xiaomi/gamecenter/sdk/pay/b;

    if-eqz v1, :cond_1

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->b:I

    const-string v4, "\u652f\u4ed8\u5931\u8d25"

    invoke-interface {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(ILjava/lang/String;)V

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;->c:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    invoke-virtual {v1, v0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    return-void
.end method
