.class public Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;
.super Ljava/lang/Object;


# instance fields
.field public mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 11

    const-string v0, "before cursor count = "

    const-string v1, "after cursor count = "

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    sget-boolean v2, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isCTAluseable:Z

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    if-eqz p1, :cond_f

    const-string p1, "ReportManager"

    const-string v0, "CTA mode"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "***** Report database is changed ***** selfChange="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ReportManager"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v2

    if-nez v2, :cond_2

    goto/16 :goto_6

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->stopCheck()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    :try_start_0
    sget-object v6, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBSyncObj:Ljava/lang/Object;

    monitor-enter v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v7

    invoke-virtual {v7}, Lcom/xiaomi/greendao/AbstractDao;->queryBuilder()Lcom/xiaomi/greendao/query/QueryBuilder;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/xiaomi/greendao/query/QueryBuilder;->l()J

    move-result-wide v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v9

    iget-boolean v9, v9, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v9, :cond_3

    const-string v9, "ReportManager"

    :try_start_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    const-wide/16 v9, 0x3e8

    cmp-long v0, v7, v9

    if-ltz v0, :cond_5

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->deleteAll()V

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->queryBuilder()Lcom/xiaomi/greendao/query/QueryBuilder;

    move-result-object v0

    move-object v5, v0

    goto :goto_0

    :cond_4
    move-wide v7, v3

    :cond_5
    :goto_0
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v5, :cond_6

    :try_start_4
    invoke-virtual {v5}, Lcom/xiaomi/greendao/query/QueryBuilder;->l()J

    move-result-wide v7

    :cond_6
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v0, :cond_7

    const-string v0, "ReportManager"

    :try_start_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_0
    move-exception v0

    move-wide v7, v3

    :goto_1
    :try_start_6
    monitor-exit v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    goto :goto_1

    :catchall_3
    move-exception v0

    move-wide v7, v3

    :goto_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_7
    :goto_3
    cmp-long v0, v7, v3

    if-gtz v0, :cond_8

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->checkTime()V

    return-void

    :cond_8
    const-wide/16 v0, 0xa

    cmp-long v0, v7, v0

    if-gez v0, :cond_a

    if-nez p1, :cond_9

    goto :goto_4

    :cond_9
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->checkTime()V

    goto/16 :goto_6

    :cond_a
    :goto_4
    :try_start_8
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Lcom/xiaomi/greendao/query/QueryBuilder;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/reportsdk/db/ReportData;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/reportsdk/db/ReportData;->getId()Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/reportsdk/db/ReportData;->getMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/reportsdk/db/ReportData;->getParam()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportUtils;->decryptUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "post"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v3

    iget-boolean v3, v3, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v3, :cond_b

    const-string v3, "ReportManager"

    :try_start_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "POST cursor value = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_c
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v3

    iget-boolean v3, v3, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    if-eqz v3, :cond_d

    const-string v3, "ReportManager"

    :try_start_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "GET cursor value = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :cond_d
    const-string v3, "_rr_"

    :try_start_b
    new-instance v6, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;

    const/4 v7, 0x0

    invoke-direct {v6, v1, v7, v4, v5}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;-><init>(Ljava/lang/String;IJ)V

    const/16 v1, 0xa

    invoke-static {v3, v6, v1}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->AppendTask(Ljava/lang/String;Ljava/lang/Runnable;I)V

    goto :goto_5

    :cond_e
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_f

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->postReport(Ljava/util/ArrayList;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_f

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBSyncObj:Ljava/lang/Object;

    monitor-enter v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :try_start_c
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/xiaomi/greendao/AbstractDao;->deleteByKeyInTx(Ljava/lang/Iterable;)V

    monitor-exit v0

    goto :goto_6

    :catchall_4
    move-exception p1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :try_start_d
    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception p1

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_f
    :goto_6
    return-void
.end method
