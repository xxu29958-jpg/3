.class public final synthetic Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/xinyue/sdk/quick/XinyueResponse;


# direct methods
.method public synthetic constructor <init>(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda2;->f$0:Lcom/xinyue/sdk/quick/XinyueResponse;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda2;->f$0:Lcom/xinyue/sdk/quick/XinyueResponse;

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2;->lambda$GetProductList$0(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    return-void
.end method
