.class public Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;
.super Ljava/lang/Object;


# static fields
.field private static OAID:Ljava/lang/String; = ""

.field private static canReadOaid:Z

.field private static final oaidLock:Ljava/util/concurrent/CountDownLatch;

.field private static sHasInitialize:Z

.field private static sOneTrack:Lcom/xiaomi/onetrack/OneTrack;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->oaidLock:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getCommonParam()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "timestamp"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/robust/utils/DeviceUtils;->getCurrentDate()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "androidApi"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "osVersion"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/robust/utils/DeviceUtils;->getOSVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "oaid"

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->OAID:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "deviceName"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/robust/utils/DeviceUtils;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static getOAID()Ljava/lang/String;
    .locals 5

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->canReadOaid:Z

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->OAID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->oaidLock:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->OAID:Ljava/lang/String;

    return-object v0
.end method

.method public static init(Landroid/content/Context;Z)V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sOneTrack:Lcom/xiaomi/onetrack/OneTrack;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sput-boolean p1, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->canReadOaid:Z

    new-instance p1, Lcom/xiaomi/onetrack/Configuration$Builder;

    invoke-direct {p1}, Lcom/xiaomi/onetrack/Configuration$Builder;-><init>()V

    const-string v0, "31000000842"

    invoke-virtual {p1, v0}, Lcom/xiaomi/onetrack/Configuration$Builder;->setAppId(Ljava/lang/String;)Lcom/xiaomi/onetrack/Configuration$Builder;

    move-result-object p1

    sget-object v0, Lcom/xiaomi/onetrack/OneTrack$Mode;->SDK:Lcom/xiaomi/onetrack/OneTrack$Mode;

    invoke-virtual {p1, v0}, Lcom/xiaomi/onetrack/Configuration$Builder;->setMode(Lcom/xiaomi/onetrack/OneTrack$Mode;)Lcom/xiaomi/onetrack/Configuration$Builder;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/xiaomi/onetrack/Configuration$Builder;->setUseCustomPrivacyPolicy(Z)Lcom/xiaomi/onetrack/Configuration$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/onetrack/Configuration$Builder;->build()Lcom/xiaomi/onetrack/Configuration;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/xiaomi/onetrack/OneTrack;->createInstance(Landroid/content/Context;Lcom/xiaomi/onetrack/Configuration;)Lcom/xiaomi/onetrack/OneTrack;

    move-result-object p1

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sOneTrack:Lcom/xiaomi/onetrack/OneTrack;

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/xiaomi/onetrack/OneTrack;->setDebugMode(Z)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sOneTrack:Lcom/xiaomi/onetrack/OneTrack;

    invoke-virtual {p1, v0}, Lcom/xiaomi/onetrack/OneTrack;->setCustomPrivacyPolicyAccepted(Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->getInstance()Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    move-result-object p1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$init$0(Landroid/content/Context;)V
    .locals 1

    :try_start_0
    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->canReadOaid:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sOneTrack:Lcom/xiaomi/onetrack/OneTrack;

    invoke-virtual {v0, p0}, Lcom/xiaomi/onetrack/OneTrack;->getOAID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->OAID:Ljava/lang/String;

    :cond_0
    sget-object p0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->oaidLock:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    sget-object p0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sOneTrack:Lcom/xiaomi/onetrack/OneTrack;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->getCommonParam()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/onetrack/OneTrack;->setCommonProperty(Ljava/util/Map;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sHasInitialize:Z
    :try_end_0
    .catch Lcom/xiaomi/onetrack/OnMainThreadException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static recordEvent(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V
    .locals 2

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sHasInitialize:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "num"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "patch_id"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "appId"

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getAppId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "versionCode"

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getVersionCode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->recordEvent(Ljava/util/Map;)V

    return-void
.end method

.method private static recordEvent(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sHasInitialize:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->sOneTrack:Lcom/xiaomi/onetrack/OneTrack;

    const-string v1, "EVENT_PATCH"

    invoke-virtual {v0, v1, p0}, Lcom/xiaomi/onetrack/OneTrack;->track(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
