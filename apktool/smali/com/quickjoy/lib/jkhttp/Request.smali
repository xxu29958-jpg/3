.class public Lcom/quickjoy/lib/jkhttp/Request;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quickjoy/lib/jkhttp/Request$Builder;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Lcom/quickjoy/lib/jkhttp/Parameter;

.field private d:Lcom/quickjoy/lib/jkhttp/Headers;


# direct methods
.method constructor <init>(Lcom/quickjoy/lib/jkhttp/Request$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/quickjoy/lib/jkhttp/Request$Builder;

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Request$Builder;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->a:Ljava/lang/String;

    .line 11
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Request$Builder;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->b:Ljava/lang/String;

    .line 12
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Request$Builder;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    .line 13
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Request$Builder;->d:Lcom/quickjoy/lib/jkhttp/Headers;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->d:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 14
    return-void
.end method


# virtual methods
.method public getHeader()Lcom/quickjoy/lib/jkhttp/Headers;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->d:Lcom/quickjoy/lib/jkhttp/Headers;

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getParameter()Lcom/quickjoy/lib/jkhttp/Parameter;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 17
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Request;->a:Ljava/lang/String;

    return-object v0
.end method

.method public setHeader(Lcom/quickjoy/lib/jkhttp/Headers;)V
    .locals 0
    .param p1, "header"    # Lcom/quickjoy/lib/jkhttp/Headers;

    .prologue
    .line 45
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Request;->d:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 46
    return-void
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 0
    .param p1, "method"    # Ljava/lang/String;

    .prologue
    .line 29
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Request;->b:Ljava/lang/String;

    .line 30
    return-void
.end method

.method public setParameter(Lcom/quickjoy/lib/jkhttp/Parameter;)V
    .locals 0
    .param p1, "parameter"    # Lcom/quickjoy/lib/jkhttp/Parameter;

    .prologue
    .line 37
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Request;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    .line 38
    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 21
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Request;->a:Ljava/lang/String;

    .line 22
    return-void
.end method
