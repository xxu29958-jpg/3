.class final Lcom/bantuxiaomi/net/Connect$2;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/notifier/PayNotifier;)V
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

.field private final synthetic e:Ljava/lang/String;

.field private final synthetic f:Ljava/lang/String;

.field private final synthetic g:Lcom/bantuxiaomi/entity/OrderInfo;

.field private final synthetic h:Lcom/bantuxiaomi/entity/GameRoleInfo;

.field private final synthetic i:Ljava/lang/String;

.field private final synthetic j:Lcom/bantuxiaomi/notifier/PayNotifier;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/notifier/PayNotifier;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$2;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$2;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/bantuxiaomi/net/Connect$2;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/bantuxiaomi/net/Connect$2;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/bantuxiaomi/net/Connect$2;->f:Ljava/lang/String;

    iput-object p7, p0, Lcom/bantuxiaomi/net/Connect$2;->g:Lcom/bantuxiaomi/entity/OrderInfo;

    iput-object p8, p0, Lcom/bantuxiaomi/net/Connect$2;->h:Lcom/bantuxiaomi/entity/GameRoleInfo;

    iput-object p9, p0, Lcom/bantuxiaomi/net/Connect$2;->i:Ljava/lang/String;

    iput-object p10, p0, Lcom/bantuxiaomi/net/Connect$2;->j:Lcom/bantuxiaomi/notifier/PayNotifier;

    .line 788
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 19

    .prologue
    .line 793
    :try_start_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->b:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/net/Connect$2;->c:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/bantuxiaomi/net/Connect$2;->e:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/bantuxiaomi/net/Connect$2;->f:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/bantuxiaomi/net/Connect$2;->g:Lcom/bantuxiaomi/entity/OrderInfo;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/bantuxiaomi/net/Connect$2;->h:Lcom/bantuxiaomi/entity/GameRoleInfo;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/bantuxiaomi/net/Connect$2;->i:Ljava/lang/String;

    invoke-virtual/range {v1 .. v8}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v17

    .line 795
    .local v17, "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->j:Lcom/bantuxiaomi/notifier/PayNotifier;

    if-eqz v1, :cond_1

    .line 797
    invoke-virtual/range {v17 .. v17}, Lcom/bantuxiaomi/net/ApiResult;->getResult()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    if-eqz v1, :cond_3

    .line 800
    :try_start_1
    invoke-virtual/range {v17 .. v17}, Lcom/bantuxiaomi/net/ApiResult;->getData()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/json/JSONObject;

    .line 802
    .local v14, "json":Lorg/json/JSONObject;
    const-string v1, "order_id"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 807
    .local v18, "sdkOrderID":Ljava/lang/String;
    const-string v1, "channel_order_id"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 808
    .local v9, "channelOrderID":Ljava/lang/String;
    const-string v1, "channel_params"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 810
    .local v10, "channelParams":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 811
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "&"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 814
    :cond_0
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 815
    .local v15, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v1, "notifier"

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->j:Lcom/bantuxiaomi/notifier/PayNotifier;

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 816
    const-string v1, "sdkOrderID"

    move-object/from16 v0, v18

    invoke-virtual {v15, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 817
    const-string v1, "cpOrderID"

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->g:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 818
    const-string v1, "extrasParams"

    invoke-virtual {v15, v1, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 819
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v16

    .line 822
    .local v16, "msg":Landroid/os/Message;
    const/4 v1, 0x5

    :try_start_2
    move-object/from16 v0, v16

    iput v1, v0, Landroid/os/Message;->what:I

    .line 823
    move-object/from16 v0, v16

    iput-object v15, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 830
    :goto_0
    :try_start_3
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    move-object/from16 v0, v16

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 879
    .end local v9    # "channelOrderID":Ljava/lang/String;
    .end local v10    # "channelParams":Ljava/lang/String;
    .end local v14    # "json":Lorg/json/JSONObject;
    .end local v15    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v16    # "msg":Landroid/os/Message;
    .end local v18    # "sdkOrderID":Ljava/lang/String;
    :cond_1
    :goto_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 881
    .end local v17    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :goto_2
    return-void

    .line 827
    .restart local v9    # "channelOrderID":Ljava/lang/String;
    .restart local v10    # "channelParams":Ljava/lang/String;
    .restart local v14    # "json":Lorg/json/JSONObject;
    .restart local v15    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v16    # "msg":Landroid/os/Message;
    .restart local v17    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    .restart local v18    # "sdkOrderID":Ljava/lang/String;
    :catch_0
    move-exception v1

    const/4 v1, 0x5

    :try_start_4
    move-object/from16 v0, v16

    iput v1, v0, Landroid/os/Message;->what:I

    .line 828
    move-object/from16 v0, v16

    iput-object v15, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 831
    .end local v9    # "channelOrderID":Ljava/lang/String;
    .end local v10    # "channelParams":Ljava/lang/String;
    .end local v14    # "json":Lorg/json/JSONObject;
    .end local v15    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v16    # "msg":Landroid/os/Message;
    .end local v18    # "sdkOrderID":Ljava/lang/String;
    :catch_1
    move-exception v13

    .line 832
    .local v13, "ex":Ljava/lang/Exception;
    :try_start_5
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "p failed analyse json Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    invoke-static {v13}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 834
    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v13, v1}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    .line 860
    .end local v13    # "ex":Ljava/lang/Exception;
    .end local v17    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_2
    move-exception v13

    .line 861
    .restart local v13    # "ex":Ljava/lang/Exception;
    :try_start_6
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "p Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    invoke-static {v13}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 863
    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v13, v1}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    .line 865
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->j:Lcom/bantuxiaomi/notifier/PayNotifier;

    if-eqz v1, :cond_2

    .line 866
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 867
    .restart local v15    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v1, "notifier"

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->j:Lcom/bantuxiaomi/notifier/PayNotifier;

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 868
    const-string v1, "cpOrderID"

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->g:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 869
    const-string v1, "error"

    invoke-virtual {v13}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 870
    const-string v1, "trace"

    invoke-virtual {v13}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 872
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v16

    .line 873
    .restart local v16    # "msg":Landroid/os/Message;
    const/4 v1, 0x6

    move-object/from16 v0, v16

    iput v1, v0, Landroid/os/Message;->what:I

    .line 874
    move-object/from16 v0, v16

    iput-object v15, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 876
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    move-object/from16 v0, v16

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 879
    .end local v15    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v16    # "msg":Landroid/os/Message;
    :cond_2
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_2

    .line 837
    .end local v13    # "ex":Ljava/lang/Exception;
    .restart local v17    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_3
    :try_start_7
    const-string v12, "\u672a\u77e5\u9519\u8bef"

    .line 838
    .local v12, "error":Ljava/lang/String;
    const-string v11, "-1"

    .line 841
    .local v11, "code":Ljava/lang/String;
    invoke-virtual/range {v17 .. v17}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 842
    invoke-virtual/range {v17 .. v17}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "message"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 843
    invoke-virtual/range {v17 .. v17}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 846
    :cond_4
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 847
    .restart local v15    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v1, "notifier"

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->j:Lcom/bantuxiaomi/notifier/PayNotifier;

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 848
    const-string v1, "cpOrderID"

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->g:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 849
    const-string v1, "error"

    invoke-virtual {v15, v1, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 850
    const-string v1, "trace"

    invoke-virtual {v15, v1, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 852
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v16

    .line 853
    .restart local v16    # "msg":Landroid/os/Message;
    const/4 v1, 0x6

    move-object/from16 v0, v16

    iput v1, v0, Landroid/os/Message;->what:I

    .line 854
    move-object/from16 v0, v16

    iput-object v15, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 855
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v1

    move-object/from16 v0, v16

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 857
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "p failed, code = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", error = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto/16 :goto_1

    .line 878
    .end local v11    # "code":Ljava/lang/String;
    .end local v12    # "error":Ljava/lang/String;
    .end local v15    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v16    # "msg":Landroid/os/Message;
    .end local v17    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catchall_0
    move-exception v1

    .line 879
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/net/Connect$2;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v2}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 880
    throw v1
.end method
