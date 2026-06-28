.class final Lcom/bantuxiaomi/utility/g$a;
.super Ljava/lang/Object;
.source "DialogHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/utility/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static a:Lcom/bantuxiaomi/utility/g;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 95
    new-instance v0, Lcom/bantuxiaomi/utility/g;

    invoke-direct {v0}, Lcom/bantuxiaomi/utility/g;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/utility/g$a;->a:Lcom/bantuxiaomi/utility/g;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bantuxiaomi/utility/g;
    .locals 1

    .prologue
    .line 95
    sget-object v0, Lcom/bantuxiaomi/utility/g$a;->a:Lcom/bantuxiaomi/utility/g;

    return-object v0
.end method
