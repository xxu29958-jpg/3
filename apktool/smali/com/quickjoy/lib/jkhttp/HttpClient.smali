.class public Lcom/quickjoy/lib/jkhttp/HttpClient;
.super Ljava/lang/Object;
.source "HttpClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;
    }
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:Lcom/quickjoy/lib/jkhttp/Request;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 10
    new-instance v0, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;

    invoke-direct {v0}, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;-><init>()V

    invoke-direct {p0, v0}, Lcom/quickjoy/lib/jkhttp/HttpClient;-><init>(Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;)V

    .line 11
    return-void
.end method

.method constructor <init>(Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iget v0, p1, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->a:I

    iput v0, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->a:I

    .line 15
    iget v0, p1, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->b:I

    iput v0, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->b:I

    .line 16
    return-void
.end method


# virtual methods
.method public excute()Lcom/quickjoy/lib/jkhttp/Response;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 60
    new-instance v2, Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    invoke-direct {v2}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;-><init>()V

    .line 61
    iget v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->a:I

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->connectTimeout(I)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    .line 62
    iget v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->b:I

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->readTimeout(I)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->c:Lcom/quickjoy/lib/jkhttp/Request;

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request;->getMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->method(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    .line 63
    iget-object v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->c:Lcom/quickjoy/lib/jkhttp/Request;

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    .line 64
    iget-object v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->c:Lcom/quickjoy/lib/jkhttp/Request;

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request;->getParameter()Lcom/quickjoy/lib/jkhttp/Parameter;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->parameter(Lcom/quickjoy/lib/jkhttp/Parameter;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->build()Lcom/quickjoy/lib/jkhttp/Connect;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Connect;->doConnect()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v1

    .line 68
    .local v1, "response":Lcom/quickjoy/lib/jkhttp/Response;
    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Response;->getResponseCode()I

    move-result v2

    const/16 v3, 0x12d

    if-eq v2, v3, :cond_0

    .line 69
    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Response;->getResponseCode()I

    move-result v2

    const/16 v3, 0x12e

    if-ne v2, v3, :cond_1

    .line 71
    :cond_0
    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Response;->getHeaders()Lcom/quickjoy/lib/jkhttp/Headers;

    move-result-object v2

    const-string v3, "Location"

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 72
    .local v0, "newUrl":Ljava/lang/String;
    iget-object v2, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->c:Lcom/quickjoy/lib/jkhttp/Request;

    invoke-virtual {v2, v0}, Lcom/quickjoy/lib/jkhttp/Request;->setUrl(Ljava/lang/String;)V

    .line 74
    new-instance v2, Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    invoke-direct {v2}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;-><init>()V

    .line 75
    iget v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->a:I

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->connectTimeout(I)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    .line 76
    iget v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->b:I

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->readTimeout(I)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    .line 77
    iget-object v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->c:Lcom/quickjoy/lib/jkhttp/Request;

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request;->getMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->method(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    .line 78
    iget-object v3, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->c:Lcom/quickjoy/lib/jkhttp/Request;

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request;->getParameter()Lcom/quickjoy/lib/jkhttp/Parameter;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->parameter(Lcom/quickjoy/lib/jkhttp/Parameter;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->build()Lcom/quickjoy/lib/jkhttp/Connect;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Connect;->doConnect()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v1

    .line 81
    .end local v0    # "newUrl":Ljava/lang/String;
    :cond_1
    return-object v1
.end method

.method public newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;
    .locals 0
    .param p1, "request"    # Lcom/quickjoy/lib/jkhttp/Request;

    .prologue
    .line 51
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->c:Lcom/quickjoy/lib/jkhttp/Request;

    .line 52
    return-object p0
.end method

.method public setConnectTimeout()I
    .locals 1

    .prologue
    .line 19
    iget v0, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->a:I

    return v0
.end method

.method public setReadTimeout()I
    .locals 1

    .prologue
    .line 23
    iget v0, p0, Lcom/quickjoy/lib/jkhttp/HttpClient;->b:I

    return v0
.end method
