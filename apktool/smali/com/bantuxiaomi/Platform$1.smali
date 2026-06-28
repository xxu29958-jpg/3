.class Lcom/bantuxiaomi/Platform$1;
.super Ljava/lang/Object;
.source "QuickSDK.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/Platform;->getSwitchAccountNotifier()Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/Platform;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/Platform;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/Platform$1;->a:Lcom/bantuxiaomi/Platform;

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lcom/bantuxiaomi/Platform$1;->a:Lcom/bantuxiaomi/Platform;

    invoke-static {v0}, Lcom/bantuxiaomi/Platform;->a(Lcom/bantuxiaomi/Platform;)Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Lcom/bantuxiaomi/Platform$1;->a:Lcom/bantuxiaomi/Platform;

    invoke-static {v0}, Lcom/bantuxiaomi/Platform;->a(Lcom/bantuxiaomi/Platform;)Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onCancel()V

    .line 251
    :cond_0
    return-void
.end method

.method public onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "trace"    # Ljava/lang/String;

    .prologue
    .line 255
    iget-object v0, p0, Lcom/bantuxiaomi/Platform$1;->a:Lcom/bantuxiaomi/Platform;

    invoke-static {v0}, Lcom/bantuxiaomi/Platform;->a(Lcom/bantuxiaomi/Platform;)Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/bantuxiaomi/Platform$1;->a:Lcom/bantuxiaomi/Platform;

    invoke-static {v0}, Lcom/bantuxiaomi/Platform;->a(Lcom/bantuxiaomi/Platform;)Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    :cond_0
    return-void
.end method

.method public onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 1
    .param p1, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;

    .prologue
    .line 241
    iget-object v0, p0, Lcom/bantuxiaomi/Platform$1;->a:Lcom/bantuxiaomi/Platform;

    invoke-static {v0}, Lcom/bantuxiaomi/Platform;->a(Lcom/bantuxiaomi/Platform;)Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 242
    iget-object v0, p0, Lcom/bantuxiaomi/Platform$1;->a:Lcom/bantuxiaomi/Platform;

    invoke-static {v0}, Lcom/bantuxiaomi/Platform;->a(Lcom/bantuxiaomi/Platform;)Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 244
    :cond_0
    return-void
.end method
