.class public final Lcom/bantuxiaomi/notifier/a;
.super Ljava/lang/Object;
.source "BaseExitNotifier.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/ExitNotifier;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib.BEN"


# instance fields
.field private b:Lcom/bantuxiaomi/notifier/ExitNotifier;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/notifier/ExitNotifier;)V
    .locals 1
    .param p1, "exitNotifier"    # Lcom/bantuxiaomi/notifier/ExitNotifier;

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/notifier/a;->b:Lcom/bantuxiaomi/notifier/ExitNotifier;

    .line 17
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/a;->b:Lcom/bantuxiaomi/notifier/ExitNotifier;

    .line 18
    return-void
.end method


# virtual methods
.method public final onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "trace"    # Ljava/lang/String;

    .prologue
    .line 33
    const-string v0, "BaseLib.BEN"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>BEN onFailed message = "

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

    .line 34
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/a;->b:Lcom/bantuxiaomi/notifier/ExitNotifier;

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/a;->b:Lcom/bantuxiaomi/notifier/ExitNotifier;

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_0
    return-void
.end method

.method public final onSuccess()V
    .locals 3

    .prologue
    .line 22
    const-string v0, "BaseLib.BEN"

    const-string v1, "=>BEN onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 24
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->b()V

    .line 25
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/a;->b:Lcom/bantuxiaomi/notifier/ExitNotifier;

    if-eqz v0, :cond_0

    .line 26
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/a;->b:Lcom/bantuxiaomi/notifier/ExitNotifier;

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onSuccess()V

    .line 29
    :cond_0
    return-void
.end method
