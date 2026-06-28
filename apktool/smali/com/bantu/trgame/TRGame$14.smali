.class Lcom/bantu/trgame/TRGame$14;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Lcom/xinyue/sdk/quick/XinyuePayV2Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantu/trgame/TRGame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1323
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V
    .locals 4

    .line 1440
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bantu/trgame/TRGame;->isPaying:Z

    .line 1441
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "name"

    const-string v2, "payCenterBuyCallback"

    .line 1443
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1444
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "code"

    .line 1445
    iget v3, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->code:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "msg"

    .line 1446
    iget-object v3, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->message:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "ext"

    .line 1447
    iget-object v3, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "orderId"

    .line 1448
    iget-object p1, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->orderId:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "jsonStr"

    .line 1449
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1454
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1455
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    new-instance v1, Lcom/bantu/trgame/TRGame$14$5;

    invoke-direct {v1, p0, p1}, Lcom/bantu/trgame/TRGame$14$5;-><init>(Lcom/bantu/trgame/TRGame$14;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p1

    .line 1451
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1452
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public GetProductListCallback(ILjava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/xinyue/sdk/quick/XinyuePayV2Product;",
            ">;)V"
        }
    .end annotation

    .line 1386
    invoke-static {p3}, Lcom/bantu/trgame/TRGame;->access$402(Ljava/util/List;)Ljava/util/List;

    .line 1388
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-boolean p1, Lcom/bantu/trgame/TRGame;->isPaying:Z

    const/4 p2, 0x1

    if-ne p2, p1, :cond_2

    const/4 p1, 0x0

    move p3, p1

    .line 1390
    :goto_0
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {}, Lcom/bantu/trgame/TRGame;->access$400()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_1

    .line 1392
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {}, Lcom/bantu/trgame/TRGame;->access$400()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v0, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object v1, Lcom/bantu/trgame/TRGame;->productPayId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1397
    new-instance v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;-><init>()V

    .line 1398
    invoke-static {}, Lcom/bantu/trgame/TRGame;->access$400()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iput-object p3, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    .line 1399
    sget-object p3, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object p3, Lcom/bantu/trgame/TRGame;->extPayData:Ljava/lang/String;

    iput-object p3, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    .line 1400
    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2;->Buy(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;)V

    goto :goto_1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    move p2, p1

    :goto_1
    if-nez p2, :cond_2

    .line 1407
    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sput-boolean p1, Lcom/bantu/trgame/TRGame;->isPaying:Z

    .line 1408
    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sput-boolean p1, Lcom/bantu/trgame/TRGame;->isPaying:Z

    .line 1409
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string p2, "name"

    const-string p3, "payCenterBuyCallback"

    .line 1411
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1412
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string p3, "code"

    const/4 v0, -0x1

    .line 1413
    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p3, "msg"

    const-string v0, "\u5546\u54c1\u4fe1\u606f\u4e0d\u5b58\u5728\uff01"

    .line 1414
    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "jsonStr"

    .line 1415
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1420
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1421
    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    new-instance p3, Lcom/bantu/trgame/TRGame$14$4;

    invoke-direct {p3, p0, p1}, Lcom/bantu/trgame/TRGame$14$4;-><init>(Lcom/bantu/trgame/TRGame$14;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    goto :goto_2

    :catch_0
    move-exception p1

    .line 1417
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1418
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_2
    :goto_2
    return-void
.end method

.method public InitCallback(ILjava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    .line 1335
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "name"

    const-string v2, "payCenterInitSuccess"

    .line 1337
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1338
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "code"

    .line 1339
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "msg"

    .line 1340
    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "jsonStr"

    .line 1341
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1346
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1347
    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    new-instance v0, Lcom/bantu/trgame/TRGame$14$1;

    invoke-direct {v0, p0, p1}, Lcom/bantu/trgame/TRGame$14$1;-><init>(Lcom/bantu/trgame/TRGame$14;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    .line 1353
    invoke-static {}, Lcom/bantu/trgame/TRGame;->PayGetProductList()V

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1343
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1344
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 1357
    :cond_0
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget p1, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    .line 1358
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget p1, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget p2, Lcom/bantu/trgame/TRGame;->tryRepeatNum:I

    if-gt p1, p2, :cond_1

    .line 1359
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {}, Lcom/bantu/trgame/TRGame;->initPayCenter()V

    goto :goto_0

    .line 1363
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "\u63d0\u793a"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "SDK\u652f\u4ed8\u6a21\u584a\u9aee\u751f\u932f\u8aa4\uff0c\u9ede\u64ca\u78ba\u5b9a\u518d\u6b21\u5690\u8a66\uff0c\u9ede\u64ca\u53d6\u6d88\u9000\u51fa\u904a\u6232\uff01"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/bantu/trgame/TRGame$14$3;

    invoke-direct {p2, p0}, Lcom/bantu/trgame/TRGame$14$3;-><init>(Lcom/bantu/trgame/TRGame$14;)V

    const-string v0, "\u78ba\u5b9a"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/bantu/trgame/TRGame$14$2;

    invoke-direct {p2, p0}, Lcom/bantu/trgame/TRGame$14$2;-><init>(Lcom/bantu/trgame/TRGame$14;)V

    const-string v0, "\u53d6\u6d88"

    .line 1368
    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1373
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_0
    return-void
.end method
