.class public Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$reportByWorkThread$0(ILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V
    .locals 1

    const/4 v0, -0x1

    invoke-static {p0, v0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->recordEvent(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    return-void
.end method

.method static synthetic lambda$reportByWorkThread$1(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->recordEvent(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    return-void
.end method

.method public static reportByWorkThread(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V
    .locals 2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->getInstance()Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda0;-><init>(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static reportByWorkThread(ILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V
    .locals 2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->getInstance()Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils$$ExternalSyntheticLambda1;-><init>(ILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/WorkThreadHandler;->post(Ljava/lang/Runnable;)V

    return-void
.end method
