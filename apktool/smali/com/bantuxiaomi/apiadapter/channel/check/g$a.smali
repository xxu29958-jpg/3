.class final Lcom/bantuxiaomi/apiadapter/channel/check/g$a;
.super Ljava/lang/Object;
.source "CheckManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static a:Lcom/bantuxiaomi/apiadapter/channel/check/g;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 194
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/g;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/g$a;->a:Lcom/bantuxiaomi/apiadapter/channel/check/g;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bantuxiaomi/apiadapter/channel/check/g;
    .locals 1

    .prologue
    .line 194
    sget-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/g$a;->a:Lcom/bantuxiaomi/apiadapter/channel/check/g;

    return-object v0
.end method
