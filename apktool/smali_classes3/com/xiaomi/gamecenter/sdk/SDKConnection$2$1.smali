.class public Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const-string v0, "Service_Connected_Result="

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x147

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, -0x1

    :try_start_0
    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Landroid/content/Context;

    move-result-object v2

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/Client;->l:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v4

    sput-wide v4, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->sServiceVerCode:J

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v4, v4, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->d(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v4

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->e(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->ConnServiceNew(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v4, v4, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->f(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Lcom/xiaomi/gamecenter/sdk/IServiceCallback;

    move-result-object v4

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->e(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->registCallback(Lcom/xiaomi/gamecenter/sdk/IServiceCallback;Ljava/lang/String;)V

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    invoke-static {v2, v4}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Lcom/xiaomi/gamecenter/sdk/SDKConnection;Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    goto :goto_1

    :cond_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v4, v4, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->d(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->getLastConnectError(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/ErrorInfo;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    :goto_0
    iget-object v4, v4, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-virtual {v4, v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Lcom/xiaomi/gamecenter/sdk/entry/ErrorInfo;)V

    goto :goto_1

    :cond_2
    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->k()V

    goto :goto_1

    :cond_3
    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v4, v4, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->d(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->getLastConnectError(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/ErrorInfo;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    goto :goto_0

    :cond_4
    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->l()V

    :goto_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->m()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_5
    if-eqz v1, :cond_7

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->g(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    :try_start_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_6
    if-eqz v1, :cond_7

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->g(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)V

    :cond_7
    :goto_2
    return-void

    :goto_3
    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v2

    if-eqz v2, :cond_8

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_8
    if-eqz v1, :cond_9

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2$1;->b:Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/SDKConnection$2;->a:Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->g(Lcom/xiaomi/gamecenter/sdk/SDKConnection;)V

    :cond_9
    throw v0
.end method
