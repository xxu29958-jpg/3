.class public Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

.field private c:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->LOCAL:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->NOTYPE:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->c:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;)V
    .locals 1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->LOCAL:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    if-ne p1, v0, :cond_0

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->LOCALPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    :goto_0
    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->c:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->SERVICE:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    if-ne p1, v0, :cond_1

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->SERVICEPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a()Z
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->LOCAL:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public b()Z
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->b:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;->SERVICE:Lcom/xiaomi/gamecenter/sdk/entry/AccountStatus;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public c()Z
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->c:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->LOCALPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public d()Z
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;->c:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->SERVICEPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
