.class public Lcn/thinkingdata/thirdparty/IronSourceSyncData;
.super Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;
.source "IronSourceSyncData.java"


# instance fields
.field private final mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;


# direct methods
.method public constructor <init>(Lcn/thinkingdata/android/ThinkingAnalyticsSDK;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;-><init>()V

    .line 24
    iput-object p1, p0, Lcn/thinkingdata/thirdparty/IronSourceSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    return-void
.end method

.method static synthetic access$000(Lcn/thinkingdata/thirdparty/IronSourceSyncData;)Lcn/thinkingdata/android/ThinkingAnalyticsSDK;
    .locals 0

    .line 19
    iget-object p0, p0, Lcn/thinkingdata/thirdparty/IronSourceSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    return-object p0
.end method

.method private checkHasAddListener()Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.ironsource.mediationsdk.IronsourceObjectPublisherDataHolder"

    .line 78
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    .line 80
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 81
    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getImpressionDataListeners"

    new-array v4, v0, [Ljava/lang/Class;

    .line 83
    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v0, [Ljava/lang/Object;

    .line 84
    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 85
    instance-of v2, v1, Ljava/util/HashSet;

    if-eqz v2, :cond_1

    .line 86
    check-cast v1, Ljava/util/HashSet;

    .line 87
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 89
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "$Proxy"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_1
    return v0
.end method


# virtual methods
.method public syncThirdPartyData()V
    .locals 7

    const-string v0, "\u5f00\u59cb\u540c\u6b65IronSource\u6570\u636e"

    const-string v1, "ThinkingAnalytics.SyncData"

    .line 29
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    invoke-direct {p0}, Lcn/thinkingdata/thirdparty/IronSourceSyncData;->checkHasAddListener()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "IronSource\u6570\u636e\u5df2\u540c\u6b65\uff0c\u65e0\u9700\u91cd\u590d\u8c03\u7528"

    .line 31
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    const-string v0, "com.ironsource.mediationsdk.IronSource"

    .line 35
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "com.ironsource.mediationsdk.impressionData.ImpressionDataListener"

    .line 36
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "addImpressionDataListener"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    .line 38
    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 40
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    new-array v4, v4, [Ljava/lang/Class;

    aput-object v2, v4, v6

    new-instance v2, Lcn/thinkingdata/thirdparty/IronSourceSyncData$1;

    invoke-direct {v2, p0}, Lcn/thinkingdata/thirdparty/IronSourceSyncData$1;-><init>(Lcn/thinkingdata/thirdparty/IronSourceSyncData;)V

    invoke-static {v0, v4, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    .line 64
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "IronSource\u6570\u636e\u540c\u6b65\u6210\u529f"

    .line 65
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IronSource\u6570\u636e\u540c\u6b65\u5f02\u5e38:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
