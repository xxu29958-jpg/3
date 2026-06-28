.class Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$AdapterHolder;
.super Ljava/lang/Object;
.source "SdkAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdapterHolder"
.end annotation


# static fields
.field private static adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;


# direct methods
.method static bridge synthetic -$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;
    .locals 1

    sget-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 69
    new-instance v0, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
