.class public Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static a:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;

.field private static final c:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private b:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;->RUNTIME_DEVICE_ID_ONLY:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;->a:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;->c:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;->a:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;->b:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;)Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;->b:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;

    return-object p0
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;->c:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$a;->b:Lcom/xiaomi/gamecenter/sdk/id/HashedDeviceIdUtil$DeviceIdPolicy;

    return-void
.end method
