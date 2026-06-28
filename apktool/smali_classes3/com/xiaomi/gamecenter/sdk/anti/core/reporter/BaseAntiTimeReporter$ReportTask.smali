.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReportTask"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 31

    const/4 v7, 0x0

    new-array v0, v7, [Ljava/lang/Object;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v7, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x1de

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " send report"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MiAntiSDK"

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v3, v4, v7}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->d()Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->d()Z

    move-result v3

    goto :goto_0

    :cond_1
    move v3, v7

    :goto_0
    const/4 v4, 0x1

    const/16 v5, 0xc8

    if-eqz v0, :cond_4

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v6

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-virtual {v6, v8, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v6, v0, v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;)I

    move-result v6

    const/4 v8, 0x2

    if-ne v6, v8, :cond_2

    :goto_1
    return-void

    :cond_2
    if-ne v6, v4, :cond_3

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b()J

    move-result-wide v8

    goto :goto_2

    :cond_4
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a()I

    move-result v6

    if-ne v6, v5, :cond_12

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b()J

    move-result-wide v8

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->e()J

    move-result-wide v12

    sub-long/2addr v10, v12

    const-wide/32 v12, 0xf4240

    div-long/2addr v10, v12

    sub-long/2addr v8, v10

    :goto_2
    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v6

    const/4 v10, 0x3

    invoke-virtual {v6, v10}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v12, 0xb

    invoke-virtual {v11, v12, v7}, Ljava/util/Calendar;->set(II)V

    const/16 v12, 0xc

    invoke-virtual {v11, v12, v7}, Ljava/util/Calendar;->set(II)V

    const/16 v12, 0xd

    invoke-virtual {v11, v12, v7}, Ljava/util/Calendar;->set(II)V

    const/16 v12, 0xe

    invoke-virtual {v11, v12, v7}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->d()J

    move-result-wide v13

    sub-long/2addr v13, v11

    sget-wide v11, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->d:J

    sub-long/2addr v11, v13

    sget-wide v13, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->d:J

    const-wide/16 v15, 0x0

    cmp-long v13, v13, v15

    if-lez v13, :cond_5

    sget-wide v13, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->e:J

    cmp-long v13, v13, v15

    if-lez v13, :cond_5

    move v7, v4

    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v13, "isVisitor : "

    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/32 v13, 0x48058

    const-wide/32 v17, 0x91438

    const-wide/32 v19, 0x123bf8

    const-wide/32 v21, 0xdbba0

    const-wide/32 v23, 0x16e360

    const-wide/32 v25, 0x493e0

    const-wide/32 v27, 0x927c0

    const-wide/32 v29, 0x124f80

    if-eqz v7, :cond_b

    cmp-long v4, v11, v8

    if-gez v4, :cond_b

    if-nez v3, :cond_b

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "dayLeftMills : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    cmp-long v3, v11, v15

    if-gtz v3, :cond_6

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/os/Handler;->removeMessages(I)V

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_CAN_NOT_PLAY:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v2

    iput v2, v6, Landroid/os/Message;->arg1:I

    iput-object v0, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :cond_6
    cmp-long v3, v11, v29

    if-ltz v3, :cond_7

    cmp-long v3, v11, v23

    if-gtz v3, :cond_7

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/os/Handler;->removeMessages(I)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_20_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v3

    iput v3, v6, Landroid/os/Message;->arg1:I

    iput-object v0, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "STATE_20_MIN_TO_10_PM after "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-long v3, v11, v29

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v0

    sub-long v11, v11, v19

    invoke-virtual {v0, v6, v11, v12}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_7
    cmp-long v3, v11, v27

    if-ltz v3, :cond_8

    cmp-long v4, v11, v21

    if-gtz v4, :cond_8

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/os/Handler;->removeMessages(I)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_10_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v3

    iput v3, v6, Landroid/os/Message;->arg1:I

    iput-object v0, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "STATE_10_MIN_TO_10_PM after "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-long v3, v11, v27

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v0

    sub-long v11, v11, v17

    invoke-virtual {v0, v6, v11, v12}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_8
    if-gez v3, :cond_9

    cmp-long v3, v11, v25

    if-ltz v3, :cond_9

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/os/Handler;->removeMessages(I)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_5_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v3

    iput v3, v6, Landroid/os/Message;->arg1:I

    iput-object v0, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "STATE_5_MIN_TO_10_PM after "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-long v3, v11, v25

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v0

    sub-long/2addr v11, v13

    invoke-virtual {v0, v6, v11, v12}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_9
    cmp-long v0, v11, v25

    if-gez v0, :cond_a

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    const-wide/16 v3, 0x1388

    add-long/2addr v11, v3

    invoke-static {v0, v2, v11, v12}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;J)V

    return-void

    :cond_a
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_b
    cmp-long v3, v8, v29

    if-ltz v3, :cond_c

    cmp-long v3, v8, v23

    if-gtz v3, :cond_c

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_20_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v3

    iput v3, v6, Landroid/os/Message;->arg1:I

    iput-object v0, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "STATE_20_MIN_LEFT after "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-long v3, v8, v29

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v0

    sub-long v8, v8, v19

    invoke-virtual {v0, v6, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    :cond_c
    cmp-long v3, v8, v27

    if-ltz v3, :cond_d

    cmp-long v4, v8, v21

    if-gtz v4, :cond_d

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/os/Handler;->removeMessages(I)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_10_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v3

    iput v3, v6, Landroid/os/Message;->arg1:I

    iput-object v0, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "STATE_10_MIN_LEFT after "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-long v3, v8, v27

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v0

    sub-long v8, v8, v17

    invoke-virtual {v0, v6, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    :cond_d
    if-ltz v3, :cond_e

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_e
    cmp-long v3, v8, v25

    if-ltz v3, :cond_f

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/os/Handler;->removeMessages(I)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_5_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v3

    iput v3, v6, Landroid/os/Message;->arg1:I

    iput-object v0, v6, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;

    move-result-object v0

    sub-long v3, v8, v13

    invoke-virtual {v0, v6, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " less than 10 min  : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_f
    cmp-long v3, v8, v15

    if-nez v3, :cond_10

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a()I

    move-result v0

    if-ne v0, v5, :cond_10

    const-string v0, "continue report as normal"

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    if-lez v3, :cond_11

    goto :goto_3

    :cond_11
    move-wide v8, v15

    :goto_3
    invoke-static {v0, v4, v8, v9}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;J)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " less than 5 min"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;->b:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    return-void
.end method
