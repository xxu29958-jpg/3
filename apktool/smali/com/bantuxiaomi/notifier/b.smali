.class public final Lcom/bantuxiaomi/notifier/b;
.super Ljava/lang/Object;
.source "BaseInitNotifier.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/InitNotifier;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib.BIN"


# instance fields
.field private b:Lcom/bantuxiaomi/notifier/InitNotifier;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/notifier/InitNotifier;)V
    .locals 1
    .param p1, "initNotifier"    # Lcom/bantuxiaomi/notifier/InitNotifier;

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/notifier/b;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    .line 20
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/b;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    .line 21
    return-void
.end method


# virtual methods
.method public final onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "trace"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 42
    const-string v0, "BaseLib.BIN"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>BIN onFailed message = "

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

    .line 43
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/b;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/b;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/notifier/InitNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/Sdk;->b:Z

    if-eqz v0, :cond_1

    .line 47
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 48
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    iput-boolean v4, v0, Lcom/bantuxiaomi/Sdk;->b:Z

    .line 53
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 54
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v3

    aput-object v3, v2, v4

    const/4 v3, 0x1

    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->INIT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    .line 53
    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 55
    return-void
.end method

.method public final onSuccess()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 25
    const-string v0, "BaseLib.BIN"

    const-string v1, "=>BIN onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/b;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    if-eqz v0, :cond_0

    .line 27
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/b;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/InitNotifier;->onSuccess()V

    .line 29
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/Sdk;->a:Z

    if-eqz v0, :cond_1

    .line 30
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 31
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    iput-boolean v4, v0, Lcom/bantuxiaomi/Sdk;->a:Z

    .line 36
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 37
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v3

    aput-object v3, v2, v4

    const/4 v3, 0x1

    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->INIT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    .line 36
    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 38
    return-void
.end method
