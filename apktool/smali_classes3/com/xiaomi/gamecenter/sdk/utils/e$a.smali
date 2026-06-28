.class public Lcom/xiaomi/gamecenter/sdk/utils/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/utils/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/xiaomi/gamecenter/sdk/utils/e;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/e;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/e$1;)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/e$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/xiaomi/gamecenter/sdk/utils/e;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/e$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/e;

    return-object v0
.end method
