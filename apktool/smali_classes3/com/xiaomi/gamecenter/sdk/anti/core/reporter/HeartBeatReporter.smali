.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatReporter;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;ILcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    .locals 19

    move/from16 v0, p1

    move-object/from16 v1, p6

    const-string v2, "lastServerTimeStamp"

    const-string v3, "HeartBeatReporter"

    const-string v4, "heart beat rsp : "

    const-string v5, "report response : "

    const-string v6, "report response code : "

    const-string v7, "report params : "

    new-instance v8, Ljava/lang/Integer;

    invoke-direct {v8, v0}, Ljava/lang/Integer;-><init>(I)V

    const/4 v9, 0x7

    new-array v10, v9, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object p0, v10, v11

    const/4 v12, 0x1

    aput-object v8, v10, v12

    const/4 v8, 0x2

    aput-object p2, v10, v8

    const/4 v13, 0x3

    aput-object p3, v10, v13

    const/4 v14, 0x4

    aput-object p4, v10, v14

    const/4 v15, 0x5

    aput-object p5, v10, v15

    const/16 v16, 0x6

    aput-object v1, v10, v16

    move/from16 v17, v12

    sget-object v12, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v9, v9, [Ljava/lang/Class;

    const-class v18, Landroid/content/Context;

    aput-object v18, v9, v11

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v18, v9, v17

    const-class v18, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v18, v9, v8

    const-class v18, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    aput-object v18, v9, v13

    const-class v13, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    aput-object v13, v9, v14

    const-class v13, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    aput-object v13, v9, v15

    const-class v13, Ljava/lang/String;

    aput-object v13, v9, v16

    const-class v16, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move v13, v11

    const/4 v11, 0x0

    move v14, v13

    const/4 v13, 0x1

    move v15, v14

    const/16 v14, 0x1df

    move v8, v15

    move-object v15, v9

    move v9, v8

    move/from16 v8, v17

    invoke-static/range {v10 .. v16}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v10

    iget-boolean v11, v10, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v11, :cond_0

    iget-object v0, v10, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-object v0

    :cond_0
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    const-wide/16 v11, 0x0

    if-eqz p2, :cond_1

    :try_start_0
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v13

    goto :goto_0

    :cond_1
    move-wide v13, v11

    :goto_0
    invoke-virtual {v10, v2, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v13, "heartbeatType"

    invoke-virtual {v10, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "packageName"

    invoke-virtual {v10, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "openSession"

    if-eqz p3, :cond_3

    :try_start_1
    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11

    const-string v13, "fuid"

    invoke-virtual {v10, v13, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v13, "di"

    invoke-virtual {v10, v13, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->c()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v13, "pi"

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->f()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v13, "visitor"

    invoke-virtual/range {p3 .. p3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->d()Z

    move-result v14

    if-eqz v14, :cond_2

    const/4 v14, 0x2

    goto :goto_1

    :cond_2
    move v14, v9

    :goto_1
    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_3
    if-eqz p4, :cond_4

    const-string v13, "imei"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->a()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v13, "imsi"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->b()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v13, "oaid"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->c()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v13, "deviceNo"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->d()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v13, "ua"

    invoke-virtual/range {p4 .. p4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;->e()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_4
    const-string v13, "gameId"

    if-eqz p5, :cond_5

    :try_start_2
    invoke-virtual/range {p5 .. p5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;->b()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    const-string v14, "sdkVersion"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v15

    invoke-virtual {v15}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->j()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v14, "clientTimeStamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v10, v14, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v11

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "17C6F405FF99S37C"

    goto :goto_2

    :cond_6
    const-string v2, "9SJ298S78EJSIE8F"

    :goto_2
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/utils/AESEncryption;->b(Ljava/lang/String;[B)[B

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/a;->a([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "sign"

    invoke-virtual {v10, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatReporter;->a()Ljava/lang/String;

    move-result-object v2

    sget-object v7, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v8, "application/json"

    const/4 v9, 0x1

    invoke-static {v2, v7, v0, v8, v9}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-result-object v0

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;-><init>()V

    const/4 v15, 0x0

    invoke-virtual {v2, v0, v15}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;->a(Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    move-result-object v0

    if-eqz v0, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result v2

    const/16 v6, 0xc8

    if-ne v2, v6, :cond_7

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->a()[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;-><init>()V

    const-string v5, "code"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(I)V

    const-string v5, "serverTimeStamp"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->c(J)V

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "message"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v2

    :catch_0
    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method private static a()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1e0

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
