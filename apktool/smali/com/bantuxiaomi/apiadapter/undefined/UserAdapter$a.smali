.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$a;
.super Ljava/lang/Object;
.source "UserAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 191
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$a;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;
    .locals 1

    .prologue
    .line 191
    sget-object v0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$a;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    return-object v0
.end method
