.class public Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;",
            ">;"
        }
    .end annotation
.end field

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private SDK_INDEX:I

.field private account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

.field private appId:I

.field private appKey:Ljava/lang/String;

.field private appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

.field private callback:Lcom/xiaomi/gamecenter/sdk/IServiceCallback;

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

.field private pid:I

.field private pkgLabel:Ljava/lang/String;

.field private pkgName:Ljava/lang/String;

.field private sdkVerName:Ljava/lang/String;

.field private uid:I

.field private weakAccount:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry$1;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "XXX"

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->cpMark:Ljava/lang/String;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/PayMode;->custom:Lcom/xiaomi/gamecenter/sdk/PayMode;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

    const v0, 0x2e65bc

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->SDK_INDEX:I

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;->ONLINE:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->isSocialGame:Z

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;->MI_TOP_RIGHT:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;->vertical:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->weakAccount:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "XXX"

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->cpMark:Ljava/lang/String;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/PayMode;->custom:Lcom/xiaomi/gamecenter/sdk/PayMode;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

    const v0, 0x2e65bc

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->SDK_INDEX:I

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;->ONLINE:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->isSocialGame:Z

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;->MI_TOP_RIGHT:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appKey:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppType()Lcom/xiaomi/gamecenter/sdk/MiAppType;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getCpMark()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->cpMark:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getOrientation()Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->newAppId:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getDebugMode()Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->isSocialGame()Z

    move-result v0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->isSocialGame:Z

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getCtx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getCtx()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pkgName:Ljava/lang/String;

    :cond_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getSdkVerName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->sdkVerName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getGameVerName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->gameVerName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getGameVerCode()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->gameVerCode:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$1002(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pkgLabel:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appId:I

    return p1
.end method

.method static synthetic access$1102(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pid:I

    return p1
.end method

.method static synthetic access$1202(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->uid:I

    return p1
.end method

.method static synthetic access$1302(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/IServiceCallback;)Lcom/xiaomi/gamecenter/sdk/IServiceCallback;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->callback:Lcom/xiaomi/gamecenter/sdk/IServiceCallback;

    return-object p1
.end method

.method static synthetic access$1402(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->SDK_INDEX:I

    return p1
.end method

.method static synthetic access$1502(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->newAppId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1602(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;)Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    return-object p1
.end method

.method static synthetic access$1702(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->isSocialGame:Z

    return p1
.end method

.method static synthetic access$1802(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;)Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    return-object p1
.end method

.method static synthetic access$1902(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->sdkVerName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2002(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->gameVerName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appKey:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2102(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->gameVerCode:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/MiAppType;)Lcom/xiaomi/gamecenter/sdk/MiAppType;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    return-object p1
.end method

.method static synthetic access$402(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->cpMark:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;)Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    return-object p1
.end method

.method static synthetic access$602(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->weakAccount:Z

    return p1
.end method

.method static synthetic access$702(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/PayMode;)Lcom/xiaomi/gamecenter/sdk/PayMode;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

    return-object p1
.end method

.method static synthetic access$802(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    return-object p1
.end method

.method static synthetic access$902(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pkgName:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAppId()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x26b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appId:I

    if-nez v0, :cond_1

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->SDK_INDEX:I

    const/4 v3, 0x1

    if-le v1, v3, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->newAppId:Ljava/lang/String;

    return-object v0

    :cond_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->newAppId:Ljava/lang/String;

    return-object v0
.end method

.method public getAppKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appKey:Ljava/lang/String;

    return-object v0
.end method

.method public getAppType()Lcom/xiaomi/gamecenter/sdk/MiAppType;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    return-object v0
.end method

.method public getNewAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->newAppId:Ljava/lang/String;

    return-object v0
.end method

.method public getPkgLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pkgLabel:Ljava/lang/String;

    return-object v0
.end method

.method public getPkgName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pkgName:Ljava/lang/String;

    return-object v0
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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p2, [Ljava/lang/Class;

    const-class p2, Landroid/os/Parcel;

    aput-object p2, v6, v8

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x26a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto/16 :goto_0

    :cond_0
    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appKey:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->appType:Lcom/xiaomi/gamecenter/sdk/MiAppType;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/MiAppType;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->cpMark:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->orientation:Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/ScreenOrientation;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-boolean p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->weakAccount:Z

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->payMode:Lcom/xiaomi/gamecenter/sdk/PayMode;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/PayMode;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->account:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    invoke-virtual {p1, p2, v8}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pkgName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pkgLabel:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->pid:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->uid:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->callback:Lcom/xiaomi/gamecenter/sdk/IServiceCallback;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->SDK_INDEX:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->newAppId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->debugMode:Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/DebugMode;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-boolean p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->isSocialGame:Z

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->miGravity:Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiGravity;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ServiceClient;->a()J

    move-result-wide v0

    const-wide/32 v3, 0x5bb4f4

    cmp-long p2, v0, v3

    if-ltz p2, :cond_1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->sdkVerName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->gameVerName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->gameVerCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
