.class public final synthetic Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;


# direct methods
.method public synthetic constructor <init>(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;->f$0:I

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;->f$2:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;->f$0:I

    iget v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;->f$2:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-static {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils;->lambda$reportByWorkThread$1(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    return-void
.end method
