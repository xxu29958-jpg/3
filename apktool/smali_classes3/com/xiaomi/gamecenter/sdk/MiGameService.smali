.class public Lcom/xiaomi/gamecenter/sdk/MiGameService;
.super Landroid/app/Service;


# static fields
.field private static final a:Ljava/lang/String; = "MiGameService"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiGameService;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/Intent;

    aput-object p1, v6, v2

    const-class v7, Landroid/os/IBinder;

    const/4 v4, 0x0

    const/16 v5, 0xef

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean v0, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/os/IBinder;

    return-object p1

    :cond_0
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/ServiceCallbackImp;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/ServiceCallbackImp;-><init>(Landroid/content/Context;)V

    return-object p1
.end method
