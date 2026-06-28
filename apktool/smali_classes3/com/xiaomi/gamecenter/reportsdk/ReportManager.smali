.class public Lcom/xiaomi/gamecenter/reportsdk/ReportManager;
.super Ljava/lang/Object;


# static fields
.field public static DELAY_LOOP_TIME:J = 0xea60L

.field public static GET_URL:Ljava/lang/String; = "http://127.0.0.1"

.field public static final GET_URL_TEST:Ljava/lang/String; = "http://127.0.0.1"

.field public static final MAX_REPORT_COUNT:I = 0xa

.field public static final METHOD_GET:I = 0x0

.field public static final METHOD_POST:I = 0x1

.field public static MSG_FORCE_SEND_REPORT:I = 0x30

.field public static final POST_URL:Ljava/lang/String; = "http://127.0.0.1"

.field public static final REPORT_VERSION:Ljava/lang/String; = "report_sdk_1.0.1"

.field public static SYNCUPLOADAC:[Ljava/lang/String; = null

.field public static final TAG:Ljava/lang/String; = "ReportManager"

.field public static isCTAluseable:Z

.field public static final mDBSyncObj:Ljava/lang/Object;

.field public static mInstance:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;


# instance fields
.field public ctx:Landroid/content/Context;

.field public deviceInfoProvider:Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;

.field public isDebugging:Z

.field public mDBObserver:Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;

.field public mHandler:Landroid/os/Handler;

.field public mReportLog:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;

.field public mReportThread:Landroid/os/HandlerThread;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBSyncObj:Ljava/lang/Object;

    const-string v0, "xmsdk"

    const-string v1, "xm_client"

    const-string v2, "bid522"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->SYNCUPLOADAC:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->ctx:Landroid/content/Context;

    :try_start_0
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "gamecenter_report"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mReportThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$1;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mReportThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$1;-><init>(Lcom/xiaomi/gamecenter/reportsdk/ReportManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->init(Landroid/content/Context;)V

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;

    invoke-direct {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBObserver:Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;

    const-string v1, "report.log"

    invoke-direct {v0, p1, v1}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mReportLog:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;

    return-void
.end method

.method public static Init(Landroid/content/Context;)V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    :cond_0
    return-void
.end method

.method public static Init(Landroid/content/Context;ZLcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;)V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    iput-object p2, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->deviceInfoProvider:Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->triggerDbObserverChange(Z)V

    :cond_0
    return-void
.end method

.method public static synthetic access$000()I
    .locals 1

    sget v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    return v0
.end method

.method public static synthetic access$100(Lcom/xiaomi/gamecenter/reportsdk/ReportManager;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->triggerDbObserverChange(Z)V

    return-void
.end method

.method public static getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    return-object v0
.end method

.method private report_string_post(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "uid"

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object v2

    iget-object v2, v2, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "os"

    :try_start_1
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object v2

    iget-object v2, v2, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->os:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "app_version"

    :try_start_2
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object v2

    iget-object v2, v2, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->version_name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const-string v2, "content"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    iget-boolean p1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "report_string_post"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static spiltReportToJson(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "content"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private triggerDbObserverChange(Z)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBObserver:Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;->onChange(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public checkTime()V
    .locals 4

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    sget-wide v2, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->DELAY_LOOP_TIME:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_1
    return-void
.end method

.method public forceSendReport()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1
    return-void
.end method

.method public getDeviceInfoProvider()Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->deviceInfoProvider:Lcom/xiaomi/gamecenter/reportsdk/DeviceInfoProvider;

    return-object v0
.end method

.method public isDebug()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    return v0
.end method

.method public isSyncUpload(Ljava/lang/String;)Z
    .locals 5

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->SYNCUPLOADAC:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public postReport(Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->report_string_post(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    invoke-direct {v0, p1, v3, v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;-><init>(Ljava/lang/String;IJ)V

    const-string p1, "_rr_"

    invoke-static {p1, v0, v3}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->AppendTask(Ljava/lang/String;Ljava/lang/Runnable;I)V

    return-void
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBObserver:Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBObserver:Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;

    :cond_0
    return-void
.end method

.method public reportLog()Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mReportLog:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;

    return-object v0
.end method

.method public saveReport(Lcom/xiaomi/gamecenter/reportsdk/Report;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/Report;->getParamsToJSON(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "post"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    return-void
.end method

.method public saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J
    .locals 6

    const-string v0, "save data:"

    const-wide/16 v1, -0x1

    :try_start_0
    new-instance v3, Lcom/xiaomi/gamecenter/reportsdk/db/ReportData;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportUtils;->encryptUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v5, p1, v4}, Lcom/xiaomi/gamecenter/reportsdk/db/ReportData;-><init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v4, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBSyncObj:Ljava/lang/Object;

    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/xiaomi/greendao/AbstractDao;->insert(Ljava/lang/Object;)J

    move-result-wide v1

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-boolean v3, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v3, :cond_0

    const-string v3, "ReportManager"

    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "<<>>"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mDBObserver:Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/ReportDBObserver;->onChange(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_1
    return-wide v1

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-wide v1
.end method

.method public sendReport(Lcom/xiaomi/gamecenter/reportsdk/Report;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/Report;->getType()Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "type="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ReportManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/Report;->getClient()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->VIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_3

    const-string v0, "track"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/Report;->getParamsToJSON(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "post"

    invoke-virtual {p0, v0, p1, v3}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    return-void

    :cond_3
    :goto_0
    sget-boolean v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isCTAluseable:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/Report;->getParamsToString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "get"

    invoke-virtual {p0, v0, p1, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    return-void

    :cond_4
    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v2}, Lcom/xiaomi/gamecenter/reportsdk/Report;->getParamsToString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-wide/16 v4, -0x1

    invoke-direct {v0, p1, v1, v4, v5}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;-><init>(Ljava/lang/String;IJ)V

    const-string p1, "_rr_"

    invoke-static {p1, v0, v3}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->AppendTask(Ljava/lang/String;Ljava/lang/Runnable;I)V

    return-void
.end method

.method public declared-synchronized sendReport(Lcom/xiaomi/gamecenter/reportsdk/ReportType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;)V
    .locals 7

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isSyncUpload(Ljava/lang/String;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_4

    sget-boolean p2, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isCTAluseable:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p2, :cond_0

    :try_start_1
    invoke-interface {p6, p5}, Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;->createReportData(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "get"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p1, p3}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    move-object v2, p0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto :goto_4

    :cond_0
    :try_start_2
    sget-object p2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->JARCRASH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ne p1, p2, :cond_1

    :try_start_3
    invoke-interface {p6, p5}, Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;->createReportData(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toJson()Ljava/lang/String;

    move-result-object p1

    const-string p2, "post"

    invoke-virtual {p0, p2, p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->forceSendReport()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_1
    :try_start_4
    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v2, p0

    move v6, p3

    move-object v5, p4

    move-object v4, p5

    move-object v3, p6

    :try_start_5
    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;-><init>(Lcom/xiaomi/gamecenter/reportsdk/ReportManager;Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;Ljava/lang/String;Ljava/lang/String;I)V

    if-eq v6, v0, :cond_3

    const/16 p1, 0x102e

    if-eq v6, p1, :cond_3

    const/16 p1, 0x14

    if-ne v6, p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v1}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->AppendTask(Ljava/lang/Runnable;)V

    goto :goto_2

    :cond_3
    :goto_1
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportThreadPool;->executeHighPriority(Ljava/lang/Runnable;)V

    goto :goto_2

    :cond_4
    move-object v2, p0

    move-object v4, p5

    move-object v3, p6

    invoke-interface {v3, v4}, Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;->createReportData(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toJson()Ljava/lang/String;

    move-result-object p1

    const-string p2, "post"

    invoke-virtual {p0, p2, p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_2
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    move-object v2, p0

    :goto_3
    move-object p1, v0

    :goto_4
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p1

    :catchall_2
    move-exception v0

    goto :goto_3
.end method

.method public sendReport(Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;)V
    .locals 13

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->getType()Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    const-string v2, "ReportManager"

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "type="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->getAc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isSyncUpload(Ljava/lang/String;)Z

    move-result v1

    const-string v3, "post"

    const/4 v4, 0x1

    if-eqz v1, :cond_7

    sget-boolean v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isCTAluseable:Z

    const/4 v5, 0x0

    const-string v6, "get"

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v6, p1, v5}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    return-void

    :cond_2
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->JARCRASH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toJson()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1, v4}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->forceSendReport()V

    return-void

    :cond_3
    instance-of v0, p1, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;

    if-eqz v0, :cond_4

    move-object v0, p1

    check-cast v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;

    if-eqz v0, :cond_4

    :try_start_0
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->getNum()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_4
    const/4 v0, -0x1

    :goto_0
    move v10, v0

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendReport: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v6, v0, v5}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    move-result-wide v11

    const-wide/16 v0, 0x0

    cmp-long v0, v11, v0

    if-gez v0, :cond_6

    :goto_1
    return-void

    :cond_6
    new-instance v7, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;-><init>(Ljava/lang/String;IIJ)V

    const-string p1, "_rr_"

    invoke-static {p1, v7, v4}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;->AppendTask(Ljava/lang/String;Ljava/lang/Runnable;I)V

    return-void

    :cond_7
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toJson()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1, v4}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    return-void
.end method

.method public setCTAUseable(Z)V
    .locals 0

    sput-boolean p1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isCTAluseable:Z

    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    if-eqz p1, :cond_0

    const-string p1, "http://127.0.0.1"

    sput-object p1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->GET_URL:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public stopCheck()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->mHandler:Landroid/os/Handler;

    sget v1, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->MSG_FORCE_SEND_REPORT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public syncReport()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->triggerDbObserverChange(Z)V

    return-void
.end method
