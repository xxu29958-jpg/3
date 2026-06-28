.class public Lcom/xiaomi/gamecenter/sdk/MiCommplatform$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->postRefreshService()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$7;->a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$7;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xd1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->serviceLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v2, "start postRefreshService"

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/b;->a()Lcom/xiaomi/gamecenter/sdk/b;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b(Z)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/b;->a(Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v2, "end postRefreshService"

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
