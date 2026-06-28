.class public Lcom/bantu/trgame/TRGameSpActivity;
.super Lcom/bantuxiaomi/GameSplashActivity;
.source "TRGameSpActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/bantuxiaomi/GameSplashActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public getBackgroundColor()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public onSplashStop()V
    .locals 2

    .line 15
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGameSpActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x400000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const-string v0, "cocos2dx"

    const-string v1, "TRGameSpActivity onSplashStop is FLAG_ACTIVITY_BROUGHT_TO_FRONT"

    .line 18
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGameSpActivity;->finish()V

    return-void

    .line 23
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/bantu/trgame/TRGame;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    .line 24
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 25
    invoke-virtual {p0, v0}, Lcom/bantu/trgame/TRGameSpActivity;->startActivity(Landroid/content/Intent;)V

    .line 26
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGameSpActivity;->finish()V

    return-void
.end method
