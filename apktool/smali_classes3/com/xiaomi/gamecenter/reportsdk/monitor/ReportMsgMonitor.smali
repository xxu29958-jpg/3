.class public Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;


# static fields
.field public static volatile mInstance:Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;


# instance fields
.field public listener:Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;
    .locals 2

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    if-nez v0, :cond_1

    const-class v0, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    if-nez v1, :cond_0

    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;-><init>()V

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->mInstance:Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;

    return-object v0
.end method


# virtual methods
.method public sendHttpMsg(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 6

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->listener:Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;

    if-eqz v0, :cond_0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;->sendHttpMsg(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public declared-synchronized setListener(Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->listener:Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public startSendHttpMsg(ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/monitor/ReportMsgMonitor;->listener:Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/xiaomi/gamecenter/reportsdk/monitor/IReportMsgMonitor;->startSendHttpMsg(ILjava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method
