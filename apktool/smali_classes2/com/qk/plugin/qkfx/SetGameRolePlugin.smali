.class public Lcom/qk/plugin/qkfx/SetGameRolePlugin;
.super Ljava/lang/Object;
.source "SetGameRolePlugin.java"

# interfaces
.implements Lcom/quicksdk/plugin/IPlugin;


# instance fields
.field private activity:Landroid/app/Activity;

.field private connect:Lcom/quicksdk/net/Connect;

.field private dialog:Lcom/qk/plugin/qkfx/AlertDialog;

.field handelHandler:Landroid/os/Handler;

.field private roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

.field private userInfo:Lcom/quicksdk/entity/UserInfo;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->dialog:Lcom/qk/plugin/qkfx/AlertDialog;

    .line 23
    iput-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    .line 25
    iput-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->activity:Landroid/app/Activity;

    .line 27
    iput-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    .line 31
    invoke-static {}, Lcom/quicksdk/net/Connect;->getInstance()Lcom/quicksdk/net/Connect;

    move-result-object v0

    iput-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->connect:Lcom/quicksdk/net/Connect;

    .line 19
    return-void
.end method

.method static synthetic access$0(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/quicksdk/entity/UserInfo;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    return-object v0
.end method

.method static synthetic access$1(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/quicksdk/entity/GameRoleInfo;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    return-object v0
.end method

.method static synthetic access$2(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/quicksdk/net/Connect;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->connect:Lcom/quicksdk/net/Connect;

    return-object v0
.end method

.method static synthetic access$3(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$4(Lcom/qk/plugin/qkfx/SetGameRolePlugin;Lcom/qk/plugin/qkfx/AlertDialog;)V
    .locals 0

    .prologue
    .line 21
    iput-object p1, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->dialog:Lcom/qk/plugin/qkfx/AlertDialog;

    return-void
.end method

.method static synthetic access$5(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/qk/plugin/qkfx/AlertDialog;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->dialog:Lcom/qk/plugin/qkfx/AlertDialog;

    return-object v0
.end method


# virtual methods
.method public varargs callPlugin([Ljava/lang/Object;)V
    .locals 8
    .param p1, "objects"    # [Ljava/lang/Object;

    .prologue
    .line 35
    const-string v5, "plugin.qkfx"

    const-string v6, "call SetGameRolePlugin"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    invoke-static {}, Lcom/quicksdk/User;->getInstance()Lcom/quicksdk/User;

    move-result-object v5

    invoke-virtual {v5}, Lcom/quicksdk/User;->getUserInfo()Lcom/quicksdk/entity/UserInfo;

    move-result-object v5

    iput-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    .line 39
    :try_start_0
    invoke-static {}, Lcom/quicksdk/utility/AppConfig;->getInstance()Lcom/quicksdk/utility/AppConfig;

    move-result-object v5

    const-string v6, "trueNameCheck"

    invoke-virtual {v5, v6}, Lcom/quicksdk/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "happilygame"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 40
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    invoke-virtual {v5}, Lcom/quicksdk/entity/UserInfo;->isStopCreateRole()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->dialog:Lcom/qk/plugin/qkfx/AlertDialog;

    if-nez v5, :cond_1

    .line 42
    const/4 v5, 0x0

    aget-object v5, p1, v5

    check-cast v5, Landroid/app/Activity;

    iput-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->activity:Landroid/app/Activity;

    .line 43
    const/4 v5, 0x1

    aget-object v5, p1, v5

    check-cast v5, Lcom/quicksdk/entity/GameRoleInfo;

    iput-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    .line 45
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;

    invoke-direct {v6, p0}, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;-><init>(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)V

    invoke-direct {v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 83
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 135
    :cond_0
    :goto_0
    return-void

    .line 88
    :cond_1
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    if-nez v5, :cond_2

    .line 89
    const-string v5, "plugin.qkfx"

    const-string v6, "userInfo = null "

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 130
    :catch_0
    move-exception v2

    .line 131
    .local v2, "e":Ljava/lang/Exception;
    const-string v5, "plugin.qkfx"

    const-string v6, "\u89e3\u6790createTime\u5931\u8d25"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 92
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_2
    :try_start_1
    const-string v5, "plugin.qkfx"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "userInfo.isStopCreateRole()  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    invoke-virtual {v7}, Lcom/quicksdk/entity/UserInfo;->isStopCreateRole()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 97
    :cond_3
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    invoke-virtual {v5}, Lcom/quicksdk/entity/UserInfo;->isStopCreateRole()Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->dialog:Lcom/qk/plugin/qkfx/AlertDialog;

    if-nez v5, :cond_5

    .line 99
    const/4 v5, 0x0

    aget-object v5, p1, v5

    check-cast v5, Landroid/app/Activity;

    iput-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->activity:Landroid/app/Activity;

    .line 100
    const/4 v5, 0x1

    aget-object v5, p1, v5

    check-cast v5, Lcom/quicksdk/entity/GameRoleInfo;

    iput-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    .line 102
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->activity:Landroid/app/Activity;

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    invoke-virtual {v5}, Lcom/quicksdk/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    invoke-virtual {v5}, Lcom/quicksdk/entity/GameRoleInfo;->getRoleCreateTime()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 103
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    invoke-virtual {v5}, Lcom/quicksdk/entity/GameRoleInfo;->getRoleCreateTime()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 105
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->roleInfo:Lcom/quicksdk/entity/GameRoleInfo;

    invoke-virtual {v5}, Lcom/quicksdk/entity/GameRoleInfo;->getRoleCreateTime()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    int-to-long v0, v5

    .line 106
    .local v0, "crtime":J
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->userInfo:Lcom/quicksdk/entity/UserInfo;

    invoke-virtual {v5}, Lcom/quicksdk/entity/UserInfo;->getStopCreateTime()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    int-to-long v3, v5

    .line 107
    .local v3, "stopCreateTime":J
    const-string v5, "plugin.qkfx"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u7981\u6b62\u65f6\u95f4   stopCreateTime\uff1a "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  \u521b\u89d2\u65f6\u95f4\uff1a "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    cmp-long v5, v0, v3

    if-lez v5, :cond_0

    .line 109
    iget-object v5, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->activity:Landroid/app/Activity;

    new-instance v6, Lcom/qk/plugin/qkfx/SetGameRolePlugin$2;

    invoke-direct {v6, p0}, Lcom/qk/plugin/qkfx/SetGameRolePlugin$2;-><init>(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 120
    .end local v0    # "crtime":J
    .end local v3    # "stopCreateTime":J
    :cond_4
    const-string v5, "plugin.qkfx"

    const-string v6, "\u65e0\u6cd5\u83b7\u53d6\u5230roleInfo\u4e2d\u7684\u6570\u636e"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 123
    :cond_5
    const-string v5, "plugin.qkfx"

    const-string v6, "erro "

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method
