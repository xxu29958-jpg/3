.class public final enum Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PaymentType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum LOCALPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

.field public static final enum NOTYPE:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

.field public static final enum SERVICEPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

.field private static final synthetic a:[Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    const-string v1, "LOCALPAY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->LOCALPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    const-string v3, "SERVICEPAY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->SERVICEPAY:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    const-string v5, "NOTYPE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->NOTYPE:Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->a:[Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x167

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast p0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    return-object p0

    :cond_0
    const-class v0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    goto :goto_0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, [Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x166

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, [Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->a:[Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/sdk/SdkAccountAdapter$PaymentType;->clone()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method
