.class public final Lcom/quickjoy/lib/jkhttp/Response;
.super Ljava/lang/Object;
.source "Response.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quickjoy/lib/jkhttp/Response$Builder;
    }
.end annotation


# instance fields
.field private a:I

.field private b:[B

.field private c:Lcom/quickjoy/lib/jkhttp/Headers;


# direct methods
.method constructor <init>(Lcom/quickjoy/lib/jkhttp/Response$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/quickjoy/lib/jkhttp/Response$Builder;

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iget v0, p1, Lcom/quickjoy/lib/jkhttp/Response$Builder;->a:I

    iput v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->a:I

    .line 15
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Response$Builder;->b:[B

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->b:[B

    .line 16
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Response$Builder;->c:Lcom/quickjoy/lib/jkhttp/Headers;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->c:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 17
    return-void
.end method


# virtual methods
.method public final asJsonArray()Lorg/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .line 68
    invoke-virtual {p0}, Lcom/quickjoy/lib/jkhttp/Response;->asString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 69
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 71
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-virtual {p0}, Lcom/quickjoy/lib/jkhttp/Response;->asString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public final asJsonObject()Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .line 58
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/quickjoy/lib/jkhttp/Response;->asString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public final asString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 42
    const/4 v0, 0x0

    .line 44
    .local v0, "str":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Response;->b:[B

    invoke-static {v1}, Lcom/quickjoy/lib/jkhttp/InputStreamUtils;->byteToString([B)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 46
    :goto_0
    return-object v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public final getHeaders()Lcom/quickjoy/lib/jkhttp/Headers;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->c:Lcom/quickjoy/lib/jkhttp/Headers;

    return-object v0
.end method

.method public final getResponseCode()I
    .locals 1

    .prologue
    .line 20
    iget v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->a:I

    return v0
.end method

.method public final getResponseStream()[B
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->b:[B

    return-object v0
.end method

.method public final isSuccessful()Z
    .locals 2

    .prologue
    .line 24
    iget v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->a:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/quickjoy/lib/jkhttp/Response;->a:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
