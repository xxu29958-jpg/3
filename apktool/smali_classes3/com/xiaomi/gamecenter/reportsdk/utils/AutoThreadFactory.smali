.class public final Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;
    }
.end annotation


# static fields
.field public static final DEFAULT_MAX_LIFE:I = 0xea60

.field public static _group:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AppendTask(Ljava/lang/Runnable;)V
    .locals 1

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static AppendTask(Ljava/lang/String;Ljava/lang/Runnable;I)V
    .locals 4

    instance-of v0, p1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;

    if-eqz v0, :cond_3

    move-object p0, p1

    check-cast p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->getMethod()I

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->getNum()I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->getNum()I

    move-result p2

    const/16 v0, 0x102e

    if-eq p2, v0, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->getNum()I

    move-result p0

    const/16 p2, 0x14

    if-ne p0, p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->AppendTask(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->executeHighPriority(Ljava/lang/Runnable;)V

    :cond_2
    return-void

    :cond_3
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    if-nez v1, :cond_4

    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    const-wide/32 v2, 0xea60

    invoke-direct {v1, v2, v3, p2, p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;-><init>(JILjava/lang/String;)V

    sget-object p2, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    invoke-virtual {p2, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-virtual {v1, p1}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->appendTask(Ljava/lang/Runnable;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static ClearTask(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->terminat()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static GetTaskCount(Ljava/lang/String;)I
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->getTaskCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static clearTasks()V
    .locals 3

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->terminat()V

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->_group:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
