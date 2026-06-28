.class public Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WorkThreads"
.end annotation


# instance fields
.field public _lock_:Ljava/lang/Object;

.field public volatile running:Z

.field public final synthetic this$0:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

.field public working:Ljava/lang/Runnable;

.field public works:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;)V
    .locals 1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->this$0:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    new-instance p1, Ljava/util/Vector;

    const/4 v0, 0x5

    invoke-direct {p1, v0}, Ljava/util/Vector;-><init>(I)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->running:Z

    return-void
.end method

.method public static synthetic access$000(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->running:Z

    return p0
.end method

.method public static synthetic access$100(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;)Ljava/util/Vector;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    return-object p0
.end method


# virtual methods
.method public append(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v1, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public append([Ljava/lang/Runnable;)V
    .locals 5

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    iget-object v4, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public cancel()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->running:Z

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public cancel(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->working:Ljava/lang/Runnable;

    if-ne v1, p1, :cond_0

    :goto_0
    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v1, p1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public run()V
    .locals 7

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->running:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    :try_start_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    :cond_1
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->_lock_:Ljava/lang/Object;

    iget-object v5, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->this$0:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->access$200(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/Object;->wait(J)V

    iget-object v4, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    if-lez v4, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->this$0:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->access$200(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-ltz v2, :cond_3

    iput-boolean v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->running:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    monitor-exit v0

    goto :goto_3

    :catchall_1
    :cond_3
    :goto_2
    monitor-exit v0

    goto :goto_0

    :catchall_2
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw v1

    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->works:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->this$0:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->access$302(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;)Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    return-void
.end method
