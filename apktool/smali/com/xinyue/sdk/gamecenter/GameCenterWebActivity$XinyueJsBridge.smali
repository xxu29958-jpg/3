.class public Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity$XinyueJsBridge;
.super Ljava/lang/Object;
.source "GameCenterWebActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XinyueJsBridge"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity$XinyueJsBridge;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "GameCenterWebActivity"

    const-string v1, "close: ()"

    .line 80
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity$XinyueJsBridge;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public getAppId()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 86
    invoke-static {}, Lcom/xinyue/sdk/gamecenter/GameCenter;->getInstance()Lcom/xinyue/sdk/gamecenter/GameCenter;

    move-result-object v0

    iget-object v0, v0, Lcom/xinyue/sdk/gamecenter/GameCenter;->config:Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->getAppId()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public getChannel()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 92
    invoke-static {}, Lcom/xinyue/sdk/gamecenter/GameCenter;->getInstance()Lcom/xinyue/sdk/gamecenter/GameCenter;

    move-result-object v0

    iget-object v0, v0, Lcom/xinyue/sdk/gamecenter/GameCenter;->config:Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->getChannel()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 103
    invoke-static {}, Lcom/xinyue/sdk/gamecenter/GameCenter;->getInstance()Lcom/xinyue/sdk/gamecenter/GameCenter;

    move-result-object v0

    iget-object v0, v0, Lcom/xinyue/sdk/gamecenter/GameCenter;->config:Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public getPlatform()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "android"

    return-object v0
.end method

.method public openBrowser(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_1

    .line 109
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 111
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 112
    iget-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterWebActivity$XinyueJsBridge;->activity:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    return-void
.end method
