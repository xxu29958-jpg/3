.class public Lcom/quickjoy/lib/jkhttp/Connect$Builder;
.super Ljava/lang/Object;
.source "Connect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quickjoy/lib/jkhttp/Connect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Lcom/quickjoy/lib/jkhttp/Parameter;

.field d:I

.field e:I

.field f:Z

.field g:Lcom/quickjoy/lib/jkhttp/Headers;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/quickjoy/lib/jkhttp/Connect;
    .locals 7

    .prologue
    const/16 v6, 0x1388

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 390
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 391
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "url can not be empty."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 393
    :cond_0
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    const-string v3, "http:"

    const/4 v5, 0x5

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_2

    iput-boolean v2, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->f:Z

    :goto_0
    move v2, v1

    :cond_1
    if-nez v2, :cond_3

    .line 394
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 395
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IllegalArgumentException url:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 394
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 393
    :cond_2
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    const-string v3, "https:"

    const/4 v5, 0x6

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->f:Z

    goto :goto_0

    .line 398
    :cond_3
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->b:Ljava/lang/String;

    const-string v1, "GET"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 399
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    invoke-virtual {v0}, Lcom/quickjoy/lib/jkhttp/Parameter;->getParameters()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "&"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    :goto_1
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    invoke-virtual {v0}, Lcom/quickjoy/lib/jkhttp/Parameter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    .line 402
    :cond_4
    iget v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->d:I

    if-gtz v0, :cond_5

    .line 403
    iput v6, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->d:I

    .line 404
    :cond_5
    iget v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->e:I

    if-gtz v0, :cond_6

    .line 405
    iput v6, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->e:I

    .line 407
    :cond_6
    new-instance v0, Lcom/quickjoy/lib/jkhttp/Connect;

    invoke-direct {v0, p0}, Lcom/quickjoy/lib/jkhttp/Connect;-><init>(Lcom/quickjoy/lib/jkhttp/Connect$Builder;)V

    return-object v0

    .line 399
    :cond_7
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    goto :goto_1
.end method

.method public connectTimeout(I)Lcom/quickjoy/lib/jkhttp/Connect$Builder;
    .locals 0
    .param p1, "connectTimeout"    # I

    .prologue
    .line 332
    iput p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->d:I

    .line 333
    return-object p0
.end method

.method public headers(Lcom/quickjoy/lib/jkhttp/Headers;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;
    .locals 0
    .param p1, "headers"    # Lcom/quickjoy/lib/jkhttp/Headers;

    .prologue
    .line 347
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->g:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 348
    return-object p0
.end method

.method public method(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;
    .locals 0
    .param p1, "method"    # Ljava/lang/String;

    .prologue
    .line 327
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->b:Ljava/lang/String;

    .line 328
    return-object p0
.end method

.method public parameter(Lcom/quickjoy/lib/jkhttp/Parameter;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;
    .locals 0
    .param p1, "parameter"    # Lcom/quickjoy/lib/jkhttp/Parameter;

    .prologue
    .line 342
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    .line 343
    return-object p0
.end method

.method public readTimeout(I)Lcom/quickjoy/lib/jkhttp/Connect$Builder;
    .locals 0
    .param p1, "readTimeout"    # I

    .prologue
    .line 337
    iput p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->e:I

    .line 338
    return-object p0
.end method

.method public url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Connect$Builder;
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 322
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    .line 323
    return-object p0
.end method
