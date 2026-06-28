.class public final Lcom/bantuxiaomi/notifier/d;
.super Ljava/lang/Object;
.source "BaseLogoutNotifier.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/LogoutNotifier;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib.BLON"


# instance fields
.field private b:Lcom/bantuxiaomi/notifier/LogoutNotifier;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/notifier/LogoutNotifier;)V
    .locals 1
    .param p1, "logoutNotifier"    # Lcom/bantuxiaomi/notifier/LogoutNotifier;

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/notifier/d;->b:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    .line 21
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/d;->b:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    .line 22
    return-void
.end method


# virtual methods
.method public final onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "trace"    # Ljava/lang/String;

    .prologue
    .line 40
    const-string v0, "BaseLib.BLON"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>BLON onFailed message = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", trace = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/d;->b:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/d;->b:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/notifier/LogoutNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGOUT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 47
    return-void
.end method

.method public final onSuccess()V
    .locals 5

    .prologue
    .line 26
    const-string v0, "BaseLib.BLON"

    const-string v1, "=>BLON onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/User;->setUserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 29
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/d;->b:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    if-eqz v0, :cond_0

    .line 30
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/d;->b:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/LogoutNotifier;->onSuccess()V

    .line 34
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 35
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/net/Connect;->b()V

    .line 36
    return-void
.end method
