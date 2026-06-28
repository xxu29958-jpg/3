.class final Lcom/bantuxiaomi/apiadapter/channel/check/i$1;
.super Ljava/lang/Object;
.source "CheckTool.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/i;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/i;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/i;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/i$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/i;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "arg1"    # Landroid/os/Bundle;

    .prologue
    .line 87
    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 78
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/bantuxiaomi/GameSplashActivity;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 79
    :goto_1
    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/i$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/i;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/i;->a(Lcom/bantuxiaomi/apiadapter/channel/check/i;)V

    .line 82
    :cond_0
    return-void

    .line 78
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 0
    .param p1, "arg0"    # Landroid/app/Activity;

    .prologue
    .line 74
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 0
    .param p1, "arg0"    # Landroid/app/Activity;

    .prologue
    .line 69
    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    .param p1, "arg0"    # Landroid/app/Activity;
    .param p2, "arg1"    # Landroid/os/Bundle;

    .prologue
    .line 64
    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 0
    .param p1, "arg0"    # Landroid/app/Activity;

    .prologue
    .line 59
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 0
    .param p1, "arg0"    # Landroid/app/Activity;

    .prologue
    .line 54
    return-void
.end method
