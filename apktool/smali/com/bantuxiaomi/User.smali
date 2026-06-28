.class public Lcom/bantuxiaomi/User;
.super Ljava/lang/Object;
.source "User.java"


# static fields
.field private static final d:Ljava/lang/String; = "BaseLib.User"

.field private static e:Lcom/bantuxiaomi/User;


# instance fields
.field public a:Z

.field public b:Z

.field public c:Z

.field private f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

.field private g:Lcom/bantuxiaomi/entity/UserInfo;

.field private h:Z

.field private i:Z

.field private j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 28
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/User;->e:Lcom/bantuxiaomi/User;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object v1, p0, Lcom/bantuxiaomi/User;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 30
    iput-object v1, p0, Lcom/bantuxiaomi/User;->g:Lcom/bantuxiaomi/entity/UserInfo;

    .line 31
    iput-boolean v0, p0, Lcom/bantuxiaomi/User;->h:Z

    .line 32
    iput-boolean v0, p0, Lcom/bantuxiaomi/User;->a:Z

    .line 33
    iput-boolean v0, p0, Lcom/bantuxiaomi/User;->b:Z

    .line 34
    iput-boolean v0, p0, Lcom/bantuxiaomi/User;->c:Z

    .line 35
    iput-boolean v0, p0, Lcom/bantuxiaomi/User;->i:Z

    .line 36
    iput-boolean v0, p0, Lcom/bantuxiaomi/User;->j:Z

    .line 42
    invoke-static {}, Lcom/bantuxiaomi/utility/a;->a()Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/User;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 43
    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/User;
    .locals 1

    .prologue
    .line 51
    sget-object v0, Lcom/bantuxiaomi/User;->e:Lcom/bantuxiaomi/User;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Lcom/bantuxiaomi/User;

    invoke-direct {v0}, Lcom/bantuxiaomi/User;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/User;->e:Lcom/bantuxiaomi/User;

    .line 54
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/User;->e:Lcom/bantuxiaomi/User;

    return-object v0
.end method


# virtual methods
.method public chatfilter(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;)V
    .locals 7
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p5, "message"    # Ljava/lang/String;

    .prologue
    .line 190
    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 197
    :goto_0
    return-void

    .line 191
    :catch_0
    move-exception v6

    .line 192
    .local v6, "ex":Ljava/lang/Exception;
    const-string v0, "BaseLib.User"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>message Exception = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    invoke-static {v6}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 194
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->CHATFILTER:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v6, v0}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_0
.end method

.method public doLogin(Landroid/app/Activity;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    invoke-virtual {p0}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v1

    if-eqz v1, :offline_login_done

    invoke-interface {v1, v0}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V

    :offline_login_done
    return-void

    .line 85
    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/net/Connect;->c()V

    .line 87
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v1

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 88
    aput-object p1, v3, v4

    .line 87
    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 89
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/AppConfig;->getIsCloseServer()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1

    .line 90
    iget-boolean v1, p0, Lcom/bantuxiaomi/User;->h:Z

    if-eqz v1, :cond_0

    .line 91
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bantuxiaomi/User;->h:Z

    .line 96
    :cond_0
    iget-object v1, p0, Lcom/bantuxiaomi/User;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v1}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtUser()Lcom/bantuxiaomi/apiadapter/IUserAdapter;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bantuxiaomi/apiadapter/IUserAdapter;->login(Landroid/app/Activity;)V

    .line 116
    :goto_0
    return-void

    .line 98
    :cond_1
    const-string v1, "BaseLib.User"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "=>doLogin server colsed, msg = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getColseServerMsg()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 98
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    new-instance v1, Lcom/bantuxiaomi/User$1;

    invoke-direct {v1, p0, p1}, Lcom/bantuxiaomi/User$1;-><init>(Lcom/bantuxiaomi/User;Landroid/app/Activity;)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 110
    :catch_0
    move-exception v0

    .line 111
    .local v0, "ex":Ljava/lang/Exception;
    const-string v1, "BaseLib.User"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "=>doLogin Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 113
    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->LOGIN:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v0, v1}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_0
.end method

.method public gamescenario(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/entity/LevelNode;Ljava/lang/String;)V
    .locals 9
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "username"    # Ljava/lang/String;
    .param p4, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p5, "sceneName"    # Ljava/lang/String;
    .param p6, "type"    # Lcom/bantuxiaomi/entity/LevelNode;
    .param p7, "desc"    # Ljava/lang/String;

    .prologue
    .line 170
    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/entity/LevelNode;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    :goto_0
    return-void

    .line 171
    :catch_0
    move-exception v8

    .line 172
    .local v8, "ex":Ljava/lang/Exception;
    const-string v0, "BaseLib.User"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>gamescenario Exception = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    invoke-static {v8}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 174
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->GAMESCENARIO:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v8, v0}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_0
.end method

