.class public Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;
.super Ljava/lang/Object;


# instance fields
.field public ext:Ljava/lang/String;

.field public roleInfo:Lcom/bantuxiaomi/entity/GameRoleInfo;

.field public xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->roleInfo:Lcom/bantuxiaomi/entity/GameRoleInfo;

    return-void
.end method


# virtual methods
.method public toJsonString()Ljava/lang/String;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ext"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "product"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    invoke-virtual {v2}, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->toJsonString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "[XinyuePayParam]"

    const-string v1, "Json \u89e3\u6790\u9519\u8bef!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    const-string v0, "XinyuePayParam{, xinyueProduct="

    invoke-static {v0}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ext=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
