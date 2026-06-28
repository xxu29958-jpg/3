.class public Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IUserAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$AdapterHolder;
    }
.end annotation


# static fields
.field private static userInfo:Lcom/bantuxiaomi/entity/UserInfo;


# instance fields
.field miAccountInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

.field private final tag:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$mgetVerifiedInfo(Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;Landroid/app/Activity;Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getVerifiedInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/UserInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetuserInfo()Lcom/bantuxiaomi/entity/UserInfo;
    .locals 1

    sget-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->userInfo:Lcom/bantuxiaomi/entity/UserInfo;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputuserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 0

    sput-object p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->userInfo:Lcom/bantuxiaomi/entity/UserInfo;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, "channel.xiaomi"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->tag:Ljava/lang/String;

    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;
    .locals 1

    .line 160
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$AdapterHolder;->-$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object v0

    return-object v0
.end method

.method private getVerifiedInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 2

    .line 30
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    new-instance v1, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$1;

    invoke-direct {v1, p0, p2}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$1;-><init>(Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;Lcom/bantuxiaomi/entity/UserInfo;)V

    invoke-virtual {v0, p1, p2, v1}, Lcom/bantuxiaomi/net/Connect;->login(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/notifier/LoginNotifier;)V

    return-void
.end method


# virtual methods
.method public getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;
    .locals 0

    .line 152
    sget-object p1, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->userInfo:Lcom/bantuxiaomi/entity/UserInfo;

    return-object p1
.end method

.method public login(Landroid/app/Activity;)V
    .locals 3

    .line 75
    const-string v0, "login"

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    new-instance v2, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;

    invoke-direct {v2, p0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;-><init>(Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;Landroid/app/Activity;)V

    invoke-virtual {v0, p1, v2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miLogin(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 125
    const-string v0, "login Exception"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    invoke-static {p1}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 127
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->LOGIN:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {p1, v0}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    .line 128
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 129
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public logout(Landroid/app/Activity;)V
    .locals 2

    .line 137
    const-string p1, "logout"

    const-string v0, "channel.xiaomi"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 139
    :try_start_0
    sput-object p1, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->userInfo:Lcom/bantuxiaomi/entity/UserInfo;

    .line 140
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLogoutNotifier()Lcom/bantuxiaomi/notifier/LogoutNotifier;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 141
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLogoutNotifier()Lcom/bantuxiaomi/notifier/LogoutNotifier;

    move-result-object p1

    invoke-interface {p1}, Lcom/bantuxiaomi/notifier/LogoutNotifier;->onSuccess()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 144
    const-string v1, "logout Exception"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-static {p1}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 146
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->LOGOUT:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {p1, v0}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    return-void
.end method

.method public setGameRoleInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V
    .locals 0

    .line 171
    const-string p1, "channel.xiaomi"

    const-string p2, "setGameRoleInfo"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public silenceLogin(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
