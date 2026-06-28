.class public Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;
.super Ljava/lang/Object;
.source "GameCenterConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xinyue/sdk/gamecenter/GameCenterConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private appId:Ljava/lang/String;

.field private channel:Ljava/lang/String;

.field private loadLocalWeb:Z

.field private packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 42
    iput-boolean v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->loadLocalWeb:Z

    return-void
.end method


# virtual methods
.method public build()Lcom/xinyue/sdk/gamecenter/GameCenterConfig;
    .locals 2

    .line 71
    new-instance v0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;-><init>(Lcom/xinyue/sdk/gamecenter/GameCenterConfig-IA;)V

    .line 72
    iget-boolean v1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->loadLocalWeb:Z

    invoke-static {v0, v1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->-$$Nest$fputloadLocalWeb(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Z)V

    .line 73
    iget-object v1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->appId:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->-$$Nest$fputappId(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Ljava/lang/String;)V

    .line 74
    iget-object v1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->channel:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->-$$Nest$fputchannel(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Ljava/lang/String;)V

    .line 75
    iget-object v1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->-$$Nest$fputpackageName(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Ljava/lang/String;)V

    return-object v0
.end method

.method public setAppId(Ljava/lang/String;)Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->appId:Ljava/lang/String;

    return-object p0
.end method

.method public setChannel(Ljava/lang/String;)Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->channel:Ljava/lang/String;

    return-object p0
.end method

.method public setLoadLocalWeb(Z)Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->loadLocalWeb:Z

    return-object p0
.end method

.method public setPackageName(Ljava/lang/String;)Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->packageName:Ljava/lang/String;

    return-object p0
.end method
