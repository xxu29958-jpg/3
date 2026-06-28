.class public interface abstract Lcom/xinyue/sdk/quick/XinyuePayV2Listener;
.super Ljava/lang/Object;


# virtual methods
.method public abstract BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V
.end method

.method public abstract GetProductListCallback(ILjava/lang/String;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/xinyue/sdk/quick/XinyuePayV2Product;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract InitCallback(ILjava/lang/String;)V
.end method
