.class Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$AdapterHolder;
.super Ljava/lang/Object;
.source "UserAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdapterHolder"
.end annotation


# static fields
.field private static adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;


# direct methods
.method static bridge synthetic -$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;
    .locals 1

    sget-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 164
    new-instance v0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$AdapterHolder;->adapter:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
