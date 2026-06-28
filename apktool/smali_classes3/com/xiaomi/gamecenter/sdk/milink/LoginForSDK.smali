.class public Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;
.super Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field private static final g:Ljava/lang/String;


# instance fields
.field private h:Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;

.field private i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field private j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".LoginForSDK"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->g:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/ui/b;Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->f:Z

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->h:Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;

    invoke-virtual {p3}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->h()Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    move-result-object p3

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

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

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3c9

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->a()I

    move-result v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->g:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LoginForSDK_processLoginResult_loginInfo_code:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0xc8

    const/16 v4, 0x1f43

    if-eq v0, v3, :cond_2

    if-eq v0, v4, :cond_2

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->b(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V

    return-void

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->e()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(J)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "LoginForSDK_processLoginResult_milink_service_token:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->d:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->g()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "LoginForSDK_processLoginResult_GetServiceToken:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->b(Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->b()J

    move-result-wide v5

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-static {v3, v5, v6, v1}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a(Ljava/lang/String;JLcom/xiaomi/gamecenter/sdk/utils/AccountType;)Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a()Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->getNewAppId()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1, v3, v5}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)V

    const-string v1, "openSession"

    const-string v3, "openId"

    const-string v5, "uid"

    if-ne v0, v4, :cond_3

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    if-eqz v4, :cond_3

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-wide v6, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->b:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->b()J

    move-result-wide v5

    invoke-virtual {v4, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(ILjava/lang/String;)V

    return-void

    :cond_3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    iget-wide v6, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->b:J

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->b()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "accountType"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "isAuto"

    invoke-virtual {v0, p1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p1, "serviceToken"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->d:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "nickname"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "sex"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->k()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "img"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v1, "JSONException"

    invoke-interface {p1, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(Ljava/lang/String;)V

    :goto_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/b;->c(Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v0, "\u767b\u5f55\u4fe1\u606f\u4e3a\u7a7a\uff0c\u53ef\u80fd\u9700\u8981\u91cd\u65b0\u767b\u5f55\uff0c\u751a\u81f3\u6e05\u9664\u7f13\u5b58\u3002"

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3c8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoginForSDK_run_login_begin_accountType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->h:Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->a()I

    move-result v5

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->h:Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->e()Ljava/lang/String;

    move-result-object v6

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->h:Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->f()Ljava/lang/String;

    move-result-object v7

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->h:Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->b()Ljava/lang/String;

    move-result-object v8

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/protocol/ReqLoginForThirdOauth;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->a:Landroid/content/Context;

    const/4 v9, 0x1

    invoke-direct/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/protocol/ReqLoginForThirdOauth;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/protocol/ReqLoginForThirdOauth;->a()Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    const-string v1, "\u767b\u5f55\u8fd4\u56de\u4e3a\u7a7a\u3002"

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-direct {v1, v0}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;-><init>(Lorg/json/JSONObject;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->a()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->a()I

    move-result v1

    const-string v3, "\u767b\u5f55\u8fd4\u56de\u5f02\u5e38\u3002"

    invoke-interface {v0, v3, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(Ljava/lang/String;I)V

    return-void

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoginForSDK_run_oauth_uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->b()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->i:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->b()J

    move-result-wide v0

    iput-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->b:J

    iget-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->b:J

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/GeneralStatInfo;->a(J)V

    iget-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->b:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->updateFuid(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->j:Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/protocol/login/LoginThirdOauthResult;->c()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->d:Ljava/lang/String;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->a:Landroid/content/Context;

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->b:J

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->d:Ljava/lang/String;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-static {v0, v3, v4, v1, v5}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageFactory;->a(Landroid/content/Context;JLjava/lang/String;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->g:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LoginForSDK_run_loginInfo:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;->a(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V

    return-void
.end method
