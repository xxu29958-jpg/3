.class public Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;
.super Ljava/lang/Object;


# static fields
.field private static mHandler:Landroid/os/Handler;

.field private static mThread:Landroid/os/HandlerThread;

.field private static sInstance:Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;
    .locals 3

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->sInstance:Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    if-nez v0, :cond_2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->sInstance:Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    if-nez v1, :cond_1

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->mThread:Landroid/os/HandlerThread;

    if-nez v1, :cond_0

    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "backgroundtask"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->mThread:Landroid/os/HandlerThread;

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Landroid/os/Handler;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;-><init>()V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->sInstance:Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_2
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->sInstance:Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    return-object v0
.end method


# virtual methods
.method public post(Ljava/lang/Runnable;)V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
