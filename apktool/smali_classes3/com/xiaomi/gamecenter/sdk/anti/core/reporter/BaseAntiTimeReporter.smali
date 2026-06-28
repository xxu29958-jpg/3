.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;,
        Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;
    }
.end annotation


# static fields
.field public static final a:I = 0x927c0

.field public static final b:I = 0x493e0

.field public static final c:I = 0xea60

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field public static final d:I = 0x16

.field static final e:I = 0x1388

.field static final f:I = 0xea60

.field private static final g:I = 0x1

.field private static final h:I = 0x2

.field private static final i:I = 0x3


# instance fields
.field private j:Landroid/content/Context;

.field private k:Ljava/util/Random;

.field private l:Landroid/os/HandlerThread;

.field private m:Landroid/os/Handler;

.field private n:Landroid/os/Handler;

.field private o:Ljava/lang/String;

.field private p:Ljava/util/concurrent/ExecutorService;

.field private q:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;",
            ">;"
        }
    .end annotation
.end field

.field private r:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->k:Ljava/util/Random;

    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->q:Ljava/util/concurrent/ConcurrentHashMap;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->r:J

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->j:Landroid/content/Context;

    new-instance p1, Landroid/os/HandlerThread;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->l:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->l:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->n:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;)I
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v0, v6, v5

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1da

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;)I
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object p2, v6, v8

    const-class p2, Ljava/lang/String;

    aput-object p2, v6, v9

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1d5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean v1, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->n:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {p2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a()I

    move-result v3

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_1

    return v8

    :cond_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->a()I

    move-result v3

    const/16 v4, 0x1771

    if-ne v3, v4, :cond_6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "limitType : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->g()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MiAntiSDK"

    invoke-static {v4, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->g()I

    move-result v3

    if-eqz v3, :cond_5

    if-eq v3, v9, :cond_4

    if-eq v3, v0, :cond_3

    if-eq v3, v1, :cond_3

    const/4 v0, 0x4

    if-eq v3, v0, :cond_2

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_CAN_NOT_PLAY:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_VISITOR_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    :goto_0
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v8

    goto :goto_1

    :cond_5
    invoke-virtual {p0, v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Z)V

    return v0

    :cond_6
    :goto_1
    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput v8, p2, Landroid/os/Message;->arg1:I

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->n:Landroid/os/Handler;

    iget v1, p2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object p2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

    invoke-direct {v0, v8, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;-><init>(ILcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)V

    invoke-virtual {p2, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;)V

    return v9
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    .locals 9

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p3}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object p2, v2, v5

    const/4 v6, 0x3

    aput-object v0, v2, v6

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    aput-object v1, v7, v3

    const-class v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v1, v7, v0

    const-class v0, Ljava/lang/String;

    aput-object v0, v7, v5

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v6

    const-class v8, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x1d9

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-object p0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;
    .locals 12

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p3}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    const-class v8, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    const/4 v5, 0x0

    const/16 v6, 0x1d8

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    return-object p1

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k()Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    move-result-object v6

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->i()Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    move-result-object v7

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->h()Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    move-result-object v8

    if-eqz p3, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object p3

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;)V

    :cond_1
    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->j:Landroid/content/Context;

    const-wide/16 v10, 0x0

    move-object v5, p1

    move-object v9, p2

    invoke-static/range {v4 .. v11}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/InternetReporter;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;Ljava/lang/String;J)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;

    move-result-object p2

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->j:Landroid/content/Context;

    invoke-virtual {p2, p3, v6, v7, v9}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;Ljava/lang/String;)V

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->q:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, v9}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object p1
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->q:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1db

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->b(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;J)V
    .locals 9

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x1dc

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Ljava/lang/String;J)V

    return-void
.end method

