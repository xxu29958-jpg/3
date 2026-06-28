.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/InternetReporter;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;Ljava/lang/String;J)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    .locals 19

    move-object/from16 v0, p5

    move-wide/from16 v1, p6

    const-string v3, "MiAntiSDK"

    const-string v4, "report response : "

    const-string v5, "report params : "

    const-string v6, "p="

    new-instance v7, Ljava/lang/Long;

    invoke-direct {v7, v1, v2}, Ljava/lang/Long;-><init>(J)V

    const/4 v8, 0x7

    new-array v9, v8, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object p0, v9, v10

    const/4 v11, 0x1

    aput-object p1, v9, v11

    const/4 v12, 0x2

    aput-object p2, v9, v12

    const/4 v13, 0x3

    aput-object p3, v9, v13

    const/4 v14, 0x4

    aput-object p4, v9, v14

    const/4 v15, 0x5

    aput-object v0, v9, v15

    const/16 v16, 0x6

    aput-object v7, v9, v16

    move v7, v11

    sget-object v11, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/InternetReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v8, [Ljava/lang/Class;

    const-class v17, Landroid/content/Context;

    aput-object v17, v8, v10

    const-class v17, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v17, v8, v7

    const-class v17, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    aput-object v17, v8, v12

    const-class v12, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    aput-object v12, v8, v13

    const-class v12, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    aput-object v12, v8, v14

    const-class v12, Ljava/lang/String;

    aput-object v12, v8, v15

    sget-object v12, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v12, v8, v16

    const-class v15, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move v12, v10

    const/4 v10, 0x0

    move v13, v12

    const/4 v12, 0x1

    move v14, v13

    const/16 v13, 0x1f2

    move-object/from16 v18, v8

    move v8, v7

    move v7, v14

    move-object/from16 v14, v18

    invoke-static/range {v9 .. v15}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v9

    iget-boolean v10, v9, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v10, :cond_0

    iget-object v0, v9, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-object v0

    :cond_0
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const/4 v10, 0x0

    :try_start_0
    const-string v11, "serviceTimeStamp"

    const-wide/16 v12, 0x0

    if-eqz p1, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v14

    goto :goto_0

    :cond_1
    move-wide v14, v12

    :goto_0
    invoke-virtual {v9, v11, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v11, "deltaTime"

    invoke-virtual {v9, v11, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v11, "packageName"

    invoke-virtual {v9, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_2

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    const-string v11, "fuid"

    invoke-virtual {v9, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v11, "openSession"

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->c()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "openId"

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->b()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "pi"

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->f()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "visitor"

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->d()Z

    move-result v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_2
    if-eqz p3, :cond_3

    const-string v11, "imei"

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->a()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "imsi"

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->b()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "oaid"

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->c()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "deviceNo"

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->d()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "ua"

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->e()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    if-eqz p4, :cond_4

    const-string v11, "devAppId"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;->b()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "isForceRealName"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;->e()Z

    move-result v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v11, "channel"

    invoke-static/range {p0 .. p0}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->readChannelId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "isSingleSdk"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;->a()Z

    move-result v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_4
    const-string v11, "sdkVersion"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v14

    invoke-virtual {v14}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->j()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const-string v11, "clientTimeStamp"

    invoke-virtual {v9, v11, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "17C6F405FF99S37C"

    goto :goto_1

    :cond_5
    const-string v2, "9SJ298S78EJSIE8F"

    :goto_1
    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/AESEncryption;->b(Ljava/lang/String;[B)[B

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/a;->a([B)Ljava/lang/String;

    move-result-object v1

    const-string v2, "utf-8"

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "sign"

    invoke-virtual {v9, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/InternetReporter;->a()Ljava/lang/String;

    move-result-object v2

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    const-string v6, "UTF-8"

    invoke-virtual {v1, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v2, v5, v1, v10, v8}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-result-object v1

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;-><init>()V

    invoke-virtual {v2, v1, v7}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;->a(Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result v2

    const/16 v5, 0xc8

    if-ne v2, v5, :cond_6

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->a()[B

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    invoke-direct {v2, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12, v13}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->f(J)V

    invoke-virtual {v2, v7}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(Z)V

    const-string v0, "retCode"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(I)V

    const-string v0, "limitType"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b(I)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d(J)V

    const-string v0, "leftMillis"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(J)V

    const-string v0, "serverTimeStamp"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->c(J)V

    const-string v0, "totalMillis"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e(J)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->h()J

    move-result-wide v0

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b()J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-virtual {v2, v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b(J)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    :cond_6
    return-object v10
.end method

.method private static a()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/InternetReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1f3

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
