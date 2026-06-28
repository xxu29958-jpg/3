.class Lcn/thinkingdata/thirdparty/AdjustSyncData$1;
.super Ljava/lang/Object;
.source "AdjustSyncData.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/thinkingdata/thirdparty/AdjustSyncData;->syncUserOperation(Ljava/lang/Object;Ljava/lang/Class;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/thinkingdata/thirdparty/AdjustSyncData;


# direct methods
.method constructor <init>(Lcn/thinkingdata/thirdparty/AdjustSyncData;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData$1;->this$0:Lcn/thinkingdata/thirdparty/AdjustSyncData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string p1, "onGoogleAdIdRead"

    .line 78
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

    .line 80
    aget-object p1, p3, p2

    .line 81
    instance-of p3, p1, Ljava/lang/String;

    if-eqz p3, :cond_0

    .line 82
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "GAID"

    .line 83
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p3, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 84
    iget-object p1, p0, Lcn/thinkingdata/thirdparty/AdjustSyncData$1;->this$0:Lcn/thinkingdata/thirdparty/AdjustSyncData;

    invoke-static {p1}, Lcn/thinkingdata/thirdparty/AdjustSyncData;->access$000(Lcn/thinkingdata/thirdparty/AdjustSyncData;)Lcn/thinkingdata/android/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcn/thinkingdata/android/ThinkingAnalyticsSDK;->user_set(Lorg/json/JSONObject;)V

    .line 87
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
