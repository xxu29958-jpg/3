.class public Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->sendReport(Lcom/xiaomi/gamecenter/reportsdk/ReportType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

.field public final synthetic val$creator:Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;

.field public final synthetic val$mid:Ljava/lang/String;

.field public final synthetic val$num:I

.field public final synthetic val$uid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/reportsdk/ReportManager;Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->this$0:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$creator:Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$mid:Ljava/lang/String;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$uid:Ljava/lang/String;

    iput p5, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$num:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$creator:Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$mid:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportDataCreator;->createReportData(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;

    move-result-object v0

    instance-of v1, v0, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$uid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/model/XmsdkReport;->setUid(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/model/BaseReport;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->this$0:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    const-string v1, "get"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v4, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReportToDB(Ljava/lang/String;Ljava/lang/String;Z)J

    move-result-wide v7

    const-wide/16 v0, 0x0

    cmp-long v0, v7, v0

    if-gez v0, :cond_1

    return-void

    :cond_1
    new-instance v3, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;

    iget v6, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$num:I

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;-><init>(Ljava/lang/String;IIJ)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$uid:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->setUid(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$2;->val$mid:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->setMid(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/reportsdk/InsertRecord;->run()V

    return-void
.end method
