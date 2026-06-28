.class public Lcom/quickjoy/lib/jkhttp/Request$Builder;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quickjoy/lib/jkhttp/Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Lcom/quickjoy/lib/jkhttp/Parameter;

.field d:Lcom/quickjoy/lib/jkhttp/Headers;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const-string v0, "GET"

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->b:Ljava/lang/String;

    .line 62
    new-instance v0, Lcom/quickjoy/lib/jkhttp/Headers$Builder;

    invoke-direct {v0}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;->build()Lcom/quickjoy/lib/jkhttp/Headers;

    move-result-object v0

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->d:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 63
    return-void
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->d:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v0, p1, p2}, Lcom/quickjoy/lib/jkhttp/Headers;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    return-object p0
.end method

.method public build()Lcom/quickjoy/lib/jkhttp/Request;
    .locals 2

    .prologue
    .line 111
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 112
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "url == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 113
    :cond_0
    new-instance v0, Lcom/quickjoy/lib/jkhttp/Request;

    invoke-direct {v0, p0}, Lcom/quickjoy/lib/jkhttp/Request;-><init>(Lcom/quickjoy/lib/jkhttp/Request$Builder;)V

    return-object v0
.end method

.method public get()Lcom/quickjoy/lib/jkhttp/Request$Builder;
    .locals 1

    .prologue
    .line 76
    const-string v0, "GET"

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->b:Ljava/lang/String;

    .line 77
    return-object p0
.end method

.method public header(Ljava/lang/String;Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 93
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->d:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v0, p1, p2}, Lcom/quickjoy/lib/jkhttp/Headers;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    return-object p0
.end method

.method public parameter(Lcom/quickjoy/lib/jkhttp/Parameter;)Lcom/quickjoy/lib/jkhttp/Request$Builder;
    .locals 0
    .param p1, "parameter"    # Lcom/quickjoy/lib/jkhttp/Parameter;

    .prologue
    .line 71
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    .line 72
    return-object p0
.end method

.method public post()Lcom/quickjoy/lib/jkhttp/Request$Builder;
    .locals 1

    .prologue
    .line 81
    const-string v0, "POST"

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->b:Ljava/lang/String;

    .line 82
    return-object p0
.end method

.method public url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 66
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Request$Builder;->a:Ljava/lang/String;

    .line 67
    return-object p0
.end method
