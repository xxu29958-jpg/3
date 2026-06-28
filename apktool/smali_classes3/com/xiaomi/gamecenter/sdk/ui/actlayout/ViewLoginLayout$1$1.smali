.class public Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->dispatchMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:J

.field final synthetic e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;JLjava/lang/String;IJ)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iput-wide p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->a:J

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->b:Ljava/lang/String;

    iput p5, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->c:I

    iput-wide p6, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closeProgress()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x541

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->e(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)V

    return-void
.end method

.method public onFailure()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x53f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v1

    const v3, 0x9c40

    const-string v4, "\u5b9e\u540d\u8ba4\u8bc1\u51fa\u73b0\u5f02\u5e38"

    invoke-virtual {v1, v3, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$ActionResult;->ACTION_OK:Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$ActionResult;

    const/16 v3, -0x66

    invoke-static {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->b(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$ActionResult;I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->g(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->a(Landroid/content/Context;)V

    return-void
.end method

.method public onSuccess()V
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x540

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->e:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;

    iget-object v3, v0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    iget-wide v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->a:J

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->b:Ljava/lang/String;

    iget v7, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->c:I

    iget-wide v8, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$1$1;->d:J

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;JLjava/lang/String;IJ)V

    return-void
.end method
