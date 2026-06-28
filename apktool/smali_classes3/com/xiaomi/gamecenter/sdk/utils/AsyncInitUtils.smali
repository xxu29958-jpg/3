.class public Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AsyncInitUtils"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6cf

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_1
    const-string v0, "http://127.0.0.1"

    return-object v0
.end method

.method public static a(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6ce

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/sdkservice/api/sdkconfig/init/v2"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->b(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const-string v4, "application/json"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-result-object v0

    const-string v1, "Authorization"

    const-string v2, "Basic c2RrOnNka1Bhc3M="

    invoke-virtual {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;-><init>()V

    invoke-virtual {v1, v0, v8}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;->a(Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->a()[B

    move-result-object v0

    invoke-static {v0, p0}, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->a([BLcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static a(Lorg/json/JSONObject;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    const/4 v9, 0x1

    aput-object p1, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Lorg/json/JSONObject;

    aput-object v2, v6, v8

    const-class v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v2, v6, v9

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6d2

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "retCode"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "init request failed "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "AsyncInitUtils"

    invoke-static {v1, p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppKey()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v8

    aput-object p1, v0, v9

    const-string p0, "\u8bf7\u68c0\u67e5AppId\uff1a%s, AppKey\uff1a%s, PackageName\uff1a\u4e0e\u5f00\u53d1\u8005\u7ad9\u914d\u7f6e\u662f\u5426\u4e00\u81f4"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p1, "addiction"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->b:Z

    const-string p1, "visitor"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->a:Z

    const-string p1, "noGamesAfterMillisOfDay"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->d:J

    :cond_2
    const-string p1, "noGamesBeforeMillisOfDay"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->e:J

    :cond_3
    const-string p1, "workdayDuration"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->f:J

    :cond_4
    const-string p1, "freeDayDuration"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->g:J

    :cond_5
    const-string p1, "openSmallJar"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->c:Z

    sget-boolean p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->b:Z

    if-eqz p1, :cond_6

    sget-boolean p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->c:Z

    if-eqz p1, :cond_6

    move v8, v9

    :cond_6
    sput-boolean v8, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->b:Z

    const-string p1, "redirectButtonName"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->h:Ljava/lang/String;

    :cond_7
    const-string p1, "redirectUrl"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->i:Ljava/lang/String;

    :cond_8
    const-string p1, "noGamesRemind"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    move-result-object p1

    if-eqz p1, :cond_9

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->j:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    :cond_9
    const-string p1, "gameCountdownRemind"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    move-result-object p0

    if-eqz p0, :cond_a

    sput-object p0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    :cond_a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "MiAntiConstants.addiction "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean p1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->b:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MiAntiSDK"

    invoke-static {p1, p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "MiAntiConstants.jarEnabled "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->c:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "MiAntiConstants.sSupportVisitorMode "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->a:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a([BLcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 11

    const-string v0, "parseInitResult: "

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p0, v2, v9

    const/4 v10, 0x1

    aput-object p1, v2, v10

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class p1, [B

    aput-object p1, v7, v9

    const-class p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object p1, v7, v10

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x6d1

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    new-instance p1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {p1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string p0, "AsyncInitUtils"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "realNameParamConfigDTO"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v0, "reportSwitch"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v10, :cond_1

    goto :goto_0

    :cond_1
    move v10, v9

    :goto_0
    sput-boolean v10, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->h:Z

    const-string v0, "reportInterval"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->i:I

    sget p1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->i:I

    mul-int/lit16 p1, p1, 0x3e8

    sput p1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->i:I

    :cond_2
    const-string p1, "uploadCrashConfig"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v1, :cond_3

    sput-boolean v9, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->a:Z

    :cond_3
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;->getInstance()Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;->parseConfig(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private static b(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/AsyncInitUtils;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6d0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "imei"

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/Client;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "oaid"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "channel"

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getCtx()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/Client;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "ua"

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/Client;->g:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sdkVersion"

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getSdkVerName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "devAppId"

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
