.class public Lcom/xinyue/sdk/gamecenter/GameCenter;
.super Ljava/lang/Object;
.source "GameCenter.java"


# static fields
.field private static instance:Lcom/xinyue/sdk/gamecenter/GameCenter;


# instance fields
.field protected config:Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

.field private isInitialized:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenter;->isInitialized:Z

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/xinyue/sdk/gamecenter/GameCenter;
    .locals 2

    const-class v0, Lcom/xinyue/sdk/gamecenter/GameCenter;

    monitor-enter v0

    .line 17
    :try_start_0
    sget-object v1, Lcom/xinyue/sdk/gamecenter/GameCenter;->instance:Lcom/xinyue/sdk/gamecenter/GameCenter;

    if-nez v1, :cond_0

    .line 18
    new-instance v1, Lcom/xinyue/sdk/gamecenter/GameCenter;

    invoke-direct {v1}, Lcom/xinyue/sdk/gamecenter/GameCenter;-><init>()V

    sput-object v1, Lcom/xinyue/sdk/gamecenter/GameCenter;->instance:Lcom/xinyue/sdk/gamecenter/GameCenter;

    .line 20
    :cond_0
    sget-object v1, Lcom/xinyue/sdk/gamecenter/GameCenter;->instance:Lcom/xinyue/sdk/gamecenter/GameCenter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 66
    iget-boolean v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenter;->isInitialized:Z

    if-eqz v0, :cond_0

    return-void

    .line 67
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "GameCenter\u672a\u521d\u59cb\u5316\uff0c\u8bf7\u5148\u8c03\u7528init\u65b9\u6cd5"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getWebUrl()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenter;->config:Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 38
    :cond_0
    invoke-virtual {v0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->isLoadLocalWeb()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "file:///android_asset/index.html"

    return-object v0

    :cond_1
    const-string v0, "http://127.0.0.1/"

    return-object v0
.end method

.method public init(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenter;->config:Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    const/4 p1, 0x1

    .line 29
    iput-boolean p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenter;->isInitialized:Z

    return-void
.end method

.method public show(Landroid/app/Activity;)V
    .locals 3

    .line 53
    iget-boolean v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenter;->isInitialized:Z

    if-eqz v0, :cond_0

    .line 56
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 57
    iget-object v1, p0, Lcom/xinyue/sdk/gamecenter/GameCenter;->config:Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    invoke-virtual {v1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->isLoadLocalWeb()Z

    move-result v1

    const-string v2, "extra_load_local"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "extra_url"

    .line 58
    invoke-virtual {p0}, Lcom/xinyue/sdk/gamecenter/GameCenter;->getWebUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 59
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 54
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "GameCenter\u672a\u521d\u59cb\u5316\uff0c\u8bf7\u5148\u8c03\u7528init\u65b9\u6cd5"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