.method private a(Ljava/lang/String;J)V
    .locals 10

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v9, 0x1

    aput-object v0, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v7, v3

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x1d7

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    invoke-virtual {v0, v9}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    invoke-virtual {v0, v9}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    invoke-virtual {v1, v0, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " report after "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MiAntiSDK"

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(ZZ)V
    .locals 13

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    new-instance v1, Ljava/lang/Byte;

    invoke-direct {v1, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v3, v10

    const/4 v0, 0x1

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v10

    aput-object v1, v8, v0

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x1d2

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_7

    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_7

    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p2

    if-eqz p2, :cond_7

    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->q:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    const-string v1, "MiAntiSDK"

    if-eqz p2, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->r:J

    sub-long/2addr v5, v7

    const-wide/32 v7, 0xea60

    cmp-long v3, v5, v7

    if-gez v3, :cond_1

    move v3, v0

    goto :goto_0

    :cond_1
    move v3, v10

    :goto_0
    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b()J

    move-result-wide v5

    const-wide/32 v11, 0x493e0

    sub-long/2addr v5, v11

    cmp-long v5, v5, v7

    if-lez v5, :cond_2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b()J

    move-result-wide v5

    const-wide/32 v11, 0x927c0

    sub-long/2addr v5, v11

    cmp-long v5, v5, v7

    if-lez v5, :cond_2

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->b()J

    move-result-wide v5

    const-wide/32 v11, 0x124f80

    sub-long/2addr v5, v11

    cmp-long p2, v5, v7

    if-gtz p2, :cond_3

    :cond_2
    move v10, v0

    :cond_3
    if-eqz v3, :cond_5

    if-eqz v10, :cond_4

    goto :goto_1

    :cond_4
    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->q:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "foreground time too short, do not send last"

    goto :goto_2

    :cond_5
    :goto_1
    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    invoke-virtual {p2, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p2

    iput p1, p2, Landroid/os/Message;->arg1:I

    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    const-string p1, " send MESSAGE_LAST_REPORT"

    goto :goto_2

    :cond_6
    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->q:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "no success report, do not send last"

    :goto_2
    invoke-static {v1, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->n:Landroid/os/Handler;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    const/4 p1, 0x0

    iput-object p1, v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    return-void
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->n:Landroid/os/Handler;

    return-object p0
.end method

.method private b(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1d6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->k:Ljava/util/Random;

    const v1, 0xea60

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    const v1, 0x493e0

    add-int/2addr v0, v1

    int-to-long v0, v0

    invoke-direct {p0, p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Ljava/lang/String;J)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1d3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->m:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->l:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->n:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1cf

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1, v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .locals 10

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object v0, v2, v4

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v3

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x1d0

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->r:J

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_1

    sub-long v4, v0, v4

    const-wide/16 v8, 0xc8

    cmp-long v2, v4, v8

    if-gez v2, :cond_1

    goto :goto_1

    :cond_1
    iput-wide v0, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->r:J

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k()Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iput-object p1, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " startReport"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MiAntiSDK"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_3

    goto :goto_0

    :cond_3
    const-wide/16 v6, 0x1388

    :goto_0
    invoke-direct {p0, p1, v6, v7}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Ljava/lang/String;J)V

    :cond_4
    :goto_1
    return-void
.end method

.method public a(Z)V
    .locals 9

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x1d1

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " stopReport"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MiAntiSDK"

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->b:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(ZZ)V

    :cond_1
    :goto_0
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/os/Message;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1d4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    if-eq v1, v0, :cond_6

    const/4 v3, 0x2

    if-eq v1, v3, :cond_4

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1

    goto/16 :goto_1

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->g()Lcom/xiaomi/gamecenter/sdk/anti/b;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->i()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v3

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->g()Lcom/xiaomi/gamecenter/sdk/anti/b;

    move-result-object v3

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->i()Ljava/lang/String;

    move-result-object v4

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->fromInt(I)Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move-result-object p1

    invoke-interface {v3, v4, p1, v1}, Lcom/xiaomi/gamecenter/sdk/anti/b;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)V

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "should call MiAntiSDK.init first"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " send last report"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "MiAntiSDK"

    invoke-static {v3, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v0, :cond_5

    move v8, v0

    :cond_5
    invoke-direct {v3, p0, v4, v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$LastReportTask;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_6
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->o:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    return v0

    :cond_7
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v3, p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter$ReportTask;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;Ljava/lang/String;)V

    :goto_0
    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_8
    :goto_1
    return v0
.end method
