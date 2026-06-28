.class public Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static volatile a:Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$b;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$PlainDeviceIdUtilImplDefault;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$PlainDeviceIdUtilImplDefault;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$a;->a:Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$b;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$a;->a:Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$b;

    return-object v0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$b;)Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$b;
    .locals 0

    sput-object p0, Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$a;->a:Lcom/xiaomi/gamecenter/sdk/id/PlainDeviceIdUtil$b;

    return-object p0
.end method
