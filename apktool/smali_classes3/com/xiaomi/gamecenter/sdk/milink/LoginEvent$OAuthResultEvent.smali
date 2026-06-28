.class public Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OAuthResultEvent"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;",
            ">;"
        }
    .end annotation
.end field

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:I

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Z

.field private h:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent$1;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/xiaomi/gamecenter/sdk/utils/AccountType;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->a:I

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->d:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->f:Ljava/lang/String;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->e:Ljava/lang/String;

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->b:Ljava/lang/String;

    iput-object p6, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->c:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->g:Z

    iput-object p8, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->h:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->a:I

    return p1
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->h:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-object p1
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->d:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->g:Z

    return p1
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->f:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->e:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->b:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->c:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->a:I

    return v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->d:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->f:Ljava/lang/String;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->e:Ljava/lang/String;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->b:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->c:Ljava/lang/String;

    return-object v0
.end method

.method public g()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->g:Z

    return v0
.end method

.method public h()Lcom/xiaomi/gamecenter/sdk/utils/AccountType;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->h:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 8

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 p2, 0x2

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object v0, v1, v3

    move v0, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p2, [Ljava/lang/Class;

    const-class p2, Landroid/os/Parcel;

    aput-object p2, v6, v2

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, v0

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3c4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->f:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-boolean p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->g:Z

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;->h:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
