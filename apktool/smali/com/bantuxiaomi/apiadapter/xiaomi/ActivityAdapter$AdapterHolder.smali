.class Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter$AdapterHolder;
.super Ljava/lang/Object;
.source "ActivityAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdapterHolder"
.end annotation


# static fields
.field private static adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;


# direct methods
.method static bridge synthetic -$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;
    .locals 1

    sget-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 126
    new-instance v0, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
