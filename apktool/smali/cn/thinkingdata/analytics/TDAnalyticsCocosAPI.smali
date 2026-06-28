.class public Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;
.super Ljava/lang/Object;
.source "TDAnalyticsCocosAPI.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TDAnalytics"

.field static sAppIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static sInstances:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sAppIds:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calibrateTime(J)V
    .locals 0

    .line 428
    invoke-static {p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->calibrateTime(J)V

    return-void
.end method

.method public static calibrateTimeWithNtp(Ljava/lang/String;)V
    .locals 0

    .line 423
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->calibrateTimeWithNtp([Ljava/lang/String;)V

    return-void
.end method

.method public static clearSuperProperties(Ljava/lang/String;)V
    .locals 1

    .line 291
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 293
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->clearSuperProperties()V

    :cond_0
    return-void
.end method

.method public static createLightInstance(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 81
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->createLightInstance()Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    .line 82
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 83
    sget-object v1, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    invoke-interface {v1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;
    .locals 1

    .line 100
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 101
    sget-object v0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    sget-object v0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static currentToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 89
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sAppIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 91
    sget-object p0, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sAppIds:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public static enableAutoTrack(Ljava/lang/String;)V
    .locals 2

    .line 324
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 325
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_START:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_INSTALL:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_END:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_CRASH:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 329
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 331
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->enableAutoTrack(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public static enableAutoTrack(Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 2

    .line 348
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    and-int/lit8 v1, p1, 0x1

    if-lez v1, :cond_0

    .line 350
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_START:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    and-int/lit8 v1, p1, 0x2

    if-lez v1, :cond_1

    .line 354
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_END:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    and-int/lit8 v1, p1, 0x4

    if-lez v1, :cond_2

    .line 358
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_CRASH:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    and-int/lit8 p1, p1, 0x8

    if-lez p1, :cond_3

    .line 362
    sget-object p1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_INSTALL:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    :cond_3
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 366
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0, v0, p2}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->enableAutoTrack(Ljava/util/List;Lorg/json/JSONObject;)V

    :cond_4
    return-void
.end method

.method public static enableAutoTrack(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    .line 336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 337
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_START:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 338
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_INSTALL:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_END:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 340
    sget-object v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;->APP_CRASH:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$AutoTrackEventType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 341
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 342
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->enableAutoTrack(Ljava/util/List;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static enableThirdPartySharing(Lorg/json/JSONObject;ILjava/lang/String;)V
    .locals 1

    .line 478
    invoke-static {p2}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 480
    :try_start_0
    invoke-static {p2}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p2

    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->jsonObject2Map(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p2, p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->enableThirdPartySharing(ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 482
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public static enableTrackLog(Z)V
    .locals 0

    .line 394
    invoke-static {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->enableTrackLog(Z)V

    return-void
.end method

.method public static enableTracking(ZLjava/lang/String;)V
    .locals 1

    .line 387
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 389
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->enableTracking(Z)V

    :cond_0
    return-void
.end method

.method public static flush(Ljava/lang/String;)V
    .locals 1

    .line 372
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 374
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->flush()V

    :cond_0
    return-void
.end method

.method public static getDeviceId()Ljava/lang/String;
    .locals 2

    const-string v0, ""

    .line 379
    invoke-static {v0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 381
    invoke-static {v0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    invoke-virtual {v0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public static getDistinctId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 299
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 301
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->getDistinctId()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static native getDynamicPropertiesJson(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static getPresetProperties(Ljava/lang/String;)Lcn/thinkingdata/analytics/TDPresetProperties;
    .locals 1

    .line 316
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 318
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->getPresetProperties()Lcn/thinkingdata/analytics/TDPresetProperties;

    move-result-object p0

    return-object p0

    .line 320
    :cond_0
    new-instance p0, Lcn/thinkingdata/analytics/TDPresetProperties;

    invoke-direct {p0}, Lcn/thinkingdata/analytics/TDPresetProperties;-><init>()V

    return-object p0
.end method

.method public static getSuperProperties(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 308
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 310
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->getSuperProperties()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 312
    :cond_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method public static jsonArr2Map(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 447
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 449
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 450
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lorg/json/JSONObject;

    if-eqz v2, :cond_0

    .line 451
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v2}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->jsonObject2Map(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static jsonObject2Map(Lorg/json/JSONObject;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 459
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 460
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 462
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 463
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 464
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 465
    instance-of v4, v3, Lorg/json/JSONObject;

    if-eqz v4, :cond_0

    .line 466
    check-cast v3, Lorg/json/JSONObject;

    invoke-static {v3}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->jsonObject2Map(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 467
    :cond_0
    instance-of v4, v3, Lorg/json/JSONArray;

    if-eqz v4, :cond_1

    .line 468
    check-cast v3, Lorg/json/JSONArray;

    invoke-static {v3}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->jsonArr2Map(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 470
    :cond_1
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static login(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 189
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 191
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->login(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static logout(Ljava/lang/String;)V
    .locals 1

    .line 197
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 199
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->logout()V

    :cond_0
    return-void
.end method

.method public static optInTracking(Ljava/lang/String;)V
    .locals 1

    .line 414
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 416
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->optInTracking()V

    :cond_0
    return-void
.end method

.method public static optOutTracking(Ljava/lang/String;)V
    .locals 1

    .line 406
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 408
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->optOutTracking()V

    :cond_0
    return-void
.end method

.method public static optOutTrackingAndDeleteUser(Ljava/lang/String;)V
    .locals 1

    .line 399
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 401
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->optOutTrackingAndDeleteUser()V

    :cond_0
    return-void
.end method

.method public static setCustomerLibInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-static {p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->setCustomerLibInfo(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setDistinctId(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 205
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 207
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->identify(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setDynamicSuperProperties(Ljava/lang/String;)V
    .locals 2

    .line 489
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 491
    :try_start_0
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    new-instance v1, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI$1;

    invoke-direct {v1, p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI$1;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->setDynamicSuperPropertiesTracker(Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$DynamicSuperPropertiesTracker;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 506
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public static setSuperProperties(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 275
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 277
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->setSuperProperties(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static setTrackStatus(ILjava/lang/String;)V
    .locals 1

    .line 432
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_3

    if-nez p0, :cond_0

    .line 434
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    sget-object p1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;->PAUSE:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;

    invoke-virtual {p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->setTrackStatus(Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 436
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    sget-object p1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;->STOP:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;

    invoke-virtual {p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->setTrackStatus(Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    .line 438
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    sget-object p1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;->SAVE_ONLY:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;

    invoke-virtual {p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->setTrackStatus(Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-ne p0, v0, :cond_3

    .line 440
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    sget-object p1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;->NORMAL:Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;

    invoke-virtual {p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->setTrackStatus(Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK$TATrackStatus;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static sharedInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcn/thinkingdata/analytics/TDConfig;->getInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcn/thinkingdata/analytics/TDConfig;

    move-result-object p0

    .line 40
    invoke-static {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->sharedInstance(Lcn/thinkingdata/analytics/TDConfig;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    return-object p0
.end method

.method public static sharedInstance(Lcn/thinkingdata/analytics/TDConfig;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;
    .locals 3

    .line 44
    invoke-virtual {p0}, Lcn/thinkingdata/analytics/TDConfig;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/thinkingdata/analytics/TDConfig;->mToken:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcn/thinkingdata/analytics/TDConfig;->getName()Ljava/lang/String;

    move-result-object v0

    .line 45
    :goto_0
    sget-object v1, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    if-nez v1, :cond_1

    .line 47
    invoke-static {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->sharedInstance(Lcn/thinkingdata/analytics/TDConfig;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v1

    .line 48
    sget-object v2, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v1, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sAppIds:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    :cond_1
    invoke-static {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->sharedInstance(Lcn/thinkingdata/analytics/TDConfig;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    return-object p0
.end method

.method public static sharedInstance(Lcn/thinkingdata/analytics/TDConfig;IIILjava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;
    .locals 1

    .line 56
    invoke-static {}, Lcn/thinkingdata/analytics/TDConfig$ModeEnum;->values()[Lcn/thinkingdata/analytics/TDConfig$ModeEnum;

    move-result-object v0

    aget-object p1, v0, p1

    invoke-virtual {p0, p1}, Lcn/thinkingdata/analytics/TDConfig;->setMode(Lcn/thinkingdata/analytics/TDConfig$ModeEnum;)Lcn/thinkingdata/analytics/TDConfig;

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    .line 59
    invoke-virtual {p0, p1}, Lcn/thinkingdata/analytics/TDConfig;->enableEncrypt(Z)Lcn/thinkingdata/analytics/TDConfig;

    .line 60
    new-instance p1, Lcn/thinkingdata/analytics/encrypt/TDSecreteKey;

    invoke-direct {p1}, Lcn/thinkingdata/analytics/encrypt/TDSecreteKey;-><init>()V

    .line 61
    iput-object p4, p1, Lcn/thinkingdata/analytics/encrypt/TDSecreteKey;->publicKey:Ljava/lang/String;

    .line 62
    iput p3, p1, Lcn/thinkingdata/analytics/encrypt/TDSecreteKey;->version:I

    const-string p2, "AES"

    .line 63
    iput-object p2, p1, Lcn/thinkingdata/analytics/encrypt/TDSecreteKey;->symmetricEncryption:Ljava/lang/String;

    const-string p2, "RSA"

    .line 64
    iput-object p2, p1, Lcn/thinkingdata/analytics/encrypt/TDSecreteKey;->asymmetricEncryption:Ljava/lang/String;

    .line 65
    invoke-virtual {p0, p1}, Lcn/thinkingdata/analytics/TDConfig;->setSecretKey(Lcn/thinkingdata/analytics/encrypt/TDSecreteKey;)Lcn/thinkingdata/analytics/TDConfig;

    .line 68
    :cond_0
    invoke-virtual {p0}, Lcn/thinkingdata/analytics/TDConfig;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcn/thinkingdata/analytics/TDConfig;->mToken:Ljava/lang/String;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcn/thinkingdata/analytics/TDConfig;->getName()Ljava/lang/String;

    move-result-object p1

    .line 69
    :goto_0
    sget-object p2, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    if-nez p2, :cond_2

    .line 71
    invoke-static {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->sharedInstance(Lcn/thinkingdata/analytics/TDConfig;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p2

    .line 72
    sget-object p3, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sInstances:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object p2, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->sAppIds:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    :cond_2
    invoke-static {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->sharedInstance(Lcn/thinkingdata/analytics/TDConfig;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    return-object p0
.end method

.method public static timeEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 181
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 183
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->timeEvent(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static track(Lcn/thinkingdata/analytics/ThinkingAnalyticsEvent;Ljava/lang/String;)V
    .locals 1

    .line 142
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 144
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->track(Lcn/thinkingdata/analytics/ThinkingAnalyticsEvent;)V

    :cond_0
    return-void
.end method

.method public static track(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 110
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 112
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->track(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static track(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 118
    invoke-static {p2}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 120
    invoke-static {p2}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->track(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static track(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    if-eq p3, v0, :cond_2

    const/4 v0, 0x2

    if-eq p3, v0, :cond_1

    const/4 v0, 0x3

    if-eq p3, v0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    .line 169
    :cond_0
    new-instance p3, Lcn/thinkingdata/analytics/TDOverWritableEvent;

    invoke-direct {p3, p0, p1, p2}, Lcn/thinkingdata/analytics/TDOverWritableEvent;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_0

    .line 164
    :cond_1
    new-instance p3, Lcn/thinkingdata/analytics/TDUpdatableEvent;

    invoke-direct {p3, p0, p1, p2}, Lcn/thinkingdata/analytics/TDUpdatableEvent;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_0

    .line 155
    :cond_2
    new-instance p3, Lcn/thinkingdata/analytics/TDFirstEvent;

    invoke-direct {p3, p0, p1}, Lcn/thinkingdata/analytics/TDFirstEvent;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    if-eqz p2, :cond_3

    .line 156
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_3

    .line 158
    move-object p0, p3

    check-cast p0, Lcn/thinkingdata/analytics/TDFirstEvent;

    invoke-virtual {p3, p2}, Lcn/thinkingdata/analytics/TDFirstEvent;->setFirstCheckId(Ljava/lang/String;)V

    :cond_3
    :goto_0
    move-object p0, p3

    :goto_1
    if-eqz p0, :cond_4

    .line 175
    invoke-static {p0, p4}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->track(Lcn/thinkingdata/analytics/ThinkingAnalyticsEvent;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public static track(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Date;Ljava/lang/String;)V
    .locals 1

    .line 126
    invoke-static {p3}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 128
    invoke-static {p3}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p3

    invoke-virtual {p3, p0, p1, p2}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->track(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Date;)V

    :cond_0
    return-void
.end method

.method public static track(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Date;Ljava/util/TimeZone;Ljava/lang/String;)V
    .locals 1

    .line 134
    invoke-static {p4}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 136
    invoke-static {p4}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p4

    invoke-virtual {p4, p0, p1, p2, p3}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->track(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Date;Ljava/util/TimeZone;)V

    :cond_0
    return-void
.end method

.method public static unsetSuperProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 283
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 285
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->unsetSuperProperty(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static user_add(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/String;)V
    .locals 1

    .line 252
    invoke-static {p2}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 254
    invoke-static {p2}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_add(Ljava/lang/String;Ljava/lang/Number;)V

    :cond_0
    return-void
.end method

.method public static user_add(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 230
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 232
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_add(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static user_append(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 238
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 240
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_append(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static user_delete(Ljava/lang/String;)V
    .locals 1

    .line 260
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 262
    invoke-static {p0}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p0

    invoke-virtual {p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_delete()V

    :cond_0
    return-void
.end method

.method public static user_set(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 213
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 215
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_set(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static user_setOnce(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 221
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 223
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_setOnce(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static user_uniqAppend(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 245
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 247
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_uniqAppend(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static user_unset(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 267
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 269
    invoke-static {p1}, Lcn/thinkingdata/analytics/TDAnalyticsCocosAPI;->currentInstance(Ljava/lang/String;)Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;

    move-result-object p1

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcn/thinkingdata/analytics/ThinkingAnalyticsSDK;->user_unset([Ljava/lang/String;)V

    :cond_0
    return-void
.end method
