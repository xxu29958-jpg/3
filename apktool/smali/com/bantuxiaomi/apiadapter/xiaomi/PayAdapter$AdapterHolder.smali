.class Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$AdapterHolder;
.super Ljava/lang/Object;
.source "PayAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdapterHolder"
.end annotation


# static fields
.field private static adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;


# direct methods
.method static bridge synthetic -$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;
    .locals 1

    sget-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 108
    new-instance v0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
