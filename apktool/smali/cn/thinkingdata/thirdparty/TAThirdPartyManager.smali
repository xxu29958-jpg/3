.class public Lcn/thinkingdata/thirdparty/TAThirdPartyManager;
.super Ljava/lang/Object;
.source "TAThirdPartyManager.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;)V
    .locals 2

    and-int/lit8 v0, p0, 0x1

    const/4 v1, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    .line 26
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    and-int/lit8 v0, p0, 0x2

    if-lez v0, :cond_1

    const/4 v0, 0x2

    .line 29
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    and-int/lit8 v0, p0, 0x4

    if-lez v0, :cond_2

    const/4 v0, 0x4

    .line 32
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    and-int/lit8 v0, p0, 0x8

    if-lez v0, :cond_3

    const/16 v0, 0x8

    .line 35
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    and-int/lit8 v0, p0, 0x10

    if-lez v0, :cond_4

    const/16 v0, 0x10

    .line 38
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    and-int/lit8 v0, p0, 0x20

    if-lez v0, :cond_5

    const/16 v0, 0x20

    .line 41
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5
    and-int/lit8 v0, p0, 0x40

    if-lez v0, :cond_6

    const/16 v0, 0x40

    .line 44
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_6
    and-int/lit16 v0, p0, 0x80

    if-lez v0, :cond_7

    const/16 v0, 0x80

    .line 47
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_7
    and-int/lit16 v0, p0, 0x100

    if-lez v0, :cond_8

    const/16 v0, 0x100

    .line 50
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_8
    const/16 v0, 0x400

    and-int/2addr p0, v0

    if-lez p0, :cond_9

    .line 53
    invoke-static {v0, p1, p2, v1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_9
    return-void
.end method

.method public static enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 64
    invoke-static {p0, p1, p2, p3}, Lcn/thinkingdata/thirdparty/TAThirdPartyFactory;->create(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)Lcn/thinkingdata/thirdparty/ISyncThirdPartyData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 66
    invoke-interface {p0}, Lcn/thinkingdata/thirdparty/ISyncThirdPartyData;->syncThirdPartyData()V

    :cond_0
    return-void
.end method
