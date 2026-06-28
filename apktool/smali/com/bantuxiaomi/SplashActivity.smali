.class public Lcom/bantuxiaomi/SplashActivity;
.super Lcom/bantuxiaomi/GameSplashActivity;
.source "SplashActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Lcom/bantuxiaomi/GameSplashActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public getBackgroundColor()I
    .locals 1

    .prologue
    .line 12
    const/4 v0, -0x1

    return v0
.end method

.method public onSplashStop()V
    .locals 2

    .prologue
    .line 19
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 20
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "game.intent.action.qk.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 21
    invoke-virtual {p0}, Lcom/bantuxiaomi/SplashActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 22
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 23
    invoke-virtual {p0}, Lcom/bantuxiaomi/SplashActivity;->finish()V

    .line 24
    return-void
.end method
