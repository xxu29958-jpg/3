.class Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;
.super Ljava/lang/Object;
.source "SetGameRolePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qk/plugin/qkfx/SetGameRolePlugin;->callPlugin([Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;


# direct methods
.method constructor <init>(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;)Lcom/qk/plugin/qkfx/SetGameRolePlugin;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 12

    .prologue
    .line 51
    :try_start_0
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 53
    .local v3, "paramsMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "uid"

    iget-object v10, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v10}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$0(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/quicksdk/entity/UserInfo;

    move-result-object v10

    invoke-virtual {v10}, Lcom/quicksdk/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    const-string v9, "gameRoleID"

    iget-object v10, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v10}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$1(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/quicksdk/entity/GameRoleInfo;

    move-result-object v10

    invoke-virtual {v10}, Lcom/quicksdk/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    iget-object v9, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v9}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$2(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/quicksdk/net/Connect;

    move-result-object v9

    iget-object v10, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v10}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$3(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Landroid/app/Activity;

    move-result-object v10

    const-string v11, "/v2/sys/checkInfo"

    invoke-virtual {v9, v10, v11, v3}, Lcom/quicksdk/net/Connect;->extramsNetApi(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;)Lcom/quicksdk/net/ApiResult;

    move-result-object v4

    .line 56
    .local v4, "result":Lcom/quicksdk/net/ApiResult;, "Lcom/quicksdk/net/ApiResult<Lorg/json/JSONObject;>;"
    const-string v10, "plugin.qkfx"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v9, "checkInfo: "

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/quicksdk/net/ApiResult;->getData()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "  getStopCreateTime: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v11}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$0(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/quicksdk/entity/UserInfo;

    move-result-object v11

    invoke-virtual {v11}, Lcom/quicksdk/entity/UserInfo;->getStopCreateTime()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    invoke-virtual {v4}, Lcom/quicksdk/net/ApiResult;->getData()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    const-string v10, "sysInfo"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 59
    .local v7, "sysInfo":Lorg/json/JSONObject;
    invoke-virtual {v4}, Lcom/quicksdk/net/ApiResult;->getData()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    const-string v10, "roleInfo"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 60
    .local v8, "sysRole":Lorg/json/JSONObject;
    if-eqz v7, :cond_0

    if-eqz v8, :cond_0

    .line 61
    const-string v9, "createTime"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    int-to-long v0, v9

    .line 62
    .local v0, "crtime":J
    const-string v9, "createTime"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    int-to-long v5, v9

    .line 64
    .local v5, "stopCreateTime":J
    cmp-long v9, v0, v5

    if-lez v9, :cond_0

    .line 65
    iget-object v9, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v9}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$3(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Landroid/app/Activity;

    move-result-object v9

    new-instance v10, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1$1;

    invoke-direct {v10, p0}, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1$1;-><init>(Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;)V

    invoke-virtual {v9, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    .end local v0    # "crtime":J
    .end local v3    # "paramsMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v4    # "result":Lcom/quicksdk/net/ApiResult;, "Lcom/quicksdk/net/ApiResult<Lorg/json/JSONObject;>;"
    .end local v5    # "stopCreateTime":J
    .end local v7    # "sysInfo":Lorg/json/JSONObject;
    .end local v8    # "sysRole":Lorg/json/JSONObject;
    :cond_0
    :goto_0
    return-void

    .line 75
    :catch_0
    move-exception v2

    .line 76
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 77
    const-string v9, "plugin.qkfx"

    const-string v10, "request erro "

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
