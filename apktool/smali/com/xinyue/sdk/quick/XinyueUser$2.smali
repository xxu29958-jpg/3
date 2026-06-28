.class Lcom/xinyue/sdk/quick/XinyueUser$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/bantuxiaomi/notifier/LoginNotifier;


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
    .locals 5

    const-string v0, "uid"

    const-string v1, "token"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "code"

    iget v4, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "message"

    iget-object v4, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget v3, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/xinyue/sdk/quick/XinyueUser;->access$002(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xinyue/sdk/quick/XinyueUser;->access$102(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->access$100()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "\u5fc3\u60a6\u901a\u884c\u8bc1\u767b\u5f55\u5f02\u5e38 : "

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    iget v1, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->jsonString:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LoginCallback(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$onSuccess$1(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 2

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/xinyue/sdk/quick/XinyueUser$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/xinyue/sdk/quick/XinyueUser$2$$ExternalSyntheticLambda0;-><init>(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 4

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    const-string v1, "\u7528\u6237\u53d6\u6d88\u767b\u5f55"

    const-string v2, ""

    const/4 v3, 0x1

    invoke-static {v3, v1, v2}, Lcom/xinyue/sdk/quick/XinyueUser;->messageToJson(ILjava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LoginCallback(ILjava/lang/String;)V

    return-void
.end method

.method public onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object p2, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u767b\u5f55\u5931\u8d25 : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Lcom/xinyue/sdk/quick/XinyueUser;->messageToJson(ILjava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v1, p1}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LoginCallback(ILjava/lang/String;)V

    return-void
.end method

.method public onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "quick \u767b\u5f55\u6210\u529f "

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[Xinyue]"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueUser$2$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyueUser$2$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->sdkLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method
