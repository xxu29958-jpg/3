.class public Lcn/thinkingdata/thirdparty/TAThirdPartyFactory;
.super Ljava/lang/Object;
.source "TAThirdPartyFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)Lcn/thinkingdata/thirdparty/ISyncThirdPartyData;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    const/4 v0, 0x4

    if-eq p0, v0, :cond_8

    const/16 v0, 0x8

    if-eq p0, v0, :cond_7

    const/16 v0, 0x10

    if-eq p0, v0, :cond_6

    const/16 v0, 0x20

    if-eq p0, v0, :cond_5

    const/16 v0, 0x40

    if-eq p0, v0, :cond_4

    const/16 v0, 0x80

    if-eq p0, v0, :cond_3

    const/16 p2, 0x100

    if-eq p0, p2, :cond_2

    const/16 p2, 0x200

    if-eq p0, p2, :cond_1

    const/16 p2, 0x400

    if-eq p0, p2, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 53
    :cond_0
    new-instance p0, Lcn/thinkingdata/thirdparty/FirebaseSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcn/thinkingdata/thirdparty/FirebaseSyncData;-><init>(Lcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;)V

    goto :goto_0

    .line 50
    :cond_1
    new-instance p0, Lcn/thinkingdata/thirdparty/TAApplovinUserSyncData;

    invoke-direct {p0, p1, p3}, Lcn/thinkingdata/thirdparty/TAApplovinUserSyncData;-><init>(Lcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/Object;)V

    goto :goto_0

    .line 47
    :cond_2
    new-instance p0, Lcn/thinkingdata/thirdparty/TAApplovinImpressionSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/thinkingdata/thirdparty/TAApplovinImpressionSyncData;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 44
    :cond_3
    new-instance p0, Lcn/thinkingdata/thirdparty/TAKochavaSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcn/thinkingdata/thirdparty/TAKochavaSyncData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 41
    :cond_4
    new-instance p0, Lcn/thinkingdata/thirdparty/TradPlusSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/thinkingdata/thirdparty/TradPlusSyncData;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 38
    :cond_5
    new-instance p0, Lcn/thinkingdata/thirdparty/TrackingSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/thinkingdata/thirdparty/TrackingSyncData;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 35
    :cond_6
    new-instance p0, Lcn/thinkingdata/thirdparty/TopOnSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcn/thinkingdata/thirdparty/TopOnSyncData;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 32
    :cond_7
    new-instance p0, Lcn/thinkingdata/thirdparty/BranchSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcn/thinkingdata/thirdparty/BranchSyncData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 29
    :cond_8
    new-instance p0, Lcn/thinkingdata/thirdparty/AdjustSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3, p2, p1}, Lcn/thinkingdata/thirdparty/AdjustSyncData;-><init>(Ljava/lang/String;Ljava/lang/String;Lcn/thinkingdata/android/ThinkingAnalyticsSDK;)V

    goto :goto_0

    .line 26
    :cond_9
    new-instance p0, Lcn/thinkingdata/thirdparty/IronSourceSyncData;

    invoke-direct {p0, p1}, Lcn/thinkingdata/thirdparty/IronSourceSyncData;-><init>(Lcn/thinkingdata/android/ThinkingAnalyticsSDK;)V

    goto :goto_0

    .line 23
    :cond_a
    new-instance p0, Lcn/thinkingdata/thirdparty/AppsFlyerSyncData;

    invoke-virtual {p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcn/thinkingdata/thirdparty/AppsFlyerSyncData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-object p0
.end method
