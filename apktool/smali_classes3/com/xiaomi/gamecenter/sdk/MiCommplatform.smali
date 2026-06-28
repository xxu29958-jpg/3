.class public final Lcom/xiaomi/gamecenter/sdk/MiCommplatform;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;
    }
.end annotation


# static fields
.field private static final APPID_ERROR:I = 0x4

.field private static final EXIT_CHECK:I = 0x6

.field static IS_LOGGED_IN:Z = false

.field static LOGIN_BY_JAR:Z = false

.field public static MainHandler:Landroid/os/Handler; = null

.field private static final NO_NETWORK:I = 0x5

.field private static final SERVICE_ERROR_APP_INFO_NULL:I = 0x2

.field private static final SERVICE_ERROR_FAIL:I = 0x3

.field private static final SERVICE_ERROR_NET_ERROR:I = 0x1

.field public static final TAG:Ljava/lang/String;

.field private static accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

.field public static appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field private static crashNotice:Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

.field public static foregroundActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static sApplication:Landroid/content/Context;

.field private static sCheckApplicationTrace:Z

.field private static sCheckSDKElements:Z

.field private static volatile sInstance:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

.field private static sLastClickTime:J

.field private static sOnLoginProcessListener:Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

.field public static final serviceLock:Ljava/lang/Object;


# instance fields
.field private dispatchedAgreementResult:Z

.field private initLatch:Ljava/util/concurrent/CountDownLatch;

.field public volatile lastLoginStep:I

.field public lastLoginTime:J

.field private lifeCycleCallback:Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;

.field private mRepeatTouchReported:Z

