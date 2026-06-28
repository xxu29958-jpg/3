.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;",
            ">;"
        }
    .end annotation
.end field

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:I

.field private b:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache$1;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->a:I

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->b:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->a:I

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->b:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->a:I

    return v0
.end method

.method public b()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->b:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object v0, v2, v4

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/os/Parcel;

    aput-object v1, v7, v3

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x201

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->a:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->b:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