.method public getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;
    .locals 1

    .prologue
    .line 217
    iget-object v0, p0, Lcom/bantuxiaomi/User;->g:Lcom/bantuxiaomi/entity/UserInfo;

    if-nez v0, :offline_get_user_done

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->createOfflineUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/User;->g:Lcom/bantuxiaomi/entity/UserInfo;

    :offline_get_user_done
    return-object v0
.end method

.method public getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 207
    iget-object v0, p0, Lcom/bantuxiaomi/User;->g:Lcom/bantuxiaomi/entity/UserInfo;

    if-nez v0, :offline_get_user_activity_done

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->createOfflineUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/User;->g:Lcom/bantuxiaomi/entity/UserInfo;

    :offline_get_user_activity_done
    return-object v0
.end method

.method public isLogin(Landroid/app/Activity;)Z
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 237
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public login(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 70
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/User;->doLogin(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :goto_0
    return-void

    .line 71
    :catch_0
    move-exception v0

    .line 72
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "BaseLib.User"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "=>User.login erro, msg = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/User;->doLogin(Landroid/app/Activity;)V

    goto :goto_0
.end method

.method public logout(Landroid/app/Activity;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 248
    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v1

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 249
    aput-object p1, v3, v4

    .line 248
    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 250
    iget-boolean v1, p0, Lcom/bantuxiaomi/User;->i:Z

    if-eqz v1, :cond_0

    .line 251
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 252
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bantuxiaomi/User;->i:Z

    .line 255
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v1

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/bantuxiaomi/Payment;->a:Z

    .line 256
    iget-object v1, p0, Lcom/bantuxiaomi/User;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v1}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtUser()Lcom/bantuxiaomi/apiadapter/IUserAdapter;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bantuxiaomi/apiadapter/IUserAdapter;->logout(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 262
    :goto_0
    return-void

    .line 257
    :catch_0
    move-exception v0

    .line 258
    .local v0, "ex":Ljava/lang/Exception;
    const-string v1, "BaseLib.User"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "=>doLogout Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 260
    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->LOGOUT:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v0, v1}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_0
.end method

.method public setGameRoleInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p3, "createRole"    # Z

    .prologue
    .line 128
    :try_start_0
    invoke-static {p2}, Lcom/bantuxiaomi/utility/i;->a(Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 129
    const-string v2, "BaseLib.User"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setGameRoleInfo: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v1

    .line 131
    .local v1, "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    if-eqz v1, :cond_2

    .line 132
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v2

    invoke-virtual {v2, p1, v1, p2}, Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 137
    :goto_0
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 138
    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/bantuxiaomi/ex/ExCollector;->c:Ljava/lang/String;

    .line 139
    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/bantuxiaomi/ex/ExCollector;->b:Ljava/lang/String;

    .line 141
    :cond_0
    if-eqz p3, :cond_1

    iget-boolean v2, p0, Lcom/bantuxiaomi/User;->j:Z

    if-eqz v2, :cond_1

    .line 142
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 143
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/bantuxiaomi/User;->j:Z

    .line 145
    :cond_1
    iget-object v2, p0, Lcom/bantuxiaomi/User;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v2}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtUser()Lcom/bantuxiaomi/apiadapter/IUserAdapter;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lcom/bantuxiaomi/apiadapter/IUserAdapter;->setGameRoleInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V

    .line 147
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v2

    sget-object v3, Lcom/bantuxiaomi/plugin/PluginNode;->SET_GAME_ROLE:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 148
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    aput-object p2, v4, v5

    const/4 v5, 0x2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v4, v5

    .line 147
    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 154
    .end local v1    # "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    :goto_1
    return-void

    .line 134
    .restart local v1    # "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    :cond_2
    const-string v2, "BaseLib.User"

    const-string v3, "\u7528\u6237\u672a\u767b\u9646\uff0c\u65e0\u6cd5\u66f4\u65b0RoleInfo"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 149
    .end local v1    # "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    :catch_0
    move-exception v0

    .line 150
    .local v0, "ex":Ljava/lang/Exception;
    const-string v2, "BaseLib.User"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "=>setGameRoleInfo Exception = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 152
    sget-object v2, Lcom/bantuxiaomi/ex/ExNode;->LOGIN:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v0, v2}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_1
.end method

.method public setUserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 0
    .param p1, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;

    .prologue
    .line 227
    iput-object p1, p0, Lcom/bantuxiaomi/User;->g:Lcom/bantuxiaomi/entity/UserInfo;

    .line 228
    return-void
.end method
