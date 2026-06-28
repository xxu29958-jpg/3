.class public final Lcom/bantuxiaomi/notifier/f;
.super Ljava/lang/Object;
.source "BaseSwitchAccountNotifier.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib.BSAN"


# instance fields
.field private b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;)V
    .locals 1
    .param p1, "switchAccountNotifier"    # Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    .line 25
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    .line 26
    return-void
.end method


# virtual methods
.method public final onCancel()V
    .locals 2

    .prologue
    .line 41
    const-string v0, "BaseLib.BSAN"

    const-string v1, "=>BSAN onCancel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    if-eqz v0, :cond_0

    .line 43
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;->onCancel()V

    .line 45
    :cond_0
    return-void
.end method

.method public final onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "trace"    # Ljava/lang/String;

    .prologue
    .line 49
    const-string v0, "BaseLib.BSAN"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>BSAN onFailed message = "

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

    .line 50
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    :cond_0
    return-void
.end method

.method public final onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 2
    .param p1, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;

    .prologue
    .line 30
    const-string v0, "BaseLib.BSAN"

    const-string v1, "=>BSAN onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/User;->setUserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 34
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lcom/bantuxiaomi/notifier/f;->b:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;->onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 37
    :cond_0
    return-void
.end method
