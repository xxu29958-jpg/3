.class public Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;
.super Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field private static g:Ljava/lang/String;


# instance fields
.field private h:Ljava/lang/String;

.field private i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".AutoLoginForSDK"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->g:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/ui/b;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->f:Z

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3be

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v0, "\u767b\u5f55\u4fe1\u606f\u4e3a\u7a7a"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->a()I

    move-result v1

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->g:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "auto_loginInfo_code:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0xc8

    const/16 v4, 0x1f43

    if-eq v1, v3, :cond_2

    if-eq v1, v4, :cond_2

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->b(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V

    return-void

    :cond_2
    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->g:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "milink_service_token:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->d:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->g()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->g:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "GetServiceToken:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->b(Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->b()J

    move-result-wide v5

    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-static {v3, v5, v6, v7}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a(Ljava/lang/String;JLcom/xiaomi/gamecenter/sdk/utils/AccountType;)Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    const-string v3, "openSession"

    const-string v5, "openId"

    const-string v6, "uid"

    if-ne v1, v4, :cond_3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-wide v7, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->b:J

    invoke-virtual {v0, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->b()J

    move-result-wide v6

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(ILjava/lang/String;)V

    return-void

    :cond_3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    iget-wide v7, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->b:J

    invoke-virtual {v1, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->b()J

    move-result-wide v6

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "accountType"

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v3

    invoke-virtual {v1, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "isAuto"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/b;->c(Ljava/lang/String;)V

    return-void

    :catch_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v0, "JSONException"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3bd

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    if-nez v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v1, "appInfo\u4e3a\u7a7a"

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->getNewAppId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v1, "appId\u4e3a\u7a7a"

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a()Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->e(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-nez v0, :cond_3

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v1, "AccountType\u4e3a\u7a7a"

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;)V

    return-void

    :cond_3
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_NOACCOUNT:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne v0, v1, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v1, "AccountType is NOACCOUNT"

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;)V

    return-void

    :cond_4
    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v1, "MilinkAccount\u4e3a\u7a7a"

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->c()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->b:J

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->b:J

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/GeneralStatInfo;->a(J)V

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->b:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->updateFuid(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->d()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->d:Ljava/lang/String;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->g:Ljava/lang/String;

    const-string v1, "getGameLastLoginInfo_start"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->a:Landroid/content/Context;

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->b:J

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->d:Ljava/lang/String;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-static {v0, v3, v4, v1, v5}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageFactory;->a(Landroid/content/Context;JLjava/lang/String;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->g:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "auto_loginInfo:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/milink/AutoLoginForSDK;->a(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V

    return-void
.end method
