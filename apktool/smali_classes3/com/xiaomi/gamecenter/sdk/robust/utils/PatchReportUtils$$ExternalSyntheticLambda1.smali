.class public final synthetic Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;


# direct methods
.method public synthetic constructor <init>(ILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda1;->f$0:I

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda1;->f$1:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda1;->f$0:I

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda1;->f$1:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils;->lambda$reportByWorkThread$0(ILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    return-void
.end method
