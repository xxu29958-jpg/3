.class final Lcom/bantuxiaomi/net/Connect$14;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;

.field private final synthetic b:Landroid/content/Context;

.field private final synthetic c:Lcom/bantuxiaomi/entity/UserInfo;

.field private final synthetic d:Lcom/bantuxiaomi/entity/GameRoleInfo;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$14;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$14;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$14;->c:Lcom/bantuxiaomi/entity/UserInfo;

    iput-object p4, p0, Lcom/bantuxiaomi/net/Connect$14;->d:Lcom/bantuxiaomi/entity/GameRoleInfo;

    .line 533
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    .prologue
    const/16 v9, 0xa

    .line 538
    :try_start_0
    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$14;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v4}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;

    move-result-object v4

    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$14;->b:Landroid/content/Context;

    iget-object v6, p0, Lcom/bantuxiaomi/net/Connect$14;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/bantuxiaomi/net/Connect$14;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v7}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/bantuxiaomi/net/Connect$14;->d:Lcom/bantuxiaomi/entity/GameRoleInfo;

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v3

    .line 540
    .local v3, "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getResult()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 542
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v4

    const-string v5, "success: updateRole"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 559
    :goto_0
    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$14;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v4}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 561
    .end local v3    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :goto_1
    return-void

    .line 544
    .restart local v3    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_0
    :try_start_1
    const-string v1, "\u672a\u77e5\u9519\u8bef"

    .line 545
    .local v1, "error":Ljava/lang/String;
    const-string v0, "-1"

    .line 548
    .local v0, "code":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 549
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "message"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 550
    invoke-virtual {v3}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 553
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "updateRole failed, code = "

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

    .line 555
    .end local v0    # "code":Ljava/lang/String;
    .end local v1    # "error":Ljava/lang/String;
    .end local v3    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_0
    move-exception v2

    .line 556
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_2
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "updateRole Exception = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 559
    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$14;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v4}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 558
    .end local v2    # "ex":Ljava/lang/Exception;
    :catchall_0
    move-exception v4

    .line 559
    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$14;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v5}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v5

    invoke-virtual {v5, v9}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 560
    throw v4
.end method
