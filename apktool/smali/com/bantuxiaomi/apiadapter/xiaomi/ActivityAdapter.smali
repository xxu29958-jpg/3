.class public Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;
.super Ljava/lang/Object;
.source "ActivityAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IActivityAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter$AdapterHolder;
    }
.end annotation


# static fields
.field private static mContext:Landroid/content/Context; = null

.field public static final tag:Ljava/lang/String; = "channel.xiaomi"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;
    .locals 1

    .line 123
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter$AdapterHolder;->-$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;

    move-result-object v0

    return-object v0
.end method

.method public static getResId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 19
    sget-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, p1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public attachBaseContext(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method public getClassLoader()Ljava/lang/ClassLoader;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getResources()Landroid/content/res/Resources;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    .locals 0

    .line 24
    const-string p1, "channel.xiaomi"

    const-string p2, "onActivityResult"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onApplicationInit(Landroid/content/Context;)V
    .locals 2

    .line 29
    const-string v0, "channel.xiaomi"

    const-string v1, "onApplicationInit"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    sput-object p1, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;->mContext:Landroid/content/Context;

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public onCreate(Landroid/app/Activity;)V
    .locals 1

    .line 40
    const-string p1, "channel.xiaomi"

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDestroy(Landroid/app/Activity;)V
    .locals 1

    .line 46
    const-string p1, "channel.xiaomi"

    const-string v0, "onDestroy"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 52
    const-string p1, "channel.xiaomi"

    const-string v0, "onNewIntent"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPause(Landroid/app/Activity;)V
    .locals 1

    .line 57
    const-string p1, "channel.xiaomi"

    const-string v0, "onPause"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    return-void
.end method

.method public onRestart(Landroid/app/Activity;)V
    .locals 1

    .line 62
    const-string p1, "channel.xiaomi"

    const-string v0, "onRestart"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onResume(Landroid/app/Activity;)V
    .locals 1

    .line 67
    const-string p1, "channel.xiaomi"

    const-string v0, "onResume"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onStart(Landroid/app/Activity;)V
    .locals 1

    .line 35
    const-string p1, "channel.xiaomi"

    const-string v0, "onStart"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onStop(Landroid/app/Activity;)V
    .locals 1

    .line 72
    const-string p1, "channel.xiaomi"

    const-string v0, "onStop"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .locals 0

    return-void
.end method
