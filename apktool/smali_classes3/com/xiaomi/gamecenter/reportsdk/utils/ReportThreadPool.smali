.class public Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;
.super Ljava/lang/Object;


# static fields
.field public static volatile mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;


# instance fields
.field public highPriorityPool:Ljava/util/concurrent/ExecutorService;

.field public mPool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/16 v2, 0xa

    const-wide/16 v3, 0x5

    const/4 v1, 0x5

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v3, 0x3

    const-wide/16 v4, 0x5

    const/4 v2, 0x3

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->highPriorityPool:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static discard()V
    .locals 2

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mPool:Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mPool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mPool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mPool:Ljava/util/concurrent/ExecutorService;

    :cond_1
    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    :cond_2
    return-void
.end method

.method public static getInstance()Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;
    .locals 2

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    if-nez v0, :cond_0

    const-class v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;-><init>()V

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_0
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    return-object v0
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p1, :cond_0

    const-string p1, "reportThreadPool"

    const-string v0, "execute: null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->mPool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public executeHighPriority(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p1, :cond_0

    const-string p1, "reportThreadPool"

    const-string v0, "execute: null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->highPriorityPool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
