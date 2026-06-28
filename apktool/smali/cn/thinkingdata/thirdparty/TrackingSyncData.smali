.class public Lcn/thinkingdata/thirdparty/TrackingSyncData;
.super Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;
.source "TrackingSyncData.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public syncThirdPartyData()V
    .locals 7

    const-string v0, "\u5f00\u59cb\u540c\u6b65\u70ed\u4e91\u6570\u636e"

    const-string v1, "ThinkingAnalytics.SyncData"

    .line 22
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    const-string v0, "com.reyun.tracking.sdk.Tracking"

    .line 24
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "setRegisterWithAccountID"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    .line 25
    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    .line 26
    iget-object v3, p0, Lcn/thinkingdata/thirdparty/TrackingSyncData;->distinctId:Ljava/lang/String;

    if-nez v3, :cond_0

    const-string v3, ""

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcn/thinkingdata/thirdparty/TrackingSyncData;->distinctId:Ljava/lang/String;

    :goto_0
    aput-object v3, v2, v6

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Tracking\u6570\u636e\u540c\u6b65\u6210\u529f"

    .line 27
    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 29
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Tracking\u6570\u636e\u540c\u6b65\u5f02\u5e38:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/thinkingdata/android/utils/TDLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
