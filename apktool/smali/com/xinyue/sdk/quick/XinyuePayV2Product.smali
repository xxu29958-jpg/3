.class public Lcom/xinyue/sdk/quick/XinyuePayV2Product;
.super Ljava/lang/Object;


# instance fields
.field public amount:D

.field public appId:Ljava/lang/String;

.field public channelProductId:Ljava/lang/Object;

.field public channelProductInfo:Ljava/lang/Object;

.field public metaInfo:Ljava/lang/Object;

.field public productDes:Ljava/lang/String;

.field public productName:Ljava/lang/String;

.field public status:I

.field public xinyueProductId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->appId:Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->status:I

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productName:Ljava/lang/String;

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productDes:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->amount:D

    return-void
.end method


# virtual methods
.method public initWithJsonObject(Lorg/json/JSONObject;)V
    .locals 2

    :try_start_0
    const-string v0, "appId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->appId:Ljava/lang/String;

    const-string v0, "status"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->status:I

    const-string v0, "data"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->metaInfo:Ljava/lang/Object;

    const-string v0, "productId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    const-string v0, "productName"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productName:Ljava/lang/String;

    const-string v0, "productDes"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productDes:Ljava/lang/String;

    const-string v0, "productAmount"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->amount:D

    const-string v0, "productChannelInfo"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->channelProductId:Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initWithJsonObject: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "[Error]"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setInfoWithJsonString(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->initWithJsonObject(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initWithJsonObject: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "[Error]"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public toJsonString()Ljava/lang/String;
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "appId"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->appId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "status"

    iget v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->status:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "xinyueProductId"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "productName"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "productDes"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productDes:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "amount"

    iget-wide v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->amount:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "channelProductId"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->channelProductId:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "metaInfo"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->metaInfo:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "channelProductInfo"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->channelProductInfo:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initWithJsonObject: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[Error]"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->toJsonString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
