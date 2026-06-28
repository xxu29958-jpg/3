.class Lcn/thinkingdata/thirdparty/IronSourceSyncData$1;
.super Ljava/lang/Object;
.source "IronSourceSyncData.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/thinkingdata/thirdparty/IronSourceSyncData;->syncThirdPartyData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/thinkingdata/thirdparty/IronSourceSyncData;


# direct methods
.method constructor <init>(Lcn/thinkingdata/thirdparty/IronSourceSyncData;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcn/thinkingdata/thirdparty/IronSourceSyncData$1;->this$0:Lcn/thinkingdata/thirdparty/IronSourceSyncData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string p1, "onImpressionSuccess"

    .line 43
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    array-length p1, p3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 46
    :try_start_0
    aget-object p1, p3, p2

    const-string p3, "com.ironsource.mediationsdk.impressionData.ImpressionData"

    .line 47
    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    const-string v0, "getAllData"

    new-array v1, p2, [Ljava/lang/Class;

    .line 49
    invoke-virtual {p3, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    new-array v0, p2, [Ljava/lang/Object;

    .line 50
    invoke-virtual {p3, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 51
    instance-of p3, p1, Lorg/json/JSONObject;

    if-eqz p3, :cond_0

    .line 52
    check-cast p1, Lorg/json/JSONObject;

    .line 53
    iget-object p3, p0, Lcn/thinkingdata/thirdparty/IronSourceSyncData$1;->this$0:Lcn/thinkingdata/thirdparty/IronSourceSyncData;

    invoke-static {p3}, Lcn/thinkingdata/thirdparty/IronSourceSyncData;->access$000(Lcn/thinkingdata/thirdparty/IronSourceSyncData;)Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 54
    iget-object p3, p0, Lcn/thinkingdata/thirdparty/IronSourceSyncData$1;->this$0:Lcn/thinkingdata/thirdparty/IronSourceSyncData;

    invoke-static {p3}, Lcn/thinkingdata/thirdparty/IronSourceSyncData;->access$000(Lcn/thinkingdata/thirdparty/IronSourceSyncData;)Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    move-result-object p3

    const-string v0, "ta_ironSource_callback"

    invoke-virtual {p3, v0, p1}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->track(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    :catch_0
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
