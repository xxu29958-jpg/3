.class public Lcom/bantuxiaomi/apiadapter/undefined/ActivityAdapter;
.super Ljava/lang/Object;
.source "ActivityAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IActivityAdapter;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, "apiadapter.undefined"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/ActivityAdapter;->a:Ljava/lang/String;

    .line 14
    return-void
.end method


# virtual methods
.method public getClassLoader()Ljava/lang/ClassLoader;
    .locals 1

    .prologue
    .line 103
    const/4 v0, 0x0

    return-object v0
.end method

.method public getResources()Landroid/content/res/Resources;
    .locals 1

    .prologue
    .line 109
    const/4 v0, 0x0

    return-object v0
.end method

.method public onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "requestCode"    # I
    .param p3, "resultCode"    # I
    .param p4, "data"    # Landroid/content/Intent;

    .prologue
    .line 20
    const-string v0, "apiadapter.undefined"

    const-string v1, "onActivityResult"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    return-void
.end method

.method public onApplicationInit(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 78
    const-string v0, "apiadapter.undefined"

    const-string v1, "onApplicationInit"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a(Landroid/content/Context;)V

    .line 80
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 92
    return-void
.end method

.method public onCreate(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 25
    const-string v0, "apiadapter.undefined"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a()V

    .line 28
    return-void
.end method

.method public onDestroy(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 32
    const-string v0, "apiadapter.undefined"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c()V

    .line 34
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->f()V

    .line 35
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 2
    .param p1, "activity"    # Landroid/content/Intent;

    .prologue
    .line 39
    const-string v0, "apiadapter.undefined"

    const-string v1, "onNewIntent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    return-void
.end method

.method public onPause(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 44
    const-string v0, "apiadapter.undefined"

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a()V

    .line 46
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->d()V

    .line 47
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .prologue
    .line 86
    return-void
.end method

.method public onRestart(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 51
    const-string v0, "apiadapter.undefined"

    const-string v1, "onRestart"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    return-void
.end method

.method public onResume(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 56
    const-string v0, "apiadapter.undefined"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 58
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->b()V

    .line 60
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->c()V

    .line 61
    return-void
.end method

.method public onStart(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 72
    const-string v0, "apiadapter.undefined"

    const-string v1, "onStart"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b()V

    .line 74
    return-void
.end method

.method public onStop(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 65
    const-string v0, "apiadapter.undefined"

    const-string v1, "onStop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a()V

    .line 67
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->e()V

    .line 68
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0
    .param p1, "hasFocus"    # Z

    .prologue
    .line 98
    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 116
    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "requestCode"    # I

    .prologue
    .line 122
    return-void
.end method
