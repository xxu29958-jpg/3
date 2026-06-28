.class public Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;
.super Ljava/lang/Object;


# static fields
.field private static final TAG:Ljava/lang/String; = "DataCollectFactory"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field private static volatile hasInit:Z = false

.field private static mContext:Landroid/content/Context; = null

.field private static sActionOperatorPay:Ljava/lang/String; = null

.field private static sAppId:Ljava/lang/String; = null

.field private static volatile sClient:Ljava/lang/String; = ""

.field private static sSdKVersionCodeInt:I

.field private static sSdkJarVersion:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sClient:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x44c

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->logMonitorTag(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return-void
.end method

.method public static getOaid()Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/xiaomi/onetrack/OnMainThreadException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x443

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p4}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object p2, v2, v5

    const/4 v6, 0x3

    aput-object p3, v2, v6

    const/4 v7, 0x4

    aput-object v0, v2, v7

    const/4 v0, 0x5

    aput-object p5, v2, v0

    move v8, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v1, v1, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v1, v3

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v8

    aput-object v3, v1, v5

    aput-object v3, v1, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v1, v7

    aput-object v3, v1, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x442

    move-object v7, v1

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->mContext:Landroid/content/Context;

    sput-object p2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sClient:Ljava/lang/String;

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sAppId:Ljava/lang/String;

    sput-object p3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sSdkJarVersion:Ljava/lang/String;

    sput p4, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sSdKVersionCodeInt:I

    sput-object p5, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sActionOperatorPay:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->oneTrackNotInited()Z

    return-void
.end method

.method private static logMonitorTag(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x44b

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->eventType:Ljava/lang/String;

    iget v4, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->num:I

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->b()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->f()Ljava/lang/String;

    move-result-object v6

    const-string v3, "mioauthjar"

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->eventType:Ljava/lang/String;

    const-string v0, "EVENT_PAY"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "pay"

    goto :goto_0

    :cond_1
    const-string p0, "login"

    :goto_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->b()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;->p()Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, ""

    invoke-virtual {v0, v2, v1, p0}, Lcom/xiaomi/gamecenter/sdk/log/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static oneTrackNotInited()Z
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x444

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    sget-boolean v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->hasInit:Z

    if-eqz v1, :cond_1

    return v0

    :cond_1
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->mContext:Landroid/content/Context;

    const/4 v2, 0x1

    if-nez v1, :cond_2

    return v2

    :cond_2
    const-class v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;

    monitor-enter v1

    :try_start_0
    sget-boolean v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->hasInit:Z

    if-nez v3, :cond_3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sAppId:Ljava/lang/String;

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sClient:Ljava/lang/String;

    sget-object v7, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sSdkJarVersion:Ljava/lang/String;

    sget v8, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sSdKVersionCodeInt:I

    sget-object v9, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->sActionOperatorPay:Ljava/lang/String;

    invoke-static/range {v4 .. v9}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v3, "msaoaidsec"

    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :try_start_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->addCommonProperty(Landroid/content/Context;)V

    sput-boolean v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->hasInit:Z

    :cond_3
    monitor-exit v1

    return v0

    :catchall_1
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public static trackClick(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x447

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;-><init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static trackLive()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x44a

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$4;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x449

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;-><init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static trackPV(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x448

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$2;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$2;-><init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static updateFuid(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x445

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->updateFuid(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->setFuid(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static updateTrackId(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x446

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->updateTrackId(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->ChangeIndex(Ljava/lang/String;)Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method
