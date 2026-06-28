.class public Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/entry/Image;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BitmapCache2"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    long-to-float p1, v0

    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2$1;

    invoke-direct {v0, p0, p1}, Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2$1;-><init>(Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2;I)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2;->cache:Landroid/util/LruCache;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100(Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2;)Landroid/util/LruCache;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$BitmapCache2;->cache:Landroid/util/LruCache;

    return-object p0
.end method
