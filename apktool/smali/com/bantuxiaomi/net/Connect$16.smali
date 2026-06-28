.class final Lcom/bantuxiaomi/net/Connect$16;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/entity/LevelNode;Ljava/lang/String;)V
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

.field private final synthetic e:Lcom/bantuxiaomi/entity/GameRoleInfo;

.field private final synthetic f:Ljava/lang/String;

.field private final synthetic g:Lcom/bantuxiaomi/entity/LevelNode;

.field private final synthetic h:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/entity/LevelNode;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$16;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$16;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$16;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/bantuxiaomi/net/Connect$16;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/bantuxiaomi/net/Connect$16;->e:Lcom/bantuxiaomi/entity/GameRoleInfo;

    iput-object p6, p0, Lcom/bantuxiaomi/net/Connect$16;->f:Ljava/lang/String;

    iput-object p7, p0, Lcom/bantuxiaomi/net/Connect$16;->g:Lcom/bantuxiaomi/entity/LevelNode;

    iput-object p8, p0, Lcom/bantuxiaomi/net/Connect$16;->h:Ljava/lang/String;

    .line 629
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    .prologue
    const/16 v12, 0xa

    .line 634
    :try_start_0
    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$16;->c:Ljava/lang/String;

    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$16;->d:Ljava/lang/String;

    iget-object v6, p0, Lcom/bantuxiaomi/net/Connect$16;->e:Lcom/bantuxiaomi/entity/GameRoleInfo;

    iget-object v7, p0, Lcom/bantuxiaomi/net/Connect$16;->f:Ljava/lang/String;

    iget-object v8, p0, Lcom/bantuxiaomi/net/Connect$16;->g:Lcom/bantuxiaomi/entity/LevelNode;

    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$16;->h:Ljava/lang/String;

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    const-string v11, "uid"

    invoke-virtual {v10, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "username"

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "serverID"

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "serverName"

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "gameRoleName"

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "gameRoleID"

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "vipLevel"

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "gameRoleLevel"

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "gameRoleBalance"

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "sceneName"

    invoke-virtual {v10, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "type"

    invoke-virtual {v8}, Lcom/bantuxiaomi/entity/LevelNode;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "desc"

    invoke-virtual {v10, v4, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/bantuxiaomi/net/ApiResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    .line 636
    .local v3, "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getResult()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 638
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v4

    const-string v5, "success: gamescenario"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 655
    :goto_0
    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$16;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v4}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v4, v12}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 658
    .end local v3    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :goto_1
    return-void

    .line 640
    .restart local v3    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_0
    :try_start_1
    const-string v1, "\u672a\u77e5\u9519\u8bef"

    .line 641
    .local v1, "error":Ljava/lang/String;
    const-string v0, "-1"

    .line 644
    .local v0, "code":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 645
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "message"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 646
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 649
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "gamescenario failed, code = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", error = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 651
    .end local v0    # "code":Ljava/lang/String;
    .end local v1    # "error":Ljava/lang/String;
    .end local v3    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_0
    move-exception v2

    .line 652
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_2
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "gamescenario Exception = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 655
    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$16;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v4}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v4, v12}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 654
    .end local v2    # "ex":Ljava/lang/Exception;
    :catchall_0
    move-exception v4

    .line 655
    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$16;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v5}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v5

    invoke-virtual {v5, v12}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 656
    throw v4
.end method
