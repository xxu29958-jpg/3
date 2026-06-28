.class final Lcom/bantuxiaomi/net/Connect$4;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;

.field private final synthetic b:Landroid/content/Context;

.field private final synthetic c:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$4;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$4;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$4;->c:Landroid/os/Handler;

    .line 1011
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    .prologue
    .line 1016
    :try_start_0
    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$4;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v12}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;

    move-result-object v12

    iget-object v13, p0, Lcom/bantuxiaomi/net/Connect$4;->b:Landroid/content/Context;

    invoke-virtual {v12, v13}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v7

    .line 1017
    .local v7, "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getResult()Z

    move-result v12

    if-eqz v12, :cond_2

    .line 1019
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1021
    .local v0, "bundle":Landroid/os/Bundle;
    :try_start_1
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getData()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 1022
    .local v5, "json":Lorg/json/JSONObject;
    const-string v12, "versionCode"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1023
    .local v9, "versionCode":Ljava/lang/String;
    const-string v12, "versionName"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1024
    .local v10, "versionName":Ljava/lang/String;
    const-string v12, "versionUrl"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1025
    .local v11, "versionUrl":Ljava/lang/String;
    const-string v12, "updateTime"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1026
    .local v8, "updateTime":Ljava/lang/String;
    const-string v12, "isMust"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1028
    .local v4, "isMust":Ljava/lang/String;
    const-string v12, "versionCode"

    const-string v13, ""

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    const-string v9, "1"

    .end local v9    # "versionCode":Ljava/lang/String;
    :cond_0
    invoke-virtual {v0, v12, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1029
    const-string v12, "versionName"

    invoke-virtual {v0, v12, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1030
    const-string v12, "versionUrl"

    invoke-virtual {v0, v12, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1031
    const-string v12, "updateTime"

    invoke-virtual {v0, v12, v8}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1032
    const-string v12, "isMust"

    invoke-virtual {v0, v12, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1034
    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$4;->c:Landroid/os/Handler;

    if-eqz v12, :cond_1

    .line 1035
    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$4;->c:Landroid/os/Handler;

    invoke-virtual {v12}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v6

    .line 1036
    .local v6, "msg":Landroid/os/Message;
    const/4 v12, 0x1

    iput v12, v6, Landroid/os/Message;->what:I

    .line 1037
    invoke-virtual {v6, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 1038
    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$4;->c:Landroid/os/Handler;

    invoke-virtual {v12, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1068
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v4    # "isMust":Ljava/lang/String;
    .end local v5    # "json":Lorg/json/JSONObject;
    .end local v6    # "msg":Landroid/os/Message;
    .end local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    .end local v8    # "updateTime":Ljava/lang/String;
    .end local v10    # "versionName":Ljava/lang/String;
    .end local v11    # "versionUrl":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void

    .line 1040
    .restart local v0    # "bundle":Landroid/os/Bundle;
    .restart local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_0
    move-exception v3

    .line 1041
    .local v3, "ex":Ljava/lang/Exception;
    :try_start_2
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "cv failed analyse json Exception = "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    invoke-static {v3}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 1056
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v3    # "ex":Ljava/lang/Exception;
    .end local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_1
    move-exception v3

    .line 1058
    .restart local v3    # "ex":Ljava/lang/Exception;
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "cv Exception = "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1060
    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$4;->c:Landroid/os/Handler;

    invoke-virtual {v12}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v6

    .line 1061
    .restart local v6    # "msg":Landroid/os/Message;
    const/4 v12, 0x7

    iput v12, v6, Landroid/os/Message;->what:I

    .line 1062
    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$4;->c:Landroid/os/Handler;

    invoke-virtual {v12, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1064
    invoke-static {v3}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 1045
    .end local v3    # "ex":Ljava/lang/Exception;
    .end local v6    # "msg":Landroid/os/Message;
    .restart local v7    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_2
    :try_start_3
    const-string v2, "\u672a\u77e5\u9519\u8bef"

    .line 1046
    .local v2, "error":Ljava/lang/String;
    const-string v1, "-1"

    .line 1049
    .local v1, "code":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v12

    if-eqz v12, :cond_3

    .line 1050
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "message"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1051
    invoke-virtual {v7}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "id"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1054
    :cond_3
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "cv failed, code = "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ", error = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_0
.end method
