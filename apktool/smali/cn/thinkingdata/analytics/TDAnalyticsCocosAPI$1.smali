.class Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI$1;
.super Ljava/lang/Object;
.source "TDAnalyticsCocosAPI.java"

# interfaces
.implements Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$DynamicSuperPropertiesTracker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->setDynamicSuperProperties(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 491
    iput-object p1, p0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI$1;->val$appId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDynamicSuperProperties()Lorg/json/JSONObject;
    .locals 2

    .line 494
    iget-object v0, p0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI$1;->val$appId:Ljava/lang/String;

    invoke-static {v0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->getDynamicPropertiesJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 497
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 499
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 500
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v1
.end method