.field public mTouch:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".MiCommplatform"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->serviceLock:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->LOGIN_BY_JAR:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sCheckSDKElements:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sLastClickTime:J

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sCheckApplicationTrace:Z

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$1;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginTime:J

    iput-boolean p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mRepeatTouchReported:Z

    iput-boolean p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->dispatchedAgreementResult:Z

    new-instance p2, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {p2, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->initLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-static {p3}, Lcom/xiaomi/gamecenter/sdk/utils/i;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;

    const-string p3, "start init"

    invoke-static {p3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    sput-object p3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/e;->a()Lcom/xiaomi/gamecenter/sdk/utils/e;

    move-result-object p3

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-virtual {p3, v1}, Lcom/xiaomi/gamecenter/sdk/utils/e;->a(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->initActivityLifeCycle()V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->initServiceClient()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/b;->a()Lcom/xiaomi/gamecenter/sdk/b;

    move-result-object p3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/xiaomi/gamecenter/sdk/b;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Landroid/content/Context;)V

    new-instance p3, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-direct {p3, v1}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;-><init>(Landroid/content/Context;)V

    sput-object p3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    sget-object p3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$10;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$10;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V

    const-string v2, "SDK_MI_SP_3.4.7"

    invoke-static {p3, v2, v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Landroid/content/Context;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;)Z

    :try_start_0
    sget-object p3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {p3}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->init(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p3

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Image.init error:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    if-eqz p2, :cond_0

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;->onMiSplashEnd()V

    const/4 p3, 0x0

    invoke-interface {p2, p3, v0}, Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;->finishInitProcess(Ljava/util/List;I)V

    :cond_0
    const-string p2, "init end"

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V

    const-string p2, "checksdkvc"

    const-string p3, "sdk vc:SDK_MI_SP_3.4.7_12864,build time:20251030214516,commitidc0da35f8cd33162a988b8178aeea014ac117d2c1"

    invoke-static {p2, p3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->acceptedAcceptUserPrivacy(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->onUserAgreed(Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method static Init(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p2, :cond_trpatch_xiaomi_init_done

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;->onMiSplashEnd()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;->finishInitProcess(Ljava/util/List;I)V

    :cond_trpatch_xiaomi_init_done
    return-void

    const-class v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sInstance:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    if-nez v1, :cond_0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-direct {v1, p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;-><init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sInstance:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;->onMiSplashEnd()V

    const/4 p0, 0x0

    const/4 p1, -0x1

    invoke-interface {p2, p0, p1}, Lcom/xiaomi/gamecenter/sdk/OnInitProcessListener;->finishInitProcess(Ljava/util/List;I)V

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private acceptedAcceptUserPrivacy(Landroid/content/Context;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xa9

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const-string v0, "mioauth_sp"

    invoke-virtual {p1, v0, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "acceptedAcceptUserPrivacy"

    invoke-interface {p1, v0, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method static synthetic access$000()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100()Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->crashNotice:Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->initLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$1100(Landroid/app/Activity;Ljava/lang/String;J)V
    .locals 9

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/app/Activity;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0xc0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->loginInternal(Landroid/app/Activity;Ljava/lang/String;J)V

    return-void
.end method

.method static synthetic access$1200(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xc1

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->startForceInterceptActivity(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/Class;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/Class;

    aput-object v0, v6, v5

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xb8

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->bring2Front(Landroid/content/Context;Ljava/lang/Class;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V

    return-void
.end method

.method static synthetic access$300(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xb9

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->checkSdkElements()V

    return-void
.end method

.method static synthetic access$400(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xba

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->initLoggerInfo()V

    return-void
.end method

.method static synthetic access$500(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    aput-object v0, v6, v2

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v5

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xbb

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->reqSdkInit(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    return-void
.end method

.method static synthetic access$600()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xbc

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->reportLive()V

    return-void
.end method

.method static synthetic access$700(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xbd

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->checkFaultNotice(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    return-void
.end method

.method static synthetic access$800(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    aput-object v0, v6, v2

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xbe

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->initMessageListener(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$900(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    aput-object v0, v6, v2

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v5

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xbf

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->initAchievement(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    return-void
.end method

.method private beforeLoginCheck(Landroid/app/Activity;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/app/Activity;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x91

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    iput v8, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginTime:J

    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->dispatchedAgreementResult:Z

    if-nez v1, :cond_1

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->showUserAgreementDialog(Landroid/app/Activity;)V

    return v8

    :cond_1
    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/g;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v1, "network not enabled"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x925

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "network not enabled trackNum error:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/DialogUtils;->a(Landroid/app/Activity;)V

    return v8

    :cond_2
    return v0
.end method

.method private static bring2Front(Landroid/content/Context;Ljava/lang/Class;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/Class;

    aput-object v0, v6, v5

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xab

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p1, "crashNotice"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/high16 p1, 0x400000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private checkFaultNotice(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x87

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/BaseUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$15;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$15;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private checkSdkElements()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x85

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sCheckSDKElements:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$14;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$14;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static checkServiceVersion()Z
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x9c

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
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/Client;->c(Landroid/content/Context;)I

    move-result v1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/PluginVersionCode;->a()I

    move-result v2

    if-lt v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private createMiAppInfo(Landroid/content/Context;)V
    .locals 10

    const-string v1, "createMiAppInfo error:"

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v7, v9

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x84

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v0, "AndroidManifest.xml\u4e2d\nmiGameAppId\u548cmiGameAppKey\u5fc5\u987b\u52a0\u4e0a\u524d\u7f00mi_,\u4f8b\u5982\n        <meta-data\n            android:name=\"miGameAppId\"\n            android:value=\"mi_288xxxxxxxxxxxxxxxx\" />"

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0x80

    invoke-virtual {v0, p1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_5

    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v0, :cond_5

    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v3, "miGameAppId"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v3, "miGameAppKey"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    const-string v3, "mi_"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;-><init>()V

    sput-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2, v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAppId(Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAppKey(Ljava/lang/String;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    const-string v0, "SDK_MI_SP_3.4.7"

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setSdkVerName(Ljava/lang/String;)V

    :try_start_1
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    iget-object v2, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setGameVerName(Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v0, v2, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {p1}, Landroid/support/v4/app/Person$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/pm/PackageInfo;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setGameVerCode(Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    iget p1, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void

    :cond_2
    throw v2

    :cond_3
    throw v2

    :cond_4
    throw v2

    :cond_5
    throw v2
.end method

.method private static exitCheck()Z
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xa0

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
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sLastClickTime:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0xbb8

    cmp-long v3, v3, v5

    if-lez v3, :cond_2

    sput-wide v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sLastClickTime:J

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    if-eqz v1, :cond_1

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1
    return v0

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public static finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p1, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v3

    const-class v1, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x94

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sOnLoginProcessListener:Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0, p1}, Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;->finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sOnLoginProcessListener:Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    return-void

    :cond_1
    sget-object p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string p1, "finishLoginProcess interrupt cause of sOnLoginProcessListener is null"

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    return-object v0
.end method

.method static getConfigFromServer()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x7f

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->checkServiceVersion()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->SERVICE:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a(Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->openAppForInit()V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->LOCAL:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a(Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/pay/PaySDK;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->h:Ljava/util/List;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->h:Ljava/util/List;

    const-string v1, "ALIPAY"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->h:Ljava/util/List;

    const-string v1, "WXWAP"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sInstance:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    return-object v0
.end method

.method public static getSdkVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "SDK_MI_SP_3.4.7"

    return-object v0
.end method

.method private initAchievement(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v6, v8

    const-class v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v2, v6, v9

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xad

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v2, "initAchievement initAchievement"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const-string v2, "com.xiaomi.gamecenter.sdk.achievement.MiAchievement"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "init"

    new-array v4, v0, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v8

    const-class v5, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v5, v4, v9

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v8

    aput-object p2, v0, v9

    const/4 p1, 0x0

    invoke-virtual {v2, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "initAchievement success"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initAchievement error:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private initActivityLifeCycle()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x80

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a(Landroid/content/Context;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$11;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$11;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lifeCycleCallback:Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lifeCycleCallback:Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a(Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;)V

    return-void
.end method

.method private initLoggerInfo()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x82

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a(Landroid/content/Context;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    move-result-object v0

    const-string v1, "SDK_MI_SP_3.4.7"

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->b(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    move-result-object v0

    const-string v1, "MIO_MI_SP"

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->c(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-void
.end method

.method private initMessageListener(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xa2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$5;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$5;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;)V

    return-void
.end method

.method private initServiceClient()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x81

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$12;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$12;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ServiceClient;->a(Lcom/xiaomi/gamecenter/sdk/ServiceClient$Client;)V

    return-void
.end method

.method private static invokeApplication()Landroid/app/Application;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;,
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Landroid/app/Application;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x86

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, Landroid/app/Application;

    return-object v0

    :cond_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "currentApplication"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static isIsLoggedIn()Z
    .locals 1

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    return v0
.end method

.method static isSdkServiceExist(Landroid/content/Context;)Z
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xa1

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$miFaceDetect$4(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object v0, v2, v4

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

    aput-object v1, v7, v3

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0xb3

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p0, p1}, Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;->finishProcess(I)V

    return-void
.end method

.method private static loginInternal(Landroid/app/Activity;Ljava/lang/String;J)V
    .locals 9

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/app/Activity;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x93

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    const/4 v1, 0x4

    iput v1, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->LOGIN_BY_JAR:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6e38\u620f\u670d\u52a1\u5b58\u5728_start_version="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/Client;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->SERVICE:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    invoke-virtual {v1, v2}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a(Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;)V

    const-string v1, "openAppForInit_start"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->openAppForInit()V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v1, "\u6e38\u620f\u670d\u52a1\u4e0d\u5b58\u5728_start"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->LOCAL:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a(Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/pay/PaySDK;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->i:Ljava/util/List;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->i:Ljava/util/List;

    const-string v1, "QQ"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->i:Ljava/util/List;

    const-string v1, "MI"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    const/4 v1, 0x5

    iput v1, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a()Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    move-result-object v2

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/entry/LoginType;->LOGIN:Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    move-object v3, p0

    move-object v5, p1

    move-wide v6, p2

    invoke-virtual/range {v2 .. v7}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    return-void
.end method

.method private loginStepCheck(Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;)Z
    .locals 9

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v3, Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    aput-object v3, v7, v0

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x90

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v4, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v4, :cond_0

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    iget v2, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    const/4 v4, -0x1

    if-eq v2, v4, :cond_4

    iget v2, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    const/16 v4, 0xb

    if-ne v2, v4, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->e()Z

    move-result v2

    if-eqz v2, :cond_1

    move v0, v1

    :cond_1
    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "last_login_not_finished lastLoginStep is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "| lastLoginTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginTime:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v2, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mRepeatTouchReported:Z

    if-nez v2, :cond_3

    iput-boolean v1, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mRepeatTouchReported:Z

    :try_start_0
    new-instance v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    if-eqz v0, :cond_2

    const/16 v0, 0x927

    goto :goto_0

    :cond_2
    const/16 v0, 0x928

    :goto_0
    invoke-virtual {v2, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    iget v2, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    iget-wide v4, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginTime:J

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->extra(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "last_login_not_finished trackNum error:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    const/16 v0, -0x4656

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;->finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    return v1

    :cond_4
    return v0
.end method

.method private static openApp(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x95

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$17;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$17;-><init>(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private static openAppForInit()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x88

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/Client;->c(Landroid/content/Context;)I

    move-result v0

    const v1, 0xa83e

    if-ge v0, v1, :cond_2

    :goto_0
    return-void

    :cond_2
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->openApp(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "openAppForInit error:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private postRefreshService()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xa4

    move-object v2, p0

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

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$7;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$7;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private reportFaceDetectNum(I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0xb1

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    const-string v0, "EVENT_PAY"

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return-void
.end method

.method private static reportKeyPath(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p0, Ljava/lang/String;

    aput-object p0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x9e

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0xffb

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p0

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return-void
.end method

.method private static reportLive()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x7d

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x7e4

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackLive()V

    const-string v0, "SDK_MI_SP_3.4.7_20251030214516_c0da35f8cd33162a988b8178aeea014ac117d2c1"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->reportKeyPath(Ljava/lang/String;)V

    return-void
.end method

.method private reqSdkInit(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xa3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda0;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private setAcceptedAcceptUserPrivacy(Landroid/content/Context;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xaa

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "mioauth_sp"

    invoke-virtual {p1, v1, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "acceptedAcceptUserPrivacy"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private setAchievementFuid(Ljava/lang/Long;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Long;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xae

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v2, "setAchievementFuid start"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const-string v2, "com.xiaomi.gamecenter.sdk.achievement.MiAchievementManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getInstance"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {v3, v4, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "fuid"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, v3, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string p1, "setAchievementFuid success"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setAchievementFuid error:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setCheckSDKElements(Z)V
    .locals 0

    sput-boolean p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sCheckSDKElements:Z

    return-void
.end method

.method private static setFloatOnTop()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->b:Z

    return-void
.end method

.method public static setNeedCheckPayment(Z)V
    .locals 0

    sput-boolean p0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->a:Z

    return-void
.end method

.method static setsCheckApplicationTrace(Z)V
    .locals 0

    sput-boolean p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sCheckApplicationTrace:Z

    return-void
.end method

.method private static showCrashDialog(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xa5

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$8;

    invoke-direct {v0, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$8;-><init>(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showUserAgreementDialog(Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x92

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$16;

    invoke-direct {v0, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$16;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static startForceInterceptActivity(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xa6

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/ui/ForceInterceptActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "crashNotice"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public checkBonus(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/RewardListener;)Z
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/RewardListener;

    aput-object v0, v6, v9

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x9f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_3

    if-nez p2, :cond_1

    goto/16 :goto_0

    :cond_1
    const-string v3, "com.xiaomi.gamecenter.launcher_from"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v4, 0x802

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v3

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    const/16 v3, 0x807

    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, v0, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    if-nez p1, :cond_2

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return v8

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$4;

    invoke-direct {v4, p0, v1, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$4;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Ljava/lang/String;Landroid/content/pm/PackageInfo;Lcom/xiaomi/gamecenter/sdk/RewardListener;)V

    invoke-interface {v0, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return v9

    :catch_0
    move-exception v0

    move-object p1, v0

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x805

    invoke-virtual {p2, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkBonus error:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    :cond_3
    :goto_0
    return v8

    :cond_4
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p2, 0x806

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Your activity is not entry activity"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public checkUserChanged(Landroid/app/Activity;I)Z
    .locals 11

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 v10, 0x1

    aput-object v0, v2, v10

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v7, v9

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v10

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x9b

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const/16 v0, -0x33

    if-ne p2, v0, :cond_1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->d(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$2;

    invoke-direct {p2, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$2;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/app/Activity;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return v10

    :cond_1
    return v9
.end method

.method public disableOaidCollection(Landroid/content/Context;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/Context;

    aput-object p1, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8c

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/Client;->a(Z)V

    invoke-static {v0}, Lcom/xiaomi/onetrack/OneTrack;->setGlobalBasicModeEnable(Z)V

    return-void
.end method

.method public disableSensorCollection(Landroid/content/Context;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/Context;

    aput-object p1, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/Client;->b(Z)V

    return-void
.end method

.method public enableOaidCollection(Landroid/content/Context;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/Context;

    aput-object p1, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/Client;->a(Z)V

    invoke-static {v8}, Lcom/xiaomi/onetrack/OneTrack;->setGlobalBasicModeEnable(Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->b()V

    return-void
.end method

.method public enableSensorCollection(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/content/Context;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/Client;->b(Z)V

    return-void
.end method

.method public generateCpOrderId()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x99

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getMD5([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getAccountAdapter()Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    return-object v0
.end method

.method getFuidFromService()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0xa7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/Client;->c(Landroid/content/Context;)I

    move-result v0

    const v2, 0x7ef40

    if-le v0, v2, :cond_1

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Z)I

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b(Z)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object v0

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->getFuid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getFuidFromService error"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getFuidFromService "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method getMD5([B)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, [B

    aput-object v0, v6, v8

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x9a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    if-eqz p1, :cond_4

    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->update([B)V

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    :goto_0
    array-length v1, v0

    if-ge v8, v1, :cond_3

    aget-byte v1, v0, v8

    if-gez v1, :cond_1

    add-int/lit16 v1, v1, 0x100

    :cond_1
    const/16 v2, 0x19

    if-ge v1, v2, :cond_2

    const-string v2, "0"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x5

    const/16 v1, 0x1e

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getMD5 error:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMiAccountInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    const/4 v4, 0x0

    const/16 v5, 0x89

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMiAppInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    return-object v0
.end method

.method getMilinkAccountProps()Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    const/4 v4, 0x0

    const/16 v5, 0xa8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    return-object v0

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/Client;->c(Landroid/content/Context;)I

    move-result v0

    const v2, 0x900b0

    if-lt v0, v2, :cond_1

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Z)I

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b(Z)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object v0

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->getMilinkProps(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getMilinkProps error:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getMilinkProps "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    return-object v1
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "3040700"

    return-object v0
.end method

.method synthetic lambda$miFaceDetect$5$com-xiaomi-gamecenter-sdk-MiCommplatform(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;)V
    .locals 12

    .line 0
    const-string v1, "\u4eba\u8138\u8bc6\u522b\u6d41\u7a0b\u7ed3\u675f\uff0c\u8fd4\u56de\u7801 "

    const-string v2, "\u4eba\u8138\u8bc6\u522b\u8c03\u7528\u53d1\u751f\u5f02\u5e38 Exception = "

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v0, [Ljava/lang/Class;

    const-class v6, Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

    aput-object v6, v8, v4

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0xb2

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v3

    iget-boolean v3, v3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    return-void

    :cond_0
    const/16 v3, 0x1388

    invoke-direct {p0, v3}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->reportFaceDetectNum(I)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object v3

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const-string v7, "MiGameSDK_FaceDetect"

    invoke-virtual {v3, v5, v7, v6}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x1389

    const/16 v5, 0xfaa

    :try_start_0
    const-string v6, "\u5f00\u59cb\u8c03\u7528\u4eba\u8138\u8bc6\u522b\u80fd\u529b"

    invoke-static {v7, v6}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ServiceClient;->a()J

    move-result-wide v8

    const-wide/32 v10, 0x864700

    cmp-long v6, v8, v10

    if-gez v6, :cond_1

    const-string v0, "\u4eba\u8138\u8bc6\u522b\u80fd\u529b\u8c03\u7528\u5931\u8d25\uff1a\u6e38\u620f\u670d\u52a1\u7248\u672c\u8fc7\u4f4e\u6216\u672a\u5b89\u88c5"

    invoke-static {v7, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v5, 0xfa6

    goto :goto_0

    :cond_1
    const-wide/32 v10, 0x971364

    cmp-long v6, v8, v10

    if-lez v6, :cond_2

    const-wide/32 v10, 0x989680

    cmp-long v6, v8, v10

    if-gez v6, :cond_2

    const-string v0, "\u4eba\u8138\u8bc6\u522b\u80fd\u529b\u8c03\u7528\u5931\u8d25\uff1a\u6e38\u620f\u670d\u52a1\u7248\u672c\u4e0d\u652f\u6301"

    invoke-static {v7, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v5, 0xfac

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b(Z)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->faceDetect()I

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "\u4eba\u8138\u8bc6\u522b\u80fd\u529b\u8c03\u7528\u5931\u8d25\uff1a\u6e38\u620f\u670d\u52a1\u8fde\u63a5\u5f02\u5e38"

    invoke-static {v7, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    move v5, v0

    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1, v5}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;-><init>(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;I)V

    :goto_1
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object p1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v7}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->reportFaceDetectNum(I)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x138a

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->reportFaceDetectNum(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1, v5}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;-><init>(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;I)V

    goto :goto_1

    :goto_2
    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;

    invoke-direct {v2, p1, v5}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;-><init>(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object p1

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v7}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->reportFaceDetectNum(I)V

    throw v0
.end method

.method synthetic lambda$miLogin$0$com-xiaomi-gamecenter-sdk-MiCommplatform(Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V
    .locals 10

    .line 0
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v9, 0x1

    aput-object v0, v2, v9

    const/4 v0, 0x2

    aput-object p3, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    aput-object v1, v7, v3

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v9

    const-class v1, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0xb7

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "finishLoginProcess code:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x929

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->trackId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a()Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->c(Z)V

    if-nez p2, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->e()Ljava/lang/Long;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setAchievementFuid(Ljava/lang/Long;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a()Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->b()V

    :cond_1
    if-eqz p1, :cond_2

    invoke-interface {p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;->finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    :cond_2
    const/4 p1, -0x1

    iput p1, v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    return-void
.end method

.method synthetic lambda$miLogin$1$com-xiaomi-gamecenter-sdk-MiCommplatform()V
    .locals 8

    .line 0
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xb6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->a(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->postRefreshService()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$reqSdkInit$2$com-xiaomi-gamecenter-sdk-MiCommplatform(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 8

    .line 0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xb5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->a(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->postRefreshService()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$reqSdkInit$3$com-xiaomi-gamecenter-sdk-MiCommplatform(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Landroid/content/Context;)V
    .locals 11

    .line 0
    const-string v0, "\u9700\u8981\u5f3a\u62e6\u622a"

    const-string v1, "reqSdkInit rsp : "

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v10, 0x1

    aput-object p2, v3, v10

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    const-class v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v2, v8, v4

    const-class v2, Landroid/content/Context;

    aput-object v2, v8, v10

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0xb4

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    goto/16 :goto_0

    :cond_0
    :try_start_0
    new-instance v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-direct {v2, p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;-><init>(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/protocol/ReqSdkInit;

    invoke-direct {v3, p2, v2}, Lcom/xiaomi/gamecenter/sdk/protocol/ReqSdkInit;-><init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/protocol/ReqSdkInit;->a()Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_0

    :cond_1
    new-instance v3, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult;

    invoke-direct {v3, v2}, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult;-><init>(Lorg/json/JSONObject;)V

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult;->a()I

    move-result v1

    const/16 v5, 0xc8

    if-ne v1, v5, :cond_4

    invoke-static {v2, p1}, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->a(Lorg/json/JSONObject;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object p1

    const-string p2, "dispalyToolBar"

    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b(Ljava/lang/String;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->postRefreshService()V

    :cond_2
    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult;->l()Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;->a()I

    move-result p2

    if-ne p2, v10, :cond_3

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->crashNotice:Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x1040

    invoke-virtual {p2, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->foregroundActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->foregroundActivity:Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_3

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->foregroundActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->showCrashDialog(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult$CrashNotice;)V

    :cond_3
    const-string p1, "reqSdkInit rsp"

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    return-void

    :cond_4
    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/protocol/result/SdkInitResult;->a()I

    move-result p1

    const/16 v0, 0x60d

    if-ne p1, v0, :cond_5

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    if-eqz p1, :cond_5

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$6;

    invoke-direct {v0, p0, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$6;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_0
    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "reqSdkInit error:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public miAppExit(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnExitListner;)V
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/OnExitListner;

    aput-object v0, v6, v9

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x9d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/utils/i;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/OnExitListner;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->accountAdapter:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    const/4 v1, 0x0

    const/16 v3, 0x2711

    if-nez v0, :cond_2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->exitCheck()Z

    move-result p1

    if-eqz p1, :cond_4

    sput-boolean v8, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->g()V

    invoke-interface {p2, v3}, Lcom/xiaomi/gamecenter/sdk/OnExitListner;->onExit(I)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->k()V

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->exitCheck()Z

    move-result p1

    if-eqz p1, :cond_4

    sput-boolean v8, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    :cond_3
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->g()V

    invoke-interface {p2, v3}, Lcom/xiaomi/gamecenter/sdk/OnExitListner;->onExit(I)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->k()V

    :cond_4
    :goto_0
    return-void

    :cond_5
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    if-eqz v0, :cond_6

    const/16 p1, -0x4656

    invoke-interface {p2, p1}, Lcom/xiaomi/gamecenter/sdk/OnExitListner;->onExit(I)V

    return-void

    :cond_6
    iput-boolean v9, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnExitListner;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public miFaceDetect(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xb0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda4;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public miLogin(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;)V
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    aput-object v0, v6, v9

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/Client;->p:Z

    if-nez v0, :cond_1

    sput-boolean v9, Lcom/xiaomi/gamecenter/sdk/Client;->p:Z

    invoke-static {v8}, Lcom/xiaomi/onetrack/OneTrack;->setGlobalBasicModeEnable(Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->b()V

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a()Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    :try_start_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x926

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/DialogUtils;->a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;)V

    return-void

    :cond_2
    invoke-direct {p0, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->loginStepCheck(Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;)Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_0
    return-void

    :cond_3
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda2;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/BaseUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda3;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    const-string p2, "login"

    invoke-static {v0, p2}, Lcom/xiaomi/gamecenter/sdk/utils/i;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    sput-object p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sOnLoginProcessListener:Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miLoginAsync(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method miLoginAsync(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v2, 0x1

    aput-object p2, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v8

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v1, "start_login"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Landroid/app/Activity;)V

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->beforeLoginCheck(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-boolean v8, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mRepeatTouchReported:Z

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/app/Activity;Ljava/lang/String;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public miReportOrder(Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xac

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$9;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$9;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public miReportRoleInfo(Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;Lcom/xiaomi/gamecenter/sdk/OnReportListener;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xaf

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x910

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;->isValid()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "miReportRoleInfo_roleInfo_invalid_roleInfo:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x911

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    const/16 p1, -0x7b

    invoke-interface {p2, p1}, Lcom/xiaomi/gamecenter/sdk/OnReportListener;->onFailure(I)V

    return-void

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getMiAccountInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sApplication:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/g;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v0, "miReportRoleInfo_network_not_enabled"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x913

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    const/16 p1, -0x79

    invoke-interface {p2, p1}, Lcom/xiaomi/gamecenter/sdk/OnReportListener;->onFailure(I)V

    return-void

    :cond_4
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;-><init>(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/utils/i;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v2, "miReportRoleInfo_upload_by_Jar"

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a()Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    move-result-object v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a(Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;Lcom/xiaomi/gamecenter/sdk/OnReportListener;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    return-void

    :cond_5
    :goto_1
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v0, "miReportRoleInfo_No_Account_Info"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x912

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    const/16 p1, -0x78

    invoke-interface {p2, p1}, Lcom/xiaomi/gamecenter/sdk/OnReportListener;->onFailure(I)V

    return-void
.end method

.method public miUniPay(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;)I
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object p3, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    aput-object v0, v6, v5

    const-class v0, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x96

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miUniPay(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public miUniPay(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;Ljava/lang/String;Ljava/lang/String;)I
    .locals 10

    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    const/4 v2, 0x2

    aput-object p3, v1, v2

    const/4 v3, 0x3

    aput-object p4, v1, v3

    const/4 p4, 0x4

    aput-object p5, v1, p4

    move p5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    aput-object v4, v6, v8

    const-class v4, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    aput-object v4, v6, v9

    const-class v4, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    aput-object v4, v6, v2

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, p5

    aput-object v2, v6, p4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x97

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p4

    iget-boolean p5, p4, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p5, :cond_0

    iget-object p1, p4, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    const-string p4, "pay"

    invoke-static {p3, p4}, Lcom/xiaomi/gamecenter/sdk/utils/i;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    sget-object p4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string p5, "start_pay"

    invoke-static {p4, p5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/g;->b(Landroid/content/Context;)Z

    move-result p5

    if-nez p5, :cond_2

    const-string p1, "network not enabled"

    invoke-static {p4, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1
    const/16 p1, -0x4653

    invoke-interface {p3, p1}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V

    return v8

    :cond_2
    iget-boolean p5, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    if-eqz p5, :cond_3

    const-string p1, "last pay not finished"

    invoke-static {p4, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, -0x4656

    invoke-interface {p3, p1}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V

    const/4 p1, -0x1

    return p1

    :cond_3
    iput-boolean v9, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    sget-object p4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {p1, p2, p3, p4}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    return v8
.end method

.method public onUserAgreed(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x83

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->dispatchedAgreementResult:Z

    if-eqz v1, :cond_1

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v0, "dispatchedAgreementResult = true"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v3, "call onUserAgreed"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->dispatchedAgreementResult:Z

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->createMiAppInfo(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/g;->a(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setAcceptedAcceptUserPrivacy(Landroid/content/Context;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public queryOrderStatus(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/pay/QueryOrderCallback;)V
    .locals 9

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v2, 0x1

    aput-object p2, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/pay/QueryOrderCallback;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x98

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "\u67e5\u8be2\u8ba2\u5355\u53f7\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-static {p1, p2, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/pay/QueryOrderStatusTask;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p1, p2}, Lcom/xiaomi/gamecenter/sdk/pay/QueryOrderStatusTask;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/pay/QueryOrderCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendToastMsg()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setTouch(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    return-void
.end method
