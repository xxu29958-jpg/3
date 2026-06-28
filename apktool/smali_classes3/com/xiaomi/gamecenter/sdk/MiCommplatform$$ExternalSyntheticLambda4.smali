.class public final synthetic Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

.field public final synthetic f$1:Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;


# direct methods
.method public synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda4;->f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda4;->f$1:Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda4;->f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda4;->f$1:Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lambda$miFaceDetect$5$com-xiaomi-gamecenter-sdk-MiCommplatform(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;)V

    return-void
.end method
