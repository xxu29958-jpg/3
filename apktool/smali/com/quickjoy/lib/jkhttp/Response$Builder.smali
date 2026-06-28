.class public Lcom/quickjoy/lib/jkhttp/Response$Builder;
.super Ljava/lang/Object;
.source "Response.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quickjoy/lib/jkhttp/Response;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field a:I

.field b:[B

.field c:Lcom/quickjoy/lib/jkhttp/Headers;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const/4 v0, -0x1

    iput v0, p0, Lcom/quickjoy/lib/jkhttp/Response$Builder;->a:I

    .line 88
    return-void
.end method


# virtual methods
.method public build()Lcom/quickjoy/lib/jkhttp/Response;
    .locals 1

    .prologue
    .line 106
    new-instance v0, Lcom/quickjoy/lib/jkhttp/Response;

    invoke-direct {v0, p0}, Lcom/quickjoy/lib/jkhttp/Response;-><init>(Lcom/quickjoy/lib/jkhttp/Response$Builder;)V

    return-object v0
.end method

.method public code(I)Lcom/quickjoy/lib/jkhttp/Response$Builder;
    .locals 0
    .param p1, "responseCode"    # I

    .prologue
    .line 91
    iput p1, p0, Lcom/quickjoy/lib/jkhttp/Response$Builder;->a:I

    .line 92
    return-object p0
.end method

.method public header(Lcom/quickjoy/lib/jkhttp/Headers;)Lcom/quickjoy/lib/jkhttp/Response$Builder;
    .locals 0
    .param p1, "header"    # Lcom/quickjoy/lib/jkhttp/Headers;

    .prologue
    .line 101
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Response$Builder;->c:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 102
    return-object p0
.end method

.method public responseStream([B)Lcom/quickjoy/lib/jkhttp/Response$Builder;
    .locals 0
    .param p1, "responseStream"    # [B

    .prologue
    .line 96
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Response$Builder;->b:[B

    .line 97
    return-object p0
.end method
