.class public final Lcom/bantuxiaomi/notifier/e;
.super Ljava/lang/Object;
.source "BasePayNotifier.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/PayNotifier;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib.BPN"


# instance fields
.field private b:Lcom/bantuxiaomi/notifier/PayNotifier;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/notifier/PayNotifier;)V
    .locals 1
    .param p1, "payNotifier"    # Lcom/bantuxiaomi/notifier/PayNotifier;

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    .line 19
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    .line 20
    return-void
.end method


# virtual methods
.method public final onCancel(Ljava/lang/String;)V
    .locals 6
    .param p1, "cpOrderID"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 39
    const-string v0, "BaseLib.BPN"

    const-string v1, "=>BPN onCancel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    if-eqz v0, :cond_0

    .line 41
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/notifier/PayNotifier;->onCancel(Ljava/lang/String;)V

    .line 45
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 47
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/Payment;->d:Z

    if-eqz v0, :cond_1

    .line 48
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 49
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iput-boolean v5, v0, Lcom/bantuxiaomi/Payment;->d:Z

    .line 52
    :cond_1
    return-void
.end method

.method public final onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "cpOrderID"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "trace"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 56
    const-string v0, "BaseLib.BPN"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>BPN onFailed message = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", trace = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    invoke-interface {v0, p1, p2, p3}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 64
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/Payment;->c:Z

    if-eqz v0, :cond_1

    .line 65
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 66
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iput-boolean v5, v0, Lcom/bantuxiaomi/Payment;->c:Z

    .line 68
    :cond_1
    return-void
.end method

.method public final onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "sdkOrderID"    # Ljava/lang/String;
    .param p2, "cpOrderID"    # Ljava/lang/String;
    .param p3, "extrasParams"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 24
    const-string v0, "BaseLib.BPN"

    const-string v1, "=>BPN onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    if-eqz v0, :cond_0

    .line 26
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/e;->b:Lcom/bantuxiaomi/notifier/PayNotifier;

    invoke-interface {v0, p1, p2, p3}, Lcom/bantuxiaomi/notifier/PayNotifier;->onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p2, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 31
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/Payment;->b:Z

    if-eqz v0, :cond_1

    .line 32
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    .line 33
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iput-boolean v5, v0, Lcom/bantuxiaomi/Payment;->b:Z

    .line 35
    :cond_1
    return-void
.end method
