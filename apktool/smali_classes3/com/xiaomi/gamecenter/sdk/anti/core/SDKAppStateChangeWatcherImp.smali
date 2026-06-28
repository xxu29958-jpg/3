.class public Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;
.super Lcom/xiaomi/gamecenter/sdk/anti/core/BaseAppStateWatcherImp;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private c:Landroid/os/HandlerThread;

.field private d:Landroid/os/Handler;

.field private e:Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/BaseAppStateWatcherImp;-><init>(Landroid/content/Context;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->e:Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object p1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->e:Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a(Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->d:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public c()Z
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "service_watcher"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->d:Landroid/os/Handler;

    const/4 v0, 0x1

    return v0
.end method

.method public d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->e:Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->b(Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->d:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    return-void
.end method

.method public e()Landroid/app/Activity;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Landroid/app/Activity;

    const/4 v4, 0x0

    const/16 v5, 0x1c2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->b()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method public f()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->b:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
