.class public Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field public static sServiceVerCode:J


# instance fields
.field private SDK_INDEX:I

.field private account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

.field private appId:I

.field private appKey:Ljava/lang/String;

.field private appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

.field private cpMark:Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field private debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

.field private gameVerCode:Ljava/lang/String;

.field private gameVerName:Ljava/lang/String;

.field private isSocialGame:Z

.field private miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

.field private newAppId:Ljava/lang/String;

.field private orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

.field private payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

.field private sdkVerName:Ljava/lang/String;

.field private weakAccount:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo$1;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appId:I

    const-string v1, "XXX"

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->cpMark:Ljava/lang/String;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/PayMode;->custom:Lcom/xiaomi/gamecenter/sdk/PayMode;

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

    const v1, 0x2e65bc

    iput v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->SDK_INDEX:I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;->ONLINE:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->isSocialGame:Z

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;->MI_TOP_RIGHT:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;->vertical:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->weakAccount:Z

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiAppType;->offline:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    return-void
.end method

.method static synthetic access$002(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appId:I

    return p1
.end method

.method static synthetic access$1002(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;)Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    return-object p1
.end method

.method static synthetic access$102(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appKey:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1102(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->isSocialGame:Z

    return p1
.end method

.method static synthetic access$1202(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;)Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    return-object p1
.end method

.method static synthetic access$1302(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->sdkVerName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1402(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1502(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerCode:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/MiAppType;)Lcom/xiaomi/gamecenter/sdk/MiAppType;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    return-object p1
.end method

.method static synthetic access$302(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->cpMark:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;)Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    return-object p1
.end method

.method static synthetic access$502(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->weakAccount:Z

    return p1
.end method

.method static synthetic access$602(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/PayMode;)Lcom/xiaomi/gamecenter/sdk/PayMode;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

    return-object p1
.end method

.method static synthetic access$702(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    return-object p1
.end method

.method static synthetic access$802(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->SDK_INDEX:I

    return p1
.end method

.method static synthetic access$902(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->newAppId:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    return-object v0
.end method

.method public getAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->newAppId:Ljava/lang/String;

    return-object v0
.end method

.method public getAppKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appKey:Ljava/lang/String;

    return-object v0
.end method

.method public getAppType()Lcom/xiaomi/gamecenter/sdk/MiAppType;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    return-object v0
.end method

.method public getCpMark()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->cpMark:Ljava/lang/String;

    return-object v0
.end method

.method public getCtx()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->ctx:Landroid/content/Context;

    return-object v0
.end method

.method public getDebugMode()Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    return-object v0
.end method

.method public getGameVerCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerCode:Ljava/lang/String;

    return-object v0
.end method

.method public getGameVerName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerName:Ljava/lang/String;

    return-object v0
.end method

.method public getOrientation()Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    return-object v0
.end method

.method public getSdkVerName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->sdkVerName:Ljava/lang/String;

    return-object v0
.end method

.method public isSocialGame()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->isSocialGame:Z

    return v0
.end method

.method public setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    return-void
.end method

.method public setAppId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->newAppId:Ljava/lang/String;

    return-void
.end method

.method public setAppKey(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appKey:Ljava/lang/String;

    return-void
.end method

.method public setAppType(Lcom/xiaomi/gamecenter/sdk/MiAppType;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    return-void
.end method

.method public setCtx(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->ctx:Landroid/content/Context;

    return-void
.end method

.method public setGameVerCode(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerCode:Ljava/lang/String;

    return-void
.end method

.method public setGameVerName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerName:Ljava/lang/String;

    return-void
.end method

.method public setOrientation(Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    return-void
.end method

.method public setSdkVerName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->sdkVerName:Ljava/lang/String;

    return-void
.end method

.method public setSocialGame(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->isSocialGame:Z

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 p2, 0x2

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v2, 0x1

    aput-object v0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p2, [Ljava/lang/Class;

    const-class p2, Landroid/os/Parcel;

    aput-object p2, v6, v8

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x26f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appKey:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/MiAppType;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->cpMark:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-boolean p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->weakAccount:Z

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/PayMode;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    invoke-virtual {p1, p2, v8}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->SDK_INDEX:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->newAppId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-boolean p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->isSocialGame:Z

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ServiceClient;->a()J

    move-result-wide v0

    const-wide/32 v3, 0x5bb4f4

    cmp-long p2, v0, v3

    if-ltz p2, :cond_1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->sdkVerName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->gameVerCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
