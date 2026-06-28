.class Lcom/xinyue/sdk/quick/XinyueUser$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xinyue/sdk/quick/XinyueUser;->initQuick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onSuccess$0(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 6

    const-string v0, "uid"

    const-string v1, "token"

    const-string v2, "[Xinyue]"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v4, "code"

    iget v5, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "message"

    iget-object v5, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget v4, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/xinyue/sdk/quick/XinyueUser;->access$002(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->access$000()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xinyue/sdk/quick/XinyueUser;->access$102(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->access$100()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "\u5fc3\u60a6\u901a\u884c\u8bc1\u767b\u5f55\u5f02\u5e38"

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->access$100()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Lcom/bantuxiaomi/entity/GameRoleInfo;

    invoke-direct {v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;-><init>()V

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerID(Ljava/lang/String;)V

    const-string v1, "Justice"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerName(Ljava/lang/String;)V

    const-string v1, "ksnServer"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleName(Ljava/lang/String;)V

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->access$100()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleID(Ljava/lang/String;)V

    const-string v1, "12"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameUserLevel(Ljava/lang/String;)V

    const-string v2, "9"

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setVipLevel(Ljava/lang/String;)V

    const-string v2, "1028473"

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameBalance(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameUserLevel(Ljava/lang/String;)V

    const-string v1, "\u65e0\u654c\u8054\u76df"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyName(Ljava/lang/String;)V

    const-string v1, "1473141432"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setRoleCreateTime(Ljava/lang/String;)V

    const-string v1, "1100"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyId(Ljava/lang/String;)V

    const-string v1, "\u7537"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleGender(Ljava/lang/String;)V

    const-string v1, "38"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRolePower(Ljava/lang/String;)V

    const-string v2, "11"

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyRoleId(Ljava/lang/String;)V

    const-string v2, "\u5e2e\u4e3b"

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyRoleName(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setProfessionId(Ljava/lang/String;)V

    const-string v1, "\u6cd5\u5e08"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setProfession(Ljava/lang/String;)V

    const-string v1, "\u65e0"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setFriendlist(Ljava/lang/String;)V

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v1

    sget-object v2, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Lcom/bantuxiaomi/User;->setGameRoleInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    iget v1, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->jsonString:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LoginCallback(ILjava/lang/String;)V

    return-void

    :cond_2
    :goto_1
    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->jsonString:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-interface {v0, v1, p0}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LoginCallback(ILjava/lang/String;)V

    const-string p0, "\u5fc3\u60a6\u901a\u884c\u8bc1\u767b\u5f55\u5f02\u5e38 : uid  \u4e3a\u7a7a\u3002 "

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$onSuccess$1(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 2

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/xinyue/sdk/quick/XinyueUser$4$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/xinyue/sdk/quick/XinyueUser$4$$ExternalSyntheticLambda1;-><init>(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 3

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    const/4 v1, 0x0

    const-string v2, "{}"

    invoke-interface {v0, v1, v2}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LogoutCallback(ILjava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "uid"

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "token"

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "channelToken"

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getChannelToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Extend;->getChannelType()I

    move-result p1

    const-string v1, "channelCode"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    const-string p1, ""

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueUser$4$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyueUser$4$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->sdkLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method
