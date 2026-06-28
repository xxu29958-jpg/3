.class public final Lcom/bantuxiaomi/notifier/c;
.super Ljava/lang/Object;
.source "BaseLoginNotifier.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/LoginNotifier;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib.BLIN"


# instance fields
.field private b:Lcom/bantuxiaomi/notifier/LoginNotifier;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/notifier/LoginNotifier;)V
    .locals 1
    .param p1, "loginNotifier"    # Lcom/bantuxiaomi/notifier/LoginNotifier;

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    .line 34
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    .line 35
    return-void
.end method

.method private a(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 72
    if-nez p1, :cond_0

    .line 73
    :try_start_0
    const-string v0, "BaseLib.BLIN"

    const-string v1, "=>CLR but activity is null error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :goto_0
    return-void

    .line 77
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v0

    new-instance v1, Lcom/bantuxiaomi/notifier/c$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/notifier/c$1;-><init>(Lcom/bantuxiaomi/notifier/c;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 98
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method


# virtual methods
.method public final onCancel()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 104
    const-string v0, "BaseLib.BLIN"

    const-string v1, "=>BLIN onCancel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onCancel()V

    .line 110
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 111
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/User;->c:Z

    if-eqz v0, :cond_1

    .line 112
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 113
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    iput-boolean v5, v0, Lcom/bantuxiaomi/User;->c:Z

    .line 117
    :cond_1
    return-void
.end method

.method public final onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "trace"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 121
    const-string v2, "BaseLib.BLIN"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "=>BLIN onFailed message = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", trace = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 124
    .local v0, "activity":Landroid/app/Activity;
    if-eqz p2, :cond_1

    const-string v2, "null"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 126
    const-string v2, "="

    invoke-virtual {p2, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 127
    .local v1, "index":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 129
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 132
    const-string v3, "30001"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 133
    if-eqz p1, :cond_1

    const-string v2, "null"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 135
    new-instance v2, Lcom/bantuxiaomi/notifier/c$2;

    invoke-direct {v2, p0, p1}, Lcom/bantuxiaomi/notifier/c$2;-><init>(Lcom/bantuxiaomi/notifier/c;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 185
    .end local v1    # "index":I
    :cond_0
    :goto_0
    return-void

    .line 173
    :cond_1
    iget-object v2, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    if-eqz v2, :cond_2

    .line 174
    iget-object v2, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    invoke-interface {v2, p1, p2}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    :cond_2
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v2

    sget-object v3, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v7

    const/4 v5, 0x1

    sget-object v6, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 180
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v2

    iget-boolean v2, v2, Lcom/bantuxiaomi/User;->b:Z

    if-eqz v2, :cond_0

    .line 181
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 182
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v2

    iput-boolean v7, v2, Lcom/bantuxiaomi/User;->b:Z

    goto :goto_0
.end method

.method public final onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 7
    .param p1, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;

    .prologue
    const/4 v6, 0x0

    .line 39
    const-string v1, "BaseLib.BLIN"

    const-string v2, "=>BLIN onSuccess"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bantuxiaomi/User;->setUserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 43
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 48
    .local v0, "activity":Landroid/app/Activity;
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v1

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v6

    const/4 v4, 0x1

    sget-object v5, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    aput-object p1, v3, v4

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 49
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v1

    iget-boolean v1, v1, Lcom/bantuxiaomi/User;->a:Z

    if-eqz v1, :cond_0

    .line 50
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 51
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v1

    iput-boolean v6, v1, Lcom/bantuxiaomi/User;->a:Z

    .line 55
    :cond_0
    iget-object v1, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    if-eqz v1, :cond_1

    .line 56
    iget-object v1, p0, Lcom/bantuxiaomi/notifier/c;->b:Lcom/bantuxiaomi/notifier/LoginNotifier;

    invoke-interface {v1, p1}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 59
    :cond_1
    if-nez v0, :cond_2

    :try_start_0
    const-string v1, "BaseLib.BLIN"

    const-string v2, "=>CLR but activity is null error"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :goto_0
    return-void

    .line 59
    :cond_2
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    new-instance v2, Lcom/bantuxiaomi/notifier/c$1;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/notifier/c$1;-><init>(Lcom/bantuxiaomi/notifier/c;)V

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-static {v1}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
