.class public Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager$OneTrackManagerHolder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OneTrackManagerHolder"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;-><init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager$1;)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager$OneTrackManagerHolder;->INSTANCE:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager$OneTrackManagerHolder;->INSTANCE:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    return-object v0
.end method
