.class final Lcom/bantuxiaomi/net/Connect$5;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->getGameRoleData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;

.field private final synthetic b:Landroid/content/Context;

.field private final synthetic c:Ljava/lang/String;

.field private final synthetic d:Ljava/lang/String;

.field private final synthetic e:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$5;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$5;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$5;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/bantuxiaomi/net/Connect$5;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    .line 1086
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    .prologue
    const/4 v13, 0x0

    .line 1090
    :try_start_0
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v9}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$5;->b:Landroid/content/Context;

    iget-object v11, p0, Lcom/bantuxiaomi/net/Connect$5;->c:Ljava/lang/String;

    iget-object v12, p0, Lcom/bantuxiaomi/net/Connect$5;->d:Ljava/lang/String;

    invoke-virtual {v9, v10, v11, v12}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v8

    .line 1091
    .local v8, "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    invoke-virtual {v8}, Lcom/bantuxiaomi/net/ApiResult;->getResult()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 1093
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1095
    .local v0, "bundle":Landroid/os/Bundle;
    :try_start_1
    invoke-virtual {v8}, Lcom/bantuxiaomi/net/ApiResult;->getData()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 1096
    .local v6, "json":Lorg/json/JSONObject;
    const-string v9, "created_at"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1097
    .local v2, "createTime":Ljava/lang/String;
    const-string v9, "createTime"

    invoke-virtual {v0, v9, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1098
    const-string v9, "isTrue"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 1099
    .local v5, "isTrue":Z
    const-string v9, "isTrue"

    invoke-virtual {v0, v9, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1108
    :try_start_2
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v7

    .line 1109
    .local v7, "msg":Landroid/os/Message;
    invoke-virtual {v7, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 1110
    const/4 v9, 0x1

    iput v9, v7, Landroid/os/Message;->what:I

    .line 1111
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9, v7}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1135
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v2    # "createTime":Ljava/lang/String;
    .end local v5    # "isTrue":Z
    .end local v6    # "json":Lorg/json/JSONObject;
    .end local v8    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :goto_0
    return-void

    .line 1100
    .end local v7    # "msg":Landroid/os/Message;
    .restart local v0    # "bundle":Landroid/os/Bundle;
    .restart local v8    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_0
    move-exception v4

    .line 1101
    .local v4, "ex":Ljava/lang/Exception;
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ggri failed analyse json Exception = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    invoke-static {v4}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 1103
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v7

    .line 1104
    .restart local v7    # "msg":Landroid/os/Message;
    const/4 v9, 0x0

    iput v9, v7, Landroid/os/Message;->what:I

    .line 1105
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9, v7}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 1128
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v4    # "ex":Ljava/lang/Exception;
    .end local v7    # "msg":Landroid/os/Message;
    .end local v8    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_1
    move-exception v4

    .line 1129
    .restart local v4    # "ex":Ljava/lang/Exception;
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ggri Exception = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1130
    invoke-static {v4}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 1131
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v7

    .line 1132
    .restart local v7    # "msg":Landroid/os/Message;
    iput v13, v7, Landroid/os/Message;->what:I

    .line 1133
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9, v7}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 1113
    .end local v4    # "ex":Ljava/lang/Exception;
    .end local v7    # "msg":Landroid/os/Message;
    .restart local v8    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_0
    :try_start_3
    const-string v3, "\u672a\u77e5\u9519\u8bef"

    .line 1114
    .local v3, "error":Ljava/lang/String;
    const-string v1, "-1"

    .line 1117
    .local v1, "code":Ljava/lang/String;
    invoke-virtual {v8}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 1118
    invoke-virtual {v8}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "message"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1119
    invoke-virtual {v8}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "id"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1122
    :cond_1
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v7

    .line 1123
    .restart local v7    # "msg":Landroid/os/Message;
    const/4 v9, 0x0

    iput v9, v7, Landroid/os/Message;->what:I

    .line 1124
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$5;->e:Landroid/os/Handler;

    invoke-virtual {v9, v7}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1125
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ggri failed, code = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", error = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_0
.end method
