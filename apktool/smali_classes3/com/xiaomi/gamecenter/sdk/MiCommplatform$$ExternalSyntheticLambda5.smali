.class public final synthetic Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;->f$0:Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;->f$0:Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;

    iget v1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda5;->f$1:I

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lambda$miFaceDetect$4(Lcom/xiaomi/gamecenter/sdk/OnFaceDetectListener;I)V

    return-void
.end method
