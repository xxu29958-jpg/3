.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;,
        Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "antiInfo"

.field private static final b:Ljava/lang/String; = "id"

.field private static final c:Ljava/lang/String; = "fuid"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field private static final d:Ljava/lang/String; = "openId"

.field private static final e:Ljava/lang/String; = "openSession"

.field private static final f:Ljava/lang/String; = "unionId"

.field private static final g:Ljava/lang/String; = "packageName"

.field private static final h:Ljava/lang/String; = "time"

.field private static final i:Ljava/lang/String; = "nano_time"

.field private static final j:Ljava/lang/String; = "uTime"

.field private static final k:Ljava/lang/String; = "start_time"

.field private static final l:Ljava/lang/String; = "id=?"

.field private static final m:Ljava/lang/String; = "id=?"

.field private static final o:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;


# instance fields
.field private n:Ljava/text/SimpleDateFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->o:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->n:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;JJ)J
    .locals 10

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    new-instance v1, Ljava/lang/Long;

    invoke-direct {v1, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v5, 0x1

    aput-object v0, v3, v5

    const/4 v0, 0x2

    aput-object v1, v3, v0

    move v1, v5

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    const-class v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v2, v8, v4

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v8, v1

    aput-object v2, v8, v0

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x1f8

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "last record   : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->n:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v5

    invoke-direct {v2, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MiAntiSDK"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "now time      : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->n:Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p2, p3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "last nanoTime      : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "now nanoTime      : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e()J

    move-result-wide v2

    sub-long/2addr p4, v2

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v2

    sub-long v2, p2, v2

    sub-long/2addr v2, p4

    sub-long/2addr p2, v2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p4, "fixed now time: "

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p4, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->n:Ljava/text/SimpleDateFormat;

    new-instance p5, Ljava/util/Date;

    invoke-direct {p5, p2, p3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p4, p5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-wide p2
.end method

.method private a(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;
    .locals 19

    move-object/from16 v7, p4

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object p3, v1, v4

    const/4 v5, 0x3

    aput-object v7, v1, v5

    move v6, v2

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v0, v0, [Ljava/lang/Class;

    const-class v8, Landroid/database/sqlite/SQLiteDatabase;

    aput-object v8, v0, v6

    const-class v6, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    aput-object v6, v0, v3

    const-class v3, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    aput-object v3, v0, v4

    const-class v3, Ljava/lang/String;

    aput-object v3, v0, v5

    const-class v6, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;

    const/4 v3, 0x0

    const/16 v4, 0x1f5

    move-object v5, v0

    move-object v0, v1

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;

    return-object v0

    :cond_0
    const-string v0, "|"

    const-string v2, "start_time"

    const-string v3, "uTime"

    const-string v4, "time"

    const-string v5, "nano_time"

    if-eqz p2, :cond_1

    :try_start_0
    const-string v8, "antiInfo"

    filled-new-array {v5, v4, v3, v2}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "id=?"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v14}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    :goto_0
    move-object v7, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    const/4 v6, 0x0

    goto/16 :goto_4

    :cond_1
    if-eqz p3, :cond_2

    const-string v8, "antiInfo"

    filled-new-array {v5, v4, v3, v2}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "id=?"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v14}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_6

    :try_start_1
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-lez v0, :cond_6

    const-wide/16 v8, 0x0

    move-wide v10, v8

    move-wide v12, v10

    move-wide v14, v12

    :goto_2
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v7, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    move-wide/from16 p1, v14

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    const-string v0, "MiAntiSDK"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v3

    const-string v3, "**** : "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->n:Ljava/text/SimpleDateFormat;

    move-wide/from16 p3, v12

    new-instance v12, Ljava/util/Date;

    invoke-direct {v12, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    cmp-long v0, v14, p3

    if-lez v0, :cond_3

    invoke-interface {v7, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    invoke-interface {v7, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    move-wide/from16 v17, v14

    move-wide v14, v12

    move-wide/from16 v12, v17

    goto :goto_3

    :cond_3
    move-wide/from16 v14, p1

    move-wide/from16 v12, p3

    :goto_3
    move-object/from16 v3, v16

    goto :goto_2

    :cond_4
    move-wide/from16 p3, v12

    move-wide/from16 p1, v14

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$1;)V

    invoke-virtual {v0, v8, v9}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->d(J)V

    invoke-virtual {v0, v10, v11}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->b(J)V

    move-wide/from16 v12, p3

    invoke-virtual {v0, v12, v13}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->c(J)V

    move-wide/from16 v14, p1

    iput-wide v14, v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->a:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v6, v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v6, v7

    :goto_4
    if-eqz v6, :cond_5

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_5
    throw v0

    :cond_6
    const/4 v2, 0x0

    move-object v6, v2

    :goto_5
    if-eqz v7, :cond_7

    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    :cond_7
    return-object v6
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->o:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    .locals 32

    move-object/from16 v7, p1

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    const-string v9, "lastDbRecord.getLocalNanoTime() : "

    const-string v10, "lastReport.getLocalNanoTime() : "

    const-string v14, "lastDbRecord.getServerTimeStamp() : "

    const-string v15, "lastReport.getServerTimeStamp() : "

    monitor-enter p0

    const/4 v0, 0x5

    :try_start_0
    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v7, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object v11, v1, v4

    const/4 v5, 0x3

    aput-object v12, v1, v5

    const/4 v6, 0x4

    aput-object v13, v1, v6

    move/from16 v16, v2

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v0, v0, [Ljava/lang/Class;

    const-class v17, Landroid/content/Context;

    aput-object v17, v0, v16

    const-class v17, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v17, v0, v3

    const-class v17, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    aput-object v17, v0, v4

    const-class v17, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    aput-object v17, v0, v5

    const-class v5, Ljava/lang/String;

    aput-object v5, v0, v6

    move v5, v6

    const-class v6, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move/from16 v17, v3

    const/4 v3, 0x0

    move/from16 v18, v4

    const/16 v4, 0x1f4

    move-object v5, v0

    move-object v0, v1

    move/from16 v8, v16

    move-object/from16 v1, p0

    :try_start_1
    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    monitor-exit p0

    return-object v0

    :cond_0
    :try_start_2
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const-wide/32 v19, 0xf4240

    div-long v5, v5, v19

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1

    sget-wide v19, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->f:J

    goto :goto_0

    :cond_1
    sget-wide v19, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->g:J

    :goto_0
    move-wide/from16 v22, v19

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    invoke-direct {v0, v13}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;-><init>(Ljava/lang/String;)V

    const/16 v2, 0xc8

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(I)V

    new-instance v8, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;

    invoke-direct {v8, v1, v7}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;Landroid/content/Context;)V

    invoke-virtual {v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    const-wide/16 v19, 0x0

    if-eqz v11, :cond_2

    invoke-virtual {v11}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v24
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move-wide/from16 v26, v24

    goto :goto_1

    :cond_2
    move-wide/from16 v26, v19

    :goto_1
    move/from16 v21, v2

    :try_start_3
    invoke-direct {v1, v7, v11, v12, v13}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->a(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_b

    if-eqz p2, :cond_8

    :try_start_4
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v24

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->d()J

    move-result-wide v28
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    cmp-long v24, v24, v28

    if-eqz v24, :cond_5

    :try_start_5
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e()J

    move-result-wide v24

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->e()J

    move-result-wide v28

    cmp-long v24, v24, v28

    if-nez v24, :cond_3

    goto/16 :goto_2

    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->f()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "MiAntiSDK"

    const-string v2, "\u4e0a\u6b21\u7684\u670d\u52a1\u5668\u8bf7\u6c42\u540e\uff0c\u6ca1\u6709\u5220\u9664\u672c\u5730\u8bb0\u5f55\uff01\uff01\uff01"

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "\u4e0a\u6b21\u7684\u670d\u52a1\u5668\u8bf7\u6c42\u540e\uff0c\u6ca1\u6709\u5220\u9664\u672c\u5730\u8bb0\u5f55\uff01\uff01\uff01"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    const-string v0, "MiAntiSDK"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->n:Ljava/text/SimpleDateFormat;

    new-instance v5, Ljava/util/Date;

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v11

    invoke-direct {v5, v11, v12}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MiAntiSDK"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->n:Ljava/text/SimpleDateFormat;

    new-instance v5, Ljava/util/Date;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->d()J

    move-result-wide v11

    invoke-direct {v5, v11, v12}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MiAntiSDK"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->e()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MiAntiSDK"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->e()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MiAntiSDK"

    const-string v2, "\u8fde\u7eed\u7684\u672c\u5730\u8bb0\u5f55\uff0c\u4f46\u662f\u65f6\u95f4\u5374\u4e0d\u8fde\u7eed\uff01\uff01\uff01"

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "\u8fde\u7eed\u7684\u672c\u5730\u8bb0\u5f55\uff0c\u4f46\u662f\u65f6\u95f4\u5374\u4e0d\u8fde\u7eed\uff01\uff01\uff01"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_5
    :goto_2
    :try_start_6
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e()J

    move-result-wide v9

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->e()J

    move-result-wide v14

    cmp-long v9, v9, v14

    if-nez v9, :cond_6

    move/from16 v9, v21

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;JJ)J

    move-result-wide v3

    goto :goto_3

    :cond_6
    move/from16 v9, v21

    :goto_3
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->c()J

    move-result-wide v14

    move-wide/from16 v9, v22

    cmp-long v1, v14, v9

    if-gez v1, :cond_7

    const-string v1, "MiAntiSDK"

    move-wide/from16 v22, v3

    const-string v3, "local db time append nanoMills \uff01\uff01\uff01"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->a:J

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e()J

    move-result-wide v3

    sub-long v3, v5, v3

    add-long v19, v14, v3

    move-wide/from16 v14, v19

    move-wide/from16 v3, v22

    move-wide/from16 v19, v1

    goto :goto_4

    :cond_7
    move-wide/from16 v22, v3

    :goto_4
    move-object/from16 v1, p0

    goto :goto_7

    :cond_8
    move-wide/from16 v9, v22

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->e()J

    move-result-wide v14
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    cmp-long v1, v5, v14

    if-lez v1, :cond_9

    move-object/from16 v1, p0

    :try_start_7
    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;JJ)J

    move-result-wide v3

    goto :goto_5

    :cond_9
    move-object/from16 v1, p0

    :goto_5
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->d()J

    move-result-wide v14

    invoke-virtual {v1, v3, v4, v14, v15}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->a(JJ)Z

    move-result v14

    if-eqz v14, :cond_a

    const-string v14, "MiAntiSDK"

    const-string v15, "same day \uff01\uff01\uff01"

    invoke-static {v14, v15}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v14, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->a:J

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->c()J

    move-result-wide v19

    move-wide/from16 v30, v19

    move-wide/from16 v19, v14

    move-wide/from16 v14, v30

    goto :goto_7

    :cond_a
    const-string v2, "MiAntiSDK"

    const-string v14, "day changed\uff01\uff01\uff01"

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object/from16 v1, p0

    goto/16 :goto_c

    :cond_b
    move-wide/from16 v9, v22

    if-nez p2, :cond_c

    const-string v2, "MiAntiSDK"

    const-string v14, "no local record"

    :goto_6
    invoke-static {v2, v14}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    move-wide/from16 v14, v19

    goto :goto_7

    :cond_c
    const-string v2, "MiAntiSDK"

    const-string v14, "append last report\uff01\uff01\uff01"

    invoke-static {v2, v14}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->c()J

    move-result-wide v19

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->c()J

    move-result-wide v14

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e()J

    move-result-wide v22

    sub-long v22, v5, v22

    add-long v14, v14, v22

    :goto_7
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    move-wide/from16 v22, v3

    const/16 v3, 0xb

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xc

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xd

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xe

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    sub-long v2, v22, v2

    sget-wide v24, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->e:J

    cmp-long v4, v2, v24

    move-wide/from16 v24, v2

    const/16 v2, 0x1771

    if-gez v4, :cond_d

    :goto_8
    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(I)V

    const/4 v2, 0x4

    :goto_9
    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b(I)V

    goto :goto_a

    :cond_d
    sget-wide v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->d:J

    cmp-long v3, v24, v3

    if-lez v3, :cond_e

    goto :goto_8

    :cond_e
    cmp-long v3, v14, v9

    if-ltz v3, :cond_f

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(I)V

    const/4 v2, 0x2

    goto :goto_9

    :cond_f
    sub-long v2, v9, v14

    invoke-virtual {v0, v2, v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(J)V

    :goto_a
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a()I

    move-result v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_10

    move-wide/from16 v16, v5

    move-wide v2, v9

    move-wide/from16 v20, v19

    move-wide/from16 v18, v22

    move-object v10, v7

    move-object v9, v8

    :try_start_8
    invoke-virtual/range {v9 .. v21}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->a(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;JJJJ)V

    move-wide/from16 v7, v18

    goto :goto_b

    :cond_10
    move-wide v2, v9

    move-object v10, v7

    move-object v9, v8

    move-wide/from16 v7, v22

    :goto_b
    move-wide/from16 v11, v26

    invoke-virtual {v0, v11, v12}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->f(J)V

    invoke-virtual {v0, v14, v15}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b(J)V

    invoke-virtual {v0, v7, v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->c(J)V

    invoke-virtual {v0, v5, v6}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d(J)V

    if-eqz p2, :cond_11

    move-object/from16 v8, p2

    invoke-virtual {v8, v2, v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e(J)V

    :cond_11
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(Z)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-eqz v10, :cond_12

    :try_start_9
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_12
    invoke-virtual {v9}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->close()V

    const-string v2, "MiAntiSDK"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " play time : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_d

    :catchall_2
    move-exception v0

    :goto_c
    move-object v10, v7

    move-object v9, v8

    :goto_d
    if-eqz v10, :cond_13

    :try_start_a
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_13
    invoke-virtual {v9}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->close()V

    throw v0

    :catchall_3
    move-exception v0

    move-object/from16 v1, p0

    :goto_e
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_e
.end method

.method a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object p3, v1, v4

    const/4 v5, 0x3

    aput-object p4, v1, v5

    move v6, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v0, v0, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v0, v2

    const-class v2, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    aput-object v2, v0, v6

    const-class v2, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    aput-object v2, v0, v4

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v5

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1f9

    move-object v2, p0

    move-object v6, v0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    :try_start_0
    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->b(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_1
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->close()V

    return-void

    :catchall_0
    move-exception v0

    move-object p2, v0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_2
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->close()V

    throw p2
.end method

.method a(JJ)Z
    .locals 10

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p1, p2}, Ljava/lang/Long;-><init>(J)V

    new-instance v1, Ljava/lang/Long;

    invoke-direct {v1, p3, p4}, Ljava/lang/Long;-><init>(J)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v4

    aput-object v1, v8, v0

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x1f7

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {p0, v0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->a(Ljava/util/Calendar;Ljava/util/Calendar;)Z

    move-result p1

    return p1
.end method

.method a(Ljava/util/Calendar;Ljava/util/Calendar;)Z
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/util/Calendar;

    aput-object v2, v6, v8

    aput-object v2, v6, v9

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1f6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p1, v9}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {p2, v9}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v1, v2, :cond_1

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ne v1, v0, :cond_1

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result p2

    if-ne p1, p2, :cond_1

    return v9

    :cond_1
    return v8
.end method

.method a(Landroid/content/Context;Ljava/lang/String;)[J
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v6, v8

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v9

    const-class v7, [J

    const/4 v4, 0x0

    const/16 v5, 0x1fa

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, [J

    return-object p1

    :cond_0
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k()Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    move-result-object v4

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v5

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->i()Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    move-result-object v5

    invoke-virtual {v1, p1, v4, v5, p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->a(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    const-wide/16 v4, 0x0

    move-wide v6, v4

    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "time"

    invoke-interface {v3, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {v3, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    const-string p2, "start_time"

    invoke-interface {v3, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {v3, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-string p2, "uTime"

    invoke-interface {v3, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {v3, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_2

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_3
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->close()V

    new-array p1, v0, [J

    aput-wide v4, p1, v8

    aput-wide v6, p1, v9

    return-object p1

    :catchall_0
    move-exception v0

    move-object p2, v0

    if-eqz v3, :cond_4

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_4
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_5
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$a;->close()V

    throw p2
.end method
