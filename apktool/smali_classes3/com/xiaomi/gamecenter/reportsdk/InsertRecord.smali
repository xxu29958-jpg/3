.class public Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public dataCreator:Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;

.field public dbKey:J

.field public method:I

.field public mid:Ljava/lang/String;

.field public num:I

.field public param:Ljava/lang/String;

.field public uid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;II)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dbKey:J

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dataCreator:Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;

    iput p2, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->method:I

    iput p3, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    iput p2, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->method:I

    iput p3, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    iput-wide p4, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dbKey:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    iput p2, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->method:I

    iput-wide p3, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dbKey:J

    return-void
.end method


# virtual methods
.method public getMethod()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->method:I

    return v0
.end method

.method public getNum()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    return v0
.end method

.method public run()V
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "delete report: "

    const-string v2, "send get data success"

    const-string v3, "delete report: "

    const-string v4, "send post data="

    const-string v5, "data="

    iget-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dataCreator:Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;

    if-eqz v6, :cond_1

    iget-object v7, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->mid:Ljava/lang/String;

    invoke-interface {v6, v7}, Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;->createReportData(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;

    move-result-object v6

    if-eqz v6, :cond_1

    instance-of v7, v6, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;

    if-eqz v7, :cond_0

    move-object v7, v6

    check-cast v7, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;

    iget-object v8, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->uid:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setUid(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "param is null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_0
    iget v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->method:I

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-ne v6, v9, :cond_a

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->reportLog()Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "data="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "ReportManager"

    invoke-virtual {v2, v6, v3}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->debug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v2, :cond_5

    const-string v2, "ReportManager"

    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3}, Lcom/xiaomi/gamecenter/reportsdk/utils/Base64;->encode([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-wide v3, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dbKey:J

    cmp-long v3, v3, v7

    if-ltz v3, :cond_8

    sget-object v3, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBSyncObj:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v5, :cond_6

    const-string v5, "ReportManager"

    :try_start_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_6
    :try_start_4
    iget-wide v5, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dbKey:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/xiaomi/greendao/AbstractDao;->deleteByKey(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    :cond_7
    :try_start_5
    monitor-exit v3

    goto :goto_1

    :catchall_1
    move-exception v0

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v0

    :cond_8
    :goto_1
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    move-result-object v0

    iget v3, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const-string v4, "post"

    :try_start_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->GET_URL:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v4, v5, v10}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->startSendHttpMsg(ILjava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "http://127.0.0.1"

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/reportsdk/io/NetworkUtils;->postWithoutResbody(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_9

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    move-result-object v3

    iget v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const-string v5, "post"

    :try_start_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->GET_URL:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->sendHttpMsg(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "ReportManager"

    const-string v2, "send post data success"

    :goto_2
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_7

    :cond_9
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "ReportManager"

    const-string v2, "send post data fail"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_14

    :goto_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_7

    :cond_a
    if-nez v6, :cond_14

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->reportLog()Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->GET_URL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ReportManager"

    invoke-virtual {v0, v5, v4}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->debug(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "send get data="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "ReportManager"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->GET_URL:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    if-nez v4, :cond_c

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "num"

    invoke-virtual {v4, v5}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_c

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    goto :goto_4

    :cond_c
    move v9, v10

    :goto_4
    iget-wide v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dbKey:J

    cmp-long v4, v4, v7

    if-ltz v4, :cond_f

    sget-object v4, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBSyncObj:Ljava/lang/Object;

    monitor-enter v4

    :try_start_9
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v5

    if-eqz v5, :cond_e

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    if-eqz v6, :cond_d

    const-string v6, "ReportManager"

    :try_start_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :cond_d
    :try_start_b
    iget-wide v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->dbKey:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/xiaomi/greendao/AbstractDao;->deleteByKey(Ljava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :catchall_3
    :cond_e
    :try_start_c
    monitor-exit v4

    goto :goto_5

    :catchall_4
    move-exception v0

    monitor-exit v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    throw v0

    :cond_f
    :goto_5
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    move-result-object v3

    iget v4, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->GET_URL:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "get"

    invoke-virtual {v3, v4, v6, v5, v9}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->startSendHttpMsg(ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/reportsdk/io/NetworkUtils;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_10

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "send get data : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ReportManager"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    :try_start_d
    const-string v0, "200"

    invoke-static {v0, v15}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    if-eqz v0, :cond_13

    const-string v0, "ReportManager"

    :try_start_e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_11
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "SSL handshake timed out"

    invoke-virtual {v15, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "Failed to connect to"

    invoke-virtual {v15, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "java.net.UnknownHostException"

    invoke-virtual {v15, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_12
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    const-string v2, "get"

    :try_start_f
    iget-object v3, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v10}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    :cond_13
    :goto_6
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    move-result-object v11

    iget v12, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->num:I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    const-string v13, "get"

    :try_start_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->GET_URL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->param:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    move/from16 v16, v9

    invoke-virtual/range {v11 .. v16}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->sendHttpMsg(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_14

    goto/16 :goto_3

    :cond_14
    :goto_7
    return-void
.end method

.method public setMid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->mid:Ljava/lang/String;

    return-void
.end method

.method public setUid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->uid:Ljava/lang/String;

    return-void
.end method
