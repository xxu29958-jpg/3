.class public Lcom/xinyue/sdk/gamecenter/GameCenterConfig;
.super Ljava/lang/Object;
.source "GameCenterConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;
    }
.end annotation


# instance fields
.field private appId:Ljava/lang/String;

.field private channel:Ljava/lang/String;

.field private loadLocalWeb:Z

.field private packageName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fputappId(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->appId:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputchannel(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->channel:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputloadLocalWeb(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->loadLocalWeb:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpackageName(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->packageName:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->loadLocalWeb:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/xinyue/sdk/gamecenter/GameCenterConfig-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;-><init>()V

    return-void
.end method

.method public static builder()Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;
    .locals 1

    .line 16
    new-instance v0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;

    invoke-direct {v0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getAppId()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->appId:Ljava/lang/String;

    return-object v0
.end method

.method public getChannel()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->channel:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public isLoadLocalWeb()Z
    .locals 1

    .line 20
    iget-boolean v0, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->loadLocalWeb:Z

    return v0
.end method

.method public setLoadLocalWeb(Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig;->loadLocalWeb:Z

    return-void
.end method
