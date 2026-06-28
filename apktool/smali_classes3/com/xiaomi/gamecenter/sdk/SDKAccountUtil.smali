.class public Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$ServiceLoginRunnable;
    }
.end annotation


# static fields
.field public static a:Ljava/lang/String;

.field private static volatile b:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

.field private static c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private d:Z


# direct methods
.method public static synthetic $r8$lambda$7l6Iyft7mOs3Nug2xme8pXc62dQ(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$yMMXwwgsa25ccovf2koHjRSS6MQ(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c(Landroid/app/Activity;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d:Z

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x10d

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    if-nez v0, :cond_2

    const-class v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    :cond_1
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    return-object v0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x11b

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b(Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x110

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v1, "\u5355Jar\u767b\u5f55\u547d\u4e2d\u9000\u7ef4\u7b56\u7565"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x835

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$$ExternalSyntheticLambda1;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v1, "\u5355jar\u767b\u5f55\u672a\u5f00\u542f\u9000\u7ef4\u7b56\u7565"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x836

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    aput-object v0, v6, v2

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x11d

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
    .locals 9

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x5

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object p2, v2, v5

    const/4 v6, 0x3

    aput-object p3, v2, v6

    const/4 v7, 0x4

    aput-object v0, v2, v7

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v1, v1, [Ljava/lang/Class;

    const-class v8, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    aput-object v8, v1, v3

    const-class v3, Landroid/app/Activity;

    aput-object v3, v1, v0

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    aput-object v0, v1, v5

    const-class v0, Ljava/lang/String;

    aput-object v0, v1, v6

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v1, v7

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x11c

    move-object v7, v1

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct/range {p0 .. p5}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    return-void
.end method

.method public static a(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V
    .locals 15

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x112

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/Client;->c(Landroid/content/Context;)I

    move-result v1

    const v2, 0x73f780

    if-lt v1, v2, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->k()Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object v1

    if-nez v1, :cond_2

    const-string p0, "no milinkAccountProps found"

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;)V

    return-void

    :cond_2
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->b()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gtz v3, :cond_3

    const-string p0, "no serviceToken found in service"

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    return-void

    :cond_3
    new-instance v9, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getSessionId()Ljava/lang/String;

    move-result-object v14

    const-string v10, "login"

    invoke-direct/range {v9 .. v14}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "errorCode"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-string v5, "isAdult"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "pi"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "verify errcode====="

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_4
    const/4 v3, -0x1

    const-string v4, ""

    move v5, v8

    :goto_0
    if-lez v3, :cond_9

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    sget-object v9, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v9}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x194

    if-ne v3, v10, :cond_5

    move v11, v0

    goto :goto_1

    :cond_5
    move v11, v8

    :goto_1
    invoke-direct {v7, v9, v6, v11, v8}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;)V

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getSessionId()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v7, v1, v2, p0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a(Ljava/lang/String;)V

    if-eqz v5, :cond_6

    invoke-virtual {v7, v0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->b(Z)V

    :goto_2
    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;)V

    goto :goto_3

    :cond_6
    const/16 p0, 0x197

    if-ne v3, p0, :cond_7

    invoke-virtual {v7, v8}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->b(Z)V

    goto :goto_2

    :cond_7
    if-ne v3, v10, :cond_8

    sget-boolean p0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->a:Z

    if-eqz p0, :cond_8

    invoke-virtual {v7, v0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->a(Z)V

    goto :goto_2

    :cond_8
    :goto_3
    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Ljava/lang/String;)V

    :catch_0
    :cond_9
    :goto_4
    return-void
.end method

.method private static b(Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x117

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;->getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;->getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getUid()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static b()V
    .locals 10

    const-string v0, "memInfo:"

    const-string v1, "userLevelInfo:"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/16 v7, 0x111

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const-string v2, "start refreshVipAndMember"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getAccountAdapter()Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b()Z

    move-result v6

    if-nez v6, :cond_1

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->c()J

    move-result-wide v4

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->k()Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object v2

    if-nez v2, :cond_2

    const-string v0, "no milinkAccountProps found"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;)V

    return-void

    :cond_2
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->b()J

    move-result-wide v4

    :goto_0
    invoke-static {v4, v5, v3}, Lcom/xiaomi/gamecenter/sdk/milink/ReqForVipInfo;->a(JLjava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;

    move-result-object v7

    if-eqz v7, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-string v1, "userLevelInfo is null"

    goto :goto_1

    :goto_2
    invoke-static {v4, v5, v3}, Lcom/xiaomi/gamecenter/sdk/milink/ReqForMemInfo;->a(JLjava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;

    move-result-object v8

    if-eqz v8, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    goto :goto_4

    :cond_4
    const-string v0, "memInfo is null"

    goto :goto_3

    :goto_4
    const-string v0, "end refreshVipAndMember request"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d()J

    move-result-wide v0

    cmp-long v0, v4, v0

    if-eqz v0, :cond_5

    const-string v0, "user changed, ignore"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v0

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;

    invoke-direct/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;-><init>(JZLcom/xiaomi/gamecenter/sdk/entry/VipInfo;Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;)V

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/a;->a()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/a;->d()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "refreshVipAndMember error "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    return-void
.end method

.method private b(Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x115

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v1, "LocalOAuthLogin_Begin"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x7fc

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private b(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
    .locals 9

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v5, 0x2

    aput-object p3, v2, v5

    const/4 v6, 0x3

    aput-object v0, v2, v6

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/app/Activity;

    aput-object v1, v7, v3

    const-class v1, Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    aput-object v1, v7, v0

    const-class v0, Ljava/lang/String;

    aput-object v0, v7, v5

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v6

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x10f

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    move-object v2, v3

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/Client;->c(Landroid/content/Context;)I

    move-result v0

    int-to-long v0, v0

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->getMinVersion()J

    move-result-wide v3

    cmp-long v0, v0, v3

    if-gtz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v1, "service\u767b\u5f55\u547d\u4e2d\u9000\u7ef4\u7b56\u7565"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x83f

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$$ExternalSyntheticLambda0;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$$ExternalSyntheticLambda0;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v1, "service\u767b\u5f55\u672a\u547d\u4e2d\u9000\u7ef4\u7b56\u7565"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x840

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-direct/range {p0 .. p5}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    return-void
.end method

.method public static c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x113

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    :try_start_0
    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b(Z)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getVersion()Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->b:Z

    invoke-interface {v2, v3, v4, v5}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->setFloatWindowShow(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-eq v2, v1, :cond_4

    if-eq v2, v0, :cond_4

    const/4 v3, 0x5

    if-ne v2, v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-eq v2, v0, :cond_3

    const/4 v0, 0x4

    if-ne v2, v0, :cond_5

    :cond_3
    sput v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a:I

    return-void

    :cond_4
    :goto_0
    sput v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_1
    return-void
.end method

.method private synthetic c(Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x119

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isJarForceUpdate()Z

    move-result v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->getJarHintFrequency()I

    move-result v1

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$2;

    invoke-direct {v3, p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$2;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;)V

    const-string v4, "fromJar"

    invoke-static {p1, v4, v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a(Landroid/content/Context;Ljava/lang/String;ZILcom/xiaomi/gamecenter/sdk/utils/HyUtils$a;)V

    return-void
.end method

.method private c(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
    .locals 9

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v5, 0x2

    aput-object p3, v2, v5

    const/4 v6, 0x3

    aput-object v0, v2, v6

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/app/Activity;

    aput-object v1, v7, v3

    const-class v1, Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    aput-object v1, v7, v0

    const-class v0, Ljava/lang/String;

    aput-object v0, v7, v5

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v6

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x116

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v1, "MiAccountLogin_Begin"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x8fc

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$ServiceLoginRunnable;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$ServiceLoginRunnable;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static d()J
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x114

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getAccountAdapter()Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->c()J

    move-result-wide v0

    return-wide v0

    :cond_1
    const-wide/16 v1, -0x1

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->k()Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "no milinkAccountProps found"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;)V

    return-wide v1

    :cond_2
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->b()J

    move-result-wide v0

    return-wide v0

    :cond_3
    return-wide v1
.end method

.method private synthetic d(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
    .locals 9

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v5, 0x2

    aput-object p3, v2, v5

    const/4 v6, 0x3

    aput-object v0, v2, v6

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/app/Activity;

    aput-object v1, v7, v3

    const-class v1, Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    aput-object v1, v7, v0

    const-class v0, Ljava/lang/String;

    aput-object v0, v7, v5

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v6

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x11a

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isSdkForceUpdate()Z

    move-result v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->getSdkHintFrequency()I

    move-result v8

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    const-string p1, "fromService"

    invoke-static {v3, p1, v0, v8, v1}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a(Landroid/content/Context;Ljava/lang/String;ZILcom/xiaomi/gamecenter/sdk/utils/HyUtils$a;)V

    return-void
.end method

.method public static e()Ljava/lang/Long;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Long;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x118

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    return-object v0

    :cond_0
    const-string v0, "start getCurrentAccountFuid"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    const-wide/16 v1, -0x1

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getAccountAdapter()Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->c()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->k()Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "no milinkAccountProps found"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :cond_2
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->b()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-wide v1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getCurrentAccountFuid error "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    :goto_1
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
    .locals 10

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v9, 0x1

    aput-object p2, v2, v9

    const/4 v4, 0x2

    aput-object p3, v2, v4

    const/4 v5, 0x3

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/app/Activity;

    aput-object v1, v7, v3

    const-class v1, Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    aput-object v1, v7, v9

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x10e

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/SocketTouch;->b()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a:Ljava/lang/String;

    :try_start_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {v0, v9}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getAccountAdapter()Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->c()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getMiAppInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;->getInstance()Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;->getConfig()Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    move-result-object v1

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->c:Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isForceUpdate()Z

    move-result v1

    iput-boolean v1, v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d:Z

    :cond_1
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p2, "\u6267\u884c\u672c\u5730\u767b\u5f55"

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object p2

    const/4 p3, 0x6

    iput p3, p2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a(Landroid/app/Activity;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "\u6267\u884c\u6e38\u620f\u670d\u52a1\u767b\u5f55"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    const/4 v1, 0x7

    iput v1, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-direct/range {p0 .. p5}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    :cond_3
    :goto_0
    return-void
.end method
