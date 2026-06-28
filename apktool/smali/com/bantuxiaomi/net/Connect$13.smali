.class final Lcom/bantuxiaomi/net/Connect$13;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->login(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/notifier/LoginNotifier;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;

.field private final synthetic b:Landroid/content/Context;

.field private final synthetic c:Lcom/bantuxiaomi/entity/UserInfo;

.field private final synthetic d:Lcom/bantuxiaomi/notifier/LoginNotifier;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/notifier/LoginNotifier;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$13;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    iput-object p4, p0, Lcom/bantuxiaomi/net/Connect$13;->d:Lcom/bantuxiaomi/notifier/LoginNotifier;

    .line 396
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    .prologue
    const/16 v14, 0xa

    .line 402
    :try_start_0
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->b:Landroid/content/Context;

    iget-object v11, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v11}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v11

    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v12}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v12

    iget-object v13, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v13}, Lcom/bantuxiaomi/entity/UserInfo;->getToken()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v10, v11, v12, v13}, Lcom/bantuxiaomi/net/a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v7

    .line 404
    .local v7, "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->d:Lcom/bantuxiaomi/notifier/LoginNotifier;

    if-eqz v9, :cond_2

    .line 405
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getResult()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v9

    if-eqz v9, :cond_5

    .line 408
    :try_start_1
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getData()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 409
    .local v4, "json":Lorg/json/JSONObject;
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "uid"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setUID(Ljava/lang/String;)V

    .line 411
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "user_name"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setUserName(Ljava/lang/String;)V

    .line 412
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "user_token"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setToken(Ljava/lang/String;)V

    .line 414
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "token"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setChannelToken(Ljava/lang/String;)V

    .line 415
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "platform_username"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setPlatformUsername(Ljava/lang/String;)V

    .line 416
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "platform_uid"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setPlatformUid(Ljava/lang/String;)V

    .line 417
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "platform_password"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setPlatformPassword(Ljava/lang/String;)V

    .line 418
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "platform_status"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setPlatformStatus(Ljava/lang/String;)V

    .line 419
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "stopCreateRole"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setStopCreateRole(Z)V

    .line 420
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "stopCreateTime"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setStopCreateTime(Ljava/lang/String;)V

    .line 421
    const-string v9, "age"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 422
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "age from baseLib = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "age"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "age"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setAge(Ljava/lang/String;)V

    .line 426
    :cond_0
    const-string v9, "trade_percent"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 427
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "trade_percent from baseLib = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "trade_percent"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v9

    const-string v10, "trade_percent"

    const-string v11, "trade_percent"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    :cond_1
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "realName"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setRealName(Ljava/lang/String;)V

    .line 432
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "extra"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setExtra(Ljava/lang/String;)V

    .line 433
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const-string v10, "isAdult"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setIsAdult(Ljava/lang/String;)V

    .line 436
    const-string v9, "quickonly"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 438
    .local v3, "isQGPay":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "1"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 439
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const/4 v10, 0x1

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setIsQGPay(Ljava/lang/Boolean;)V

    .line 444
    :goto_0
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 445
    .local v5, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "notifier"

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->d:Lcom/bantuxiaomi/notifier/LoginNotifier;

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    const-string v9, "userInfo"

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    const-string v9, "channelType"

    const-string v10, "channelType"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    const-string v9, "messageTips"

    const-string v10, "messageTips"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v6

    .line 451
    .local v6, "msg":Landroid/os/Message;
    const/4 v9, 0x3

    iput v9, v6, Landroid/os/Message;->what:I

    .line 452
    iput-object v5, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 453
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 523
    .end local v3    # "isQGPay":Ljava/lang/String;
    .end local v4    # "json":Lorg/json/JSONObject;
    .end local v5    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v6    # "msg":Landroid/os/Message;
    :cond_2
    :goto_1
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9, v14}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 525
    .end local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :goto_2
    return-void

    .line 441
    .restart local v3    # "isQGPay":Ljava/lang/String;
    .restart local v4    # "json":Lorg/json/JSONObject;
    .restart local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_3
    :try_start_2
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    const/4 v10, 0x0

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/entity/UserInfo;->setIsQGPay(Ljava/lang/Boolean;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 456
    .end local v3    # "isQGPay":Ljava/lang/String;
    .end local v4    # "json":Lorg/json/JSONObject;
    :catch_0
    move-exception v2

    .line 457
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_3
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "login failed analyse json Exception = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 484
    .end local v2    # "ex":Ljava/lang/Exception;
    .end local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_1
    move-exception v2

    .line 485
    .restart local v2    # "ex":Ljava/lang/Exception;
    :try_start_4
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "login request failed, Exception = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 488
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->d:Lcom/bantuxiaomi/notifier/LoginNotifier;

    if-eqz v9, :cond_4

    .line 490
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 491
    .restart local v5    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v6

    .line 492
    .restart local v6    # "msg":Landroid/os/Message;
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v9}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v9

    const-string v10, "checkkey"

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 493
    const-string v9, "notifier"

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->d:Lcom/bantuxiaomi/notifier/LoginNotifier;

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 496
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 497
    const-string v10, "|||"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 498
    const-string v10, "|||"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->b:Landroid/content/Context;

    invoke-static {v10}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bantuxiaomi/utility/f;->a()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 499
    const-string v10, "|||"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v10}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 500
    const-string v10, "|||"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    iget-object v11, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v11}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v11

    const-string v12, "checkkey"

    invoke-virtual {v11, v12}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/bantuxiaomi/utility/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 501
    const-string v10, "|||"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v10}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 502
    const-string v10, "|||"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v10}, Lcom/bantuxiaomi/entity/UserInfo;->getToken()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 496
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 504
    .local v8, "token":Ljava/lang/String;
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v9, v8}, Lcom/bantuxiaomi/entity/UserInfo;->setToken(Ljava/lang/String;)V

    .line 506
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "login request failed try to success: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v11}, Lcom/bantuxiaomi/entity/UserInfo;->getToken()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    const-string v9, "userInfo"

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    const-string v9, "channelType"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    const-string v9, "messageTips"

    const-string v10, "baseLib connect time out"

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    const/4 v9, 0x3

    iput v9, v6, Landroid/os/Message;->what:I

    .line 518
    .end local v8    # "token":Ljava/lang/String;
    :goto_3
    iput-object v5, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 519
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 523
    .end local v5    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v6    # "msg":Landroid/os/Message;
    :cond_4
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9, v14}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_2

    .line 461
    .end local v2    # "ex":Ljava/lang/Exception;
    .restart local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_5
    :try_start_5
    const-string v1, "\u672a\u77e5\u9519\u8bef"

    .line 462
    .local v1, "error":Ljava/lang/String;
    const-string v0, "-1"

    .line 465
    .local v0, "code":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_6

    .line 466
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "message"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 467
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "id"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 470
    :cond_6
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 471
    .restart local v5    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "notifier"

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->d:Lcom/bantuxiaomi/notifier/LoginNotifier;

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    const-string v9, "error"

    invoke-virtual {v5, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    const-string v9, "trace"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "code="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 475
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v6

    .line 476
    .restart local v6    # "msg":Landroid/os/Message;
    const/4 v9, 0x4

    iput v9, v6, Landroid/os/Message;->what:I

    .line 477
    iput-object v5, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 479
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 481
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "login failed, code = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", error = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_1

    .line 522
    .end local v0    # "code":Ljava/lang/String;
    .end local v1    # "error":Ljava/lang/String;
    .end local v5    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v6    # "msg":Landroid/os/Message;
    .end local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catchall_0
    move-exception v9

    .line 523
    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v10}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v10

    invoke-virtual {v10, v14}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 524
    throw v9

    .line 512
    .restart local v2    # "ex":Ljava/lang/Exception;
    .restart local v5    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v6    # "msg":Landroid/os/Message;
    :cond_7
    :try_start_6
    const-string v9, "notifier"

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$13;->d:Lcom/bantuxiaomi/notifier/LoginNotifier;

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    const-string v9, "error"

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    const-string v9, "trace"

    invoke-virtual {v2}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    const/4 v9, 0x4

    iput v9, v6, Landroid/os/Message;->what:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_3
.end method
