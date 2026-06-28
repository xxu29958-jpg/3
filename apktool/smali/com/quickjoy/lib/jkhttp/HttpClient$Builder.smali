.class public Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;
.super Ljava/lang/Object;
.source "HttpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quickjoy/lib/jkhttp/HttpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field a:I

.field b:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/16 v0, 0x1388

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput v0, p0, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->a:I

    .line 32
    iput v0, p0, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->b:I

    .line 33
    return-void
.end method


# virtual methods
.method public build()Lcom/quickjoy/lib/jkhttp/HttpClient;
    .locals 1

    .prologue
    .line 46
    new-instance v0, Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-direct {v0, p0}, Lcom/quickjoy/lib/jkhttp/HttpClient;-><init>(Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;)V

    return-object v0
.end method

.method public connectTimeout(I)Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;
    .locals 0
    .param p1, "connectTimeout"    # I

    .prologue
    .line 36
    iput p1, p0, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->a:I

    .line 37
    return-object p0
.end method

.method public readTimeout(I)Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;
    .locals 0
    .param p1, "readTimeout"    # I

    .prologue
    .line 41
    iput p1, p0, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->b:I

    .line 42
    return-object p0
.end method
