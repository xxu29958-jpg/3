.class public final synthetic Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/xinyue/sdk/quick/XinyueHttpListener;


# instance fields
.field public final synthetic f$0:Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

.field public final synthetic f$1:Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;


# direct methods
.method public synthetic constructor <init>(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda0;->f$0:Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

    iput-object p2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda0;->f$1:Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;

    return-void
.end method


# virtual methods
.method public final OnResponse(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 2

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda0;->f$0:Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda0;->f$1:Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;

    invoke-static {v0, v1, p1}, Lcom/xinyue/sdk/quick/XinyuePayV2;->lambda$Buy$3(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueResponse;)V

    return-void
.end method
