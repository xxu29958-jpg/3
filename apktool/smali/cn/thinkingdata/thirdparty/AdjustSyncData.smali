.class public Lcn/thinkingdata/thirdparty/AdjustSyncData;
.super Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;
.source "AdjustSyncData.java"


# instance fields
.field private final mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcn/thinkingdata/android/ThinkingAnalyticsSDK;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    iput-object p3, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    return-void
.end method

.method static synthetic access$000(Lcn/thinkingdata/thirdparty/AdjustSyncData;)Lcn/thinkingdata/android/ThinkingAnalyticsSDK;
    .locals 0

    .line 26
    iget-object p0, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    return-object p0
.end method

.method private syncUserOperation(Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 71
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_0

    :try_start_0
    const-string v0, "com.adjust.sdk.OnDeviceIdsRead"

    .line 73
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getGoogleAdId"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    .line 74
    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    aput-object v0, v3, v4

    invoke-virtual {p2, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 75
    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    new-array v3, v4, [Ljava/lang/Class;

    aput-object v0, v3, v5

    new-instance v0, Lcn/thinkingdata/thirdparty/AdjustSyncData$1;

    invoke-direct {v0, p0}, Lcn/thinkingdata/thirdparty/AdjustSyncData$1;-><init>(Lcn/thinkingdata/thirdparty/AdjustSyncData;)V

    invoke-static {p2, v3, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/Object;

    .line 90
    check-cast p1, Landroid/content/Context;

    aput-object p1, v0, v5

    aput-object p2, v0, v4

    const/4 p1, 0x0

    invoke-virtual {v1, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 92
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Adjust\u83b7\u53d6GoogleAdId\u5931\u8d25:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ThinkingAnalytics.SyncData"

    invoke-static {p2, p1}, Lcn/thinkingdata/android/utils/TDLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public syncThirdPartyData()V
    .locals 9

    const-string v0, "\u5f00\u59cb\u540c\u6b65Adjust\u6570\u636e"

    const-string v1, "ThinkingAnalytics.SyncData"

    .line 37
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    const-string v0, "com.adjust.sdk.Adjust"

    .line 39
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "addSessionCallbackParameter"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    .line 40
    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-class v5, Ljava/lang/String;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    .line 41
    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    const-string v5, "ta_distinct_id"

    aput-object v5, v4, v6

    .line 43
    iget-object v5, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->distinctId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v8, ""

    if-nez v5, :cond_0

    move-object v5, v8

    goto :goto_0

    :cond_0
    :try_start_1
    iget-object v5, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->distinctId:Ljava/lang/String;

    :goto_0
    aput-object v5, v4, v7

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ta_account_id"

    aput-object v4, v3, v6

    .line 45
    iget-object v4, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->accountId:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    iget-object v8, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->accountId:Ljava/lang/String;

    :goto_1
    aput-object v8, v3, v7

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    iget-object v2, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    if-eqz v2, :cond_2

    .line 47
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mConfig"

    .line 48
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 49
    invoke-virtual {v2, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 50
    iget-object v3, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 52
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "mContext"

    .line 53
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 54
    invoke-virtual {v3, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 55
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 56
    invoke-direct {p0, v2, v0}, Lcn/thinkingdata/thirdparty/AdjustSyncData;->syncUserOperation(Ljava/lang/Object;Ljava/lang/Class;)V

    :cond_2
    const-string v0, "Adjust\u6570\u636e\u540c\u6b65\u6210\u529f"

    .line 59
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Adjust\u6570\u636e\u540c\u6b65\u5f02\u5e38:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method
