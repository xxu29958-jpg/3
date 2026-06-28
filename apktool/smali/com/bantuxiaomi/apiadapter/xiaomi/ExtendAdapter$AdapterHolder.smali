.class Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter$AdapterHolder;
.super Ljava/lang/Object;
.source "ExtendAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdapterHolder"
.end annotation


# static fields
.field private static adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;


# direct methods
.method static bridge synthetic -$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;
    .locals 1

    sget-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 60
    new-instance v0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
