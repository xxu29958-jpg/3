.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 p1, 0x1

    aput-object v0, v2, p1

    const/4 v0, 0x2

    aput-object p3, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/view/View;

    aput-object v1, v7, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, p1

    const-class v1, Landroid/view/KeyEvent;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x2f1

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x4

    if-ne p2, v0, :cond_1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_1

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;

    iget-object p2, p2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object p2

    const/16 p3, 0xb2

    invoke-virtual {p2, p3}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment$1;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;

    const/16 p3, 0xb9

    invoke-virtual {p2, p3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyWxScanFragment;->b(I)V

    return p1

    :cond_1
    return v9
.end method
