.class final Lcom/bantuxiaomi/net/Connect$12;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$12;->a:Lcom/bantuxiaomi/net/Connect;

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    .prologue
    const/16 v11, 0xa

    .line 306
    :try_start_0
    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$12;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v5}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bantuxiaomi/net/a;->b()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v2

    .line 307
    .local v2, "res":Lcom/quickjoy/lib/jkhttp/Response;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "trueNameCheck"

    invoke-virtual {v5, v6}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "jzyx"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 308
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    div-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "logReport"

    const-string v7, "1"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "status"

    const-string v7, "1"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "checkLoginTime"

    const-string v7, "1"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "checkPayTime"

    const-string v7, "1"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "loginLimit"

    const-string v7, "5400"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "checkLoginArea"

    const-string v7, "1"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "payLimit"

    const-string v7, "1"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "loginTips"

    .line 318
    const-string v7, "\u6839\u636e\u56fd\u5bb6\u65b0\u95fb\u51fa\u7248\u603b\u7f72\u89c4\u5b9a\uff0c\u4e3a\u4fdd\u62a4\u672a\u6210\u5e74\u4eba\u8eab\u5fc3\u5065\u5eb7\uff0c\u9632\u6b62\u6c89\u8ff7\u6e38\u620f\u3002\u5f53\u524d\u65f6\u523b\u60a8\u7684\u8d26\u53f7\u5df2\u4e0d\u80fd\u7ee7\u7eed\u6e38\u620f\uff0c\u8bf7\u60a8\u4e0b\u7ebf\u4f11\u606f\uff0c\u6211\u4eec\u5c06\u4e8e\u660e\u65e58\u65f6\u81f322\u65f6\u7ee7\u7eed\u4e3a\u60a8\u6e38\u620f\u670d\u52a1\u3002"

    .line 317
    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    .line 321
    const-string v6, "payTips"

    .line 322
    const-string v7, "\u6839\u636e\u56fd\u5bb6\u65b0\u95fb\u51fa\u7248\u603b\u7f72\u89c4\u5b9a\uff0c\u4e3a\u4fdd\u62a4\u672a\u6210\u5e74\u4eba\u8eab\u5fc3\u5065\u5eb7\uff0c\u9632\u6b62\u6c89\u8ff7\u6e38\u620f\u30028\u5468\u5c81\u4ee5\u4e0a\u672a\u6ee116\u5468\u5c81\u7684\u672a\u6210\u5e74\u4eba\u5355\u6b21\u4ed8\u8d39\u4e0d\u5f97\u8d85\u8fc750\u5143\u4eba\u6c11\u5e01\uff0c\u6708\u5ea6\u7d2f\u8ba1\u4ed8\u8d39\u4e0d\u5f97\u8d85\u8fc7200\u5143\u4eba\u6c11\u5e01\uff0c16\u5468\u5c81\u7684\u672a\u6210\u5e74\u4eba\uff0c\u5355\u6b21\u4ed8\u8d39\u4e0d\u5f97\u8d85\u8fc7100\u5143\u4eba\u6c11\u5e01\uff0c\u6708\u5ea6\u4ed8\u8d39\u4e0d\u5f97\u8d85\u8fc7400\u5143\u4eba\u6c11\u5e01\u3002\u6211\u4eec\u5c06\u6309\u6b64\u89c4\u5b9a\u9650\u5236\u60a8\u7684\u4ed8\u8d39\u884c\u4e3a\u3002"

    .line 321
    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    :goto_0
    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$12;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v5}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v5

    invoke-virtual {v5, v11}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 361
    .end local v2    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    :goto_1
    return-void

    .line 324
    .restart local v2    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Response;->getHeaders()Lcom/quickjoy/lib/jkhttp/Headers;

    move-result-object v5

    const-string v6, "timestamp"

    invoke-virtual {v5, v6}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 325
    .local v4, "timestamp":Ljava/lang/String;
    const-string v5, "Plugin"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "timestamp in  mom:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    if-eqz v4, :cond_1

    const-string v5, ""

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 327
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    .line 330
    :cond_2
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "timestamp"

    invoke-virtual {v5, v6, v4}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Response;->getResponseCode()I

    move-result v5

    const/16 v6, 0xc8

    if-ne v5, v6, :cond_3

    .line 332
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Response;->asString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 333
    .local v3, "response":Lorg/json/JSONObject;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "logReport"

    const-string v7, "logReport"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    const-string v5, "realname"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 335
    .local v1, "realname":Lorg/json/JSONObject;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "status"

    const-string v7, "status"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "checkLoginTime"

    const-string v7, "checkLoginTime"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "checkPayTime"

    const-string v7, "checkPayTime"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "loginLimit"

    const-string v7, "loginLimit"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "checkLoginArea"

    const-string v7, "checkLoginArea"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "payLimit"

    const-string v7, "payLimit"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "loginTips"

    const-string v7, "loginTips"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "payTips"

    const-string v7, "payTips"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 351
    .end local v1    # "realname":Lorg/json/JSONObject;
    .end local v2    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    .end local v3    # "response":Lorg/json/JSONObject;
    .end local v4    # "timestamp":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 352
    .local v0, "ex":Ljava/lang/Exception;
    :try_start_2
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "getRealNameConfig Exception = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "logReport"

    const-string v7, "0"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "status"

    const-string v7, "0"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 358
    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$12;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v5}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v5

    invoke-virtual {v5, v11}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_1

    .line 344
    .end local v0    # "ex":Ljava/lang/Exception;
    .restart local v2    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    .restart local v4    # "timestamp":Ljava/lang/String;
    :cond_3
    :try_start_3
    const-string v5, "quicksdk"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "getRealNameConfig response code:  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Response;->getResponseCode()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "logReport"

    const-string v7, "0"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    const-string v6, "status"

    const-string v7, "0"

    invoke-virtual {v5, v6, v7}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_0

    .line 357
    .end local v2    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    .end local v4    # "timestamp":Ljava/lang/String;
    :catchall_0
    move-exception v5

    .line 358
    iget-object v6, p0, Lcom/bantuxiaomi/net/Connect$12;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v6}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v6

    invoke-virtual {v6, v11}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 359
    throw v5
.end method
