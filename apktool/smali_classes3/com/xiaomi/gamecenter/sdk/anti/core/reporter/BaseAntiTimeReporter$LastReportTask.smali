.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LastReportTask"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

.field private b:Ljava/lang/String;

.field private c:Z


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->c:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1dd

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->b:Ljava/lang/String;

    iget-boolean v4, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;->c:Z

    invoke-static {v1, v0, v3, v4}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-void
.end method
