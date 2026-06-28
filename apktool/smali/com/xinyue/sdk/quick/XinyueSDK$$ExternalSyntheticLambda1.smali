.class public final synthetic Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/xinyue/sdk/quick/XinyueHttpListener;


# instance fields
.field public final synthetic f$0:Lcom/xinyue/sdk/quick/XinyueResponse;

.field public final synthetic f$1:Lcom/xinyue/sdk/quick/XinyueHttpListener;


# direct methods
.method public synthetic constructor <init>(Lcom/xinyue/sdk/quick/XinyueResponse;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda1;->f$0:Lcom/xinyue/sdk/quick/XinyueResponse;

    iput-object p2, p0, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda1;->f$1:Lcom/xinyue/sdk/quick/XinyueHttpListener;

    return-void
.end method


# virtual methods
.method public final OnResponse(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 2

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda1;->f$0:Lcom/xinyue/sdk/quick/XinyueResponse;

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda1;->f$1:Lcom/xinyue/sdk/quick/XinyueHttpListener;

    invoke-static {v0, v1, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->lambda$getUidList$1(Lcom/xinyue/sdk/quick/XinyueResponse;Lcom/xinyue/sdk/quick/XinyueHttpListener;Lcom/xinyue/sdk/quick/XinyueResponse;)V

    return-void
.end method
