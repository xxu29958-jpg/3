.class public Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->d()V

    return-void
.end method

.method public a(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    iput-object p1, v0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->b:Ljava/lang/String;

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public b(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->b:Ljava/lang/String;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$2;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$2;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
