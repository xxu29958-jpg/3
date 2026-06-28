.class public Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x44f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->oneTrackNotInited()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->fuid:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->fuid:Ljava/lang/String;

    const-string v3, "fuid"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->trackId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->trackId:Ljava/lang/String;

    const-string v3, "track_id"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->extra:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->extra:Ljava/lang/String;

    const-string v3, "extra"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->exception:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->exception:Ljava/lang/String;

    const-string v3, "xmsdk_exception"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->mid:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->mid:Ljava/lang/String;

    const-string v3, "mid"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->step:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->step:Ljava/lang/String;

    const-string v3, "step"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->exStack:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->exStack:Ljava/lang/String;

    const-string v3, "ex_stack"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->orderId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->orderId:Ljava/lang/String;

    const-string v3, "order_id"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    const-string v1, "client"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "num"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "ac"

    const-string v3, "xmsdk"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "data_type"

    const-string v3, "0"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->eventType:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->eventType:Ljava/lang/String;

    goto :goto_1

    :cond_a
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v1

    const-string v3, "EVENT_LOGIN"

    :goto_1
    invoke-virtual {v1, v3, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->track(Ljava/lang/String;Ljava/util/HashMap;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->access$100(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->eventType:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string v1, "EVENT_PAY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "EVENT_UPDATE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LOGIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    :goto_2
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget v3, v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->num:I

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v4, v4, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->step:Ljava/lang/String;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$3;->val$oneTrackNumBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->exStack:Ljava/lang/String;

    invoke-virtual {v0, v1, v3, v4, v5}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->xmsdkReport(Lcom/xiaomi/gamecenter/reportsdk/ReportType;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_b
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->UPDATE:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    goto :goto_2

    :cond_c
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->PAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    goto :goto_2
.end method
