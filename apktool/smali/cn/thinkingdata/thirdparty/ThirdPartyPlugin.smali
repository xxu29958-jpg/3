.class public Lcn/thinkingdata/thirdparty/ThirdPartyPlugin;
.super Ljava/lang/Object;
.source "ThirdPartyPlugin.java"

# interfaces
.implements Lcn/thinkingdata/android/router/plugin/IPlugin;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMethodCall(Lcn/thinkingdata/android/router/plugin/MethodCall;)V
    .locals 5

    .line 25
    iget-object v0, p1, Lcn/thinkingdata/android/router/plugin/MethodCall;->method:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string v1, "enableThirdPartySharingWithParams"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "loginId"

    const-string v3, "instance"

    const-string v4, "type"

    if-nez v1, :cond_1

    const-string v1, "enableThirdPartySharing"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {p1, v4}, Lcn/thinkingdata/android/router/plugin/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 28
    invoke-virtual {p1, v3}, Lcn/thinkingdata/android/router/plugin/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    .line 29
    invoke-virtual {p1, v2}, Lcn/thinkingdata/android/router/plugin/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 30
    invoke-static {v0, v1, p1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;)V

    goto :goto_0

    .line 34
    :cond_1
    invoke-virtual {p1, v4}, Lcn/thinkingdata/android/router/plugin/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 35
    invoke-virtual {p1, v3}, Lcn/thinkingdata/android/router/plugin/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    .line 36
    invoke-virtual {p1, v2}, Lcn/thinkingdata/android/router/plugin/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "params"

    .line 37
    invoke-virtual {p1, v3}, Lcn/thinkingdata/android/router/plugin/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 38
    invoke-static {v0, v1, v2, p1}, Lcn/thinkingdata/thirdparty/TAThirdPartyManager;->enableThirdPartySharing(ILcn/thinkingdata/android/ThinkingAnalyticsSDK;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
