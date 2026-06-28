.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "HeartBeatTask"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

.field private b:Ljava/lang/String;

.field private c:I


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    iput p3, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->c:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1f0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->b()Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " send report"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "HeartBeatReporter"

    invoke-static {v3, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->c:I

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v4

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-static {v1, v3, v4, v5, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;ILcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-virtual {v1, v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    :goto_0
    return-void

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;Ljava/lang/String;)V

    return-void

    :cond_3
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;Ljava/lang/String;)V

    :goto_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter$HeartBeatTask;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
