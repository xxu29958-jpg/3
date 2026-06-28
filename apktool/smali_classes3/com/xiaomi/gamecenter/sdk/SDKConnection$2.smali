.class public Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/SDKConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/ComponentName;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x146

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->m()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Service_onBindingDied"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 9

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 p1, 0x1

    aput-object p2, v1, p1

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/ComponentName;

    aput-object v0, v6, v8

    const-class v0, Landroid/os/IBinder;

    aput-object v0, v6, p1

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x145

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->m()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Service_Connected"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->j()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x901

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {p1, v8}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Lcom/xiaomi/gamecenter/sdk/SDKConnection;Z)Z

    :cond_1
    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->asInterface(Landroid/os/IBinder;)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object p1

    if-nez p1, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->m()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Service_Connected_SDK_is_null"

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_2
    :goto_0
    return-void

    :cond_3
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object p2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;

    invoke-direct {v0, p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/ComponentName;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x144

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->j()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Lcom/xiaomi/gamecenter/sdk/SDKConnection;Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->m()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Service_DisConnected"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
