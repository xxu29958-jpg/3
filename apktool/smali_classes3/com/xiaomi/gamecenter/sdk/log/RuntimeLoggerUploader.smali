.class public Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final a:Ljava/lang/String; = "RuntimeLoggerUploader"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private b:Ljava/lang/String;

.field private c:Z

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->d:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->b:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->c:Z

    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x3ac

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;

    return-object p0

    :cond_0
    const-string v1, "pay"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "login"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "&"

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v0

    if-le v1, v2, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "type"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string p0, "client"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string p0, "num"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string p0, "appId"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p0, "pkgName"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-wide/from16 v6, p6

    new-instance v8, Ljava/lang/Long;

    invoke-direct {v8, v6, v7}, Ljava/lang/Long;-><init>(J)V

    const/16 v9, 0x8

    new-array v10, v9, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v0, v10, v11

    const/4 v12, 0x1

    aput-object v1, v10, v12

    const/4 v13, 0x2

    aput-object v2, v10, v13

    const/4 v14, 0x3

    aput-object v3, v10, v14

    const/4 v15, 0x4

    aput-object v4, v10, v15

    const/16 v16, 0x5

    aput-object v5, v10, v16

    const/16 v17, 0x6

    aput-object v8, v10, v17

    const/4 v8, 0x7

    aput-object p8, v10, v8

    move/from16 v18, v12

    sget-object v12, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v9, v9, [Ljava/lang/Class;

    const-class v19, Ljava/lang/String;

    aput-object v19, v9, v11

    aput-object v19, v9, v18

    aput-object v19, v9, v13

    aput-object v19, v9, v14

    aput-object v19, v9, v15

    aput-object v19, v9, v16

    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v11, v9, v17

    aput-object v19, v9, v8

    const-class v16, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;

    const/4 v11, 0x0

    const/4 v13, 0x1

    const/16 v14, 0x3ab

    move-object v15, v9

    invoke-static/range {v10 .. v16}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v8

    iget-boolean v9, v8, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v9, :cond_0

    iget-object v0, v8, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->getOAID()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    const-string v10, "UTF-8"

    const-string v11, "rtLZVLxGLlWwhKFH"

    if-nez v9, :cond_1

    :try_start_0
    invoke-virtual {v11, v10}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9

    invoke-static {v8, v9}, Lcom/xiaomi/gamecenter/sdk/utils/AESEncryption;->b(Ljava/lang/String;[B)[B

    move-result-object v9

    invoke-static {v9}, Lcom/xiaomi/gamecenter/sdk/utils/URLBase64;->a([B)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2

    :try_start_1
    invoke-virtual {v11, v10}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9

    invoke-static {v3, v9}, Lcom/xiaomi/gamecenter/sdk/utils/AESEncryption;->b(Ljava/lang/String;[B)[B

    move-result-object v9

    invoke-static {v9}, Lcom/xiaomi/gamecenter/sdk/utils/URLBase64;->a([B)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    new-instance v9, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    invoke-direct {v9}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;-><init>()V

    invoke-virtual {v9, v5}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->b(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v5

    sget-object v9, Lcom/xiaomi/gamecenter/sdk/Client;->c:Ljava/lang/String;

    invoke-virtual {v5, v9}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->c(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v5

    invoke-virtual {v5, v8}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->d(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->a(I)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v5

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Thread;->getId()J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->a(J)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->e(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->i(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->j(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->k(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->l(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->b(J)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/Client;->g:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->g(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->f(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    const-string v2, "WIFI"

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->h(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->m(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-static/range {p8 .. p8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    move-object/from16 v1, p8

    :goto_0
    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->n(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity$Builder;->a()Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;

    move-result-object v0

    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    aput-object v0, v6, v4

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x3a8

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "start_login"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "login"

    return-object p0

    :cond_2
    const-string v0, "start_pay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "pay"

    return-object p0

    :cond_3
    const-string v0, "Role_upload_start"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "roleUpload"

    return-object p0

    :cond_4
    const-string v0, "\u4eba\u8138\u8bc6\u522b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p0, "MiGameSDK_FaceDetect"

    return-object p0

    :cond_5
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p0, "other"

    :cond_6
    :goto_0
    return-object p0
.end method

.method public static a(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 9

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object v0, v2, v4

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v3

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v0

    const-class v8, Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x3a9

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    const-string v0, "binderDied:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "killGame"

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    const-string p1, "UIInterruptReport:"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "mayKillGame"

    return-object p0

    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method public static a(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)Z
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    move/from16 v3, p6

    move/from16 v4, p7

    new-instance v5, Ljava/lang/Byte;

    invoke-direct {v5, v3}, Ljava/lang/Byte;-><init>(B)V

    new-instance v6, Ljava/lang/Byte;

    invoke-direct {v6, v4}, Ljava/lang/Byte;-><init>(B)V

    const/16 v7, 0x9

    new-array v8, v7, [Ljava/lang/Object;

    const/4 v15, 0x0

    aput-object v0, v8, v15

    const/16 v16, 0x1

    aput-object v1, v8, v16

    const/4 v9, 0x2

    aput-object p2, v8, v9

    const/4 v10, 0x3

    aput-object p3, v8, v10

    const/4 v11, 0x4

    aput-object v2, v8, v11

    const/4 v12, 0x5

    aput-object p5, v8, v12

    const/4 v13, 0x6

    aput-object v5, v8, v13

    const/4 v5, 0x7

    aput-object v6, v8, v5

    const/16 v6, 0x8

    aput-object p8, v8, v6

    move v14, v10

    sget-object v10, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v7, [Ljava/lang/Class;

    const-class v17, Ljava/lang/String;

    aput-object v17, v7, v15

    const-class v18, Ljava/util/List;

    aput-object v18, v7, v16

    aput-object v17, v7, v9

    aput-object v17, v7, v14

    aput-object v17, v7, v11

    aput-object v17, v7, v12

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v13

    aput-object v9, v7, v5

    aput-object v17, v7, v6

    sget-object v14, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x0

    const/4 v11, 0x1

    const/16 v12, 0x3a7

    move-object v13, v7

    invoke-static/range {v8 .. v14}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v5

    iget-boolean v6, v5, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v6, :cond_0

    iget-object v0, v5, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const-string v5, "\n"

    const-string v6, "&&"

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    if-eqz v3, :cond_1

    const-string v0, "file_log"

    goto :goto_0

    :cond_1
    const-string v0, "runtime"

    :goto_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v0, v2

    goto :goto_1

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_1
    if-eqz v4, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_strTooLong"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    move-object/from16 v21, v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->e()Ljava/lang/String;

    move-result-object v18

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    const-string v17, "E"

    move-object/from16 v19, p2

    move-object/from16 v22, p5

    move-object/from16 v25, p8

    invoke-static/range {v17 .. v25}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;

    move-result-object v0

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/log/e;

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/log/e;-><init>()V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/log/e;->a()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_5

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/log/MonitorData;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/Client;->g:Ljava/lang/String;

    const-string v4, "MIO_MI_SP"

    invoke-direct {v0, v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/log/MonitorData;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/log/e;->a()Ljava/util/ArrayList;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;-><init>(Ljava/util/List;Lcom/xiaomi/gamecenter/sdk/log/MonitorData;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/b;->a()Lcom/xiaomi/gamecenter/sdk/log/b;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/b;->a(Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;)Lcom/xiaomi/gamecenter/sdk/log/c;

    move-result-object v0

    goto :goto_2

    :cond_5
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/b;->a()Lcom/xiaomi/gamecenter/sdk/log/b;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/b;->a(Lcom/xiaomi/gamecenter/sdk/log/e;)Lcom/xiaomi/gamecenter/sdk/log/c;

    move-result-object v0

    :goto_2
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/log/c;->a()Lcom/xiaomi/gamecenter/sdk/log/NetworkSuccessStatus;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/NetworkSuccessStatus;->OK:Lcom/xiaomi/gamecenter/sdk/log/NetworkSuccessStatus;

    if-ne v0, v1, :cond_6

    return v16

    :cond_6
    return v15
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, "DES"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v3

    const-class v8, Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v6, 0x3aa

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    :try_start_0
    new-instance v1, Ljavax/crypto/spec/DESKeySpec;

    const-string v2, "RuntimeLogWriter"

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljavax/crypto/spec/DESKeySpec;-><init>([B)V

    invoke-static {v0}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v0, v3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    return-object p1
.end method


# virtual methods
.method public run()V
    .locals 23

    const-string v7, "type="

    const-string v8, "fuid:"

    const-string v9, "uploadIndex="

    const-string v10, ""

    const/4 v11, 0x0

    new-array v0, v11, [Ljava/lang/Object;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v11, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x3a6

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_a

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->b:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto/16 :goto_a

    :cond_1
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->b:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    new-instance v5, Ljava/io/LineNumberReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/io/LineNumberReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-virtual {v5}, Ljava/io/LineNumberReader;->readLine()Ljava/lang/String;

    move-result-object v6

    new-instance v12, Ljava/util/LinkedList;

    invoke-direct {v12}, Ljava/util/LinkedList;-><init>()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v13, v10

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move-object/from16 v17, v16

    move v3, v11

    :goto_0
    if-eqz v6, :cond_8

    if-nez v3, :cond_8

    :try_start_3
    invoke-direct {v1, v6}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->c()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    move-object v13, v6

    :cond_2
    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/MonitorTagData;

    move-result-object v11

    if-eqz v11, :cond_3

    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    iget-object v11, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->d:Ljava/lang/String;

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-virtual {v6, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->d:Ljava/lang/String;

    :cond_4
    invoke-static/range {v16 .. v16}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-virtual {v6, v8, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v16

    :cond_5
    invoke-static/range {v17 .. v17}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-virtual {v6, v7, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    :cond_6
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v11
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move/from16 v20, v3

    move-object/from16 v19, v4

    int-to-long v3, v11

    const-wide/32 v21, 0x400000

    cmp-long v3, v3, v21

    const/4 v4, 0x1

    if-gez v3, :cond_7

    :try_start_4
    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v11, "&&"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move/from16 v3, v20

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_7
    move v3, v4

    :goto_1
    :try_start_5
    invoke-static {v14, v6}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v6, v4}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->a(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5}, Ljava/io/LineNumberReader;->readLine()Ljava/lang/String;

    move-result-object v6
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v4, v19

    const/4 v11, 0x0

    goto/16 :goto_0

    :catch_0
    move/from16 v20, v3

    goto :goto_2

    :catch_1
    move/from16 v20, v3

    move-object/from16 v19, v4

    :catch_2
    :goto_2
    move-object v3, v5

    move-object v10, v14

    goto :goto_6

    :cond_8
    move/from16 v20, v3

    move-object/from16 v19, v4

    :try_start_6
    invoke-virtual {v5}, Ljava/io/LineNumberReader;->close()V

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    :catch_3
    move-object v6, v14

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object/from16 v19, v4

    :goto_3
    move-object v3, v5

    goto :goto_4

    :catch_4
    move-object/from16 v19, v4

    move-object v12, v3

    move-object v3, v5

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object/from16 v19, v4

    goto :goto_4

    :catch_5
    move-object/from16 v19, v4

    move-object v12, v3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object/from16 v19, v3

    :goto_4
    if-eqz v3, :cond_9

    :try_start_7
    invoke-virtual {v3}, Ljava/io/LineNumberReader;->close()V

    :cond_9
    if-eqz v19, :cond_a

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    :catch_6
    :cond_a
    throw v0

    :catch_7
    move-object v12, v3

    move-object/from16 v19, v12

    :goto_5
    move-object v13, v10

    move-object v15, v13

    move-object/from16 v16, v15

    move-object/from16 v17, v16

    const/16 v20, 0x0

    :goto_6
    if-eqz v3, :cond_b

    :try_start_8
    invoke-virtual {v3}, Ljava/io/LineNumberReader;->close()V

    :cond_b
    if-eqz v19, :cond_c

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :cond_c
    move-object v6, v10

    :goto_7
    move-object v5, v12

    move-object/from16 v9, v16

    move-object/from16 v7, v17

    move/from16 v3, v20

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->c()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void

    :cond_d
    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->d:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_f

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e

    iget-object v15, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->d:Ljava/lang/String;

    goto :goto_8

    :cond_e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->d:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    :cond_f
    :goto_8
    move-object v8, v15

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_12

    iget-boolean v4, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->c:Z

    if-eqz v4, :cond_10

    const-string v4, "this log come form file"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_10
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v2, "PayResultSucceed"

    invoke-static {v2, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v11, 0x0

    goto :goto_9

    :cond_11
    move v11, v3

    :goto_9
    iget-boolean v10, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->c:Z

    iget-object v12, v1, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->d:Ljava/lang/String;

    invoke-static/range {v4 .. v12}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->a(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    :cond_12
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_13
    :goto_a
    return-void
.end method
