.class public Lcom/xiaomi/gamecenter/reportsdk/ReportManager$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/reportsdk/ReportManager;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/reportsdk/ReportManager;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager$1;->this$0:Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->access$000()I

    move-result v0

    iget p1, p1, Landroid/os/Message;->what:I

    if-ne v0, p1, :cond_0

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->access$100(Lcom/xiaomi/gamecenter/reportsdk/ReportManager;Z)V

    :cond_0
    return-void
.end method
