.class public Lcn/thinkingdata/thirdparty/FirebaseSyncData;
.super Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;
.source "FirebaseSyncData.java"


# instance fields
.field private final mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;


# direct methods
.method public constructor <init>(Lcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p2}, Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;-><init>(Ljava/lang/String;)V

    .line 25
    iput-object p1, p0, Lcn/thinkingdata/thirdparty/FirebaseSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    return-void
.end method


# virtual methods
.method public syncThirdPartyData()V
    .locals 8

    const-string v0, "\u5f00\u59cb\u540c\u6b65Firebase\u6570\u636e"

    const-string v1, "ThinkingAnalytics.SyncData"

    .line 30
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    const-string v0, "com.google.firebase.analytics.FirebaseAnalytics"

    .line 32
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 33
    iget-object v2, p0, Lcn/thinkingdata/thirdparty/FirebaseSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    if-eqz v2, :cond_0

    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mConfig"

    .line 35
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 36
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 37
    iget-object v4, p0, Lcn/thinkingdata/thirdparty/FirebaseSyncData;->mThinkingSdk:Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 39
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "mContext"

    .line 40
    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 41
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 42
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 43
    instance-of v4, v2, Landroid/content/Context;

    if-eqz v4, :cond_0

    const-string v4, "getInstance"

    new-array v5, v3, [Ljava/lang/Class;

    .line 44
    const-class v6, Landroid/content/Context;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    .line 45
    check-cast v2, Landroid/content/Context;

    aput-object v2, v5, v7

    const/4 v2, 0x0

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "setUserId"

    new-array v5, v3, [Ljava/lang/Class;

    .line 46
    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v7

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    .line 47
    iget-object v4, p0, Lcn/thinkingdata/thirdparty/FirebaseSyncData;->distinctId:Ljava/lang/String;

    aput-object v4, v3, v7

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Firebase\u6570\u636e\u540c\u6b65\u6210\u529f"

    .line 48
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Firebase\u6570\u636e\u540c\u6b65\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/thinkingdata/android/utils/TDLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
