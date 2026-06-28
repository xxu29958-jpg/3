.class public Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;",
            ">;"
        }
    .end annotation
.end field

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private heartToken:Ljava/lang/String;

.field private index:I

.field private miliaoInfo:Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

.field private msgResult:Ljava/lang/String;

.field private sdkStatus:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse$1;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->index:I

    const-string v0, ""

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->heartToken:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$002(Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->index:I

    return p1
.end method

.method static synthetic access$102(Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->sdkStatus:I

    return p1
.end method

.method static synthetic access$202(Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->msgResult:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->heartToken:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;)Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->miliaoInfo:Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHeartToken()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->heartToken:Ljava/lang/String;

    return-object v0
.end method

.method public getMiliaoInfo()Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->miliaoInfo:Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    return-object v0
.end method

.method public getMsgResult()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->msgResult:Ljava/lang/String;

    return-object v0
.end method

.method public getSdkStatus()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->sdkStatus:I

    return v0
.end method

.method public setMsgResult(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->msgResult:Ljava/lang/String;

    return-void
.end method

.method public setSdkStatus(I)V
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->sdkStatus:I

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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p2, [Ljava/lang/Class;

    const-class p2, Landroid/os/Parcel;

    aput-object p2, v6, v8

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2a7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->index:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->sdkStatus:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->msgResult:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->heartToken:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->miliaoInfo:Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    invoke-virtual {p1, p2, v8}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
