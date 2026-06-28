.class public Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/MiCommplatform;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LoginRunnable"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

.field private final b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final c:Ljava/lang/String;

.field private final d:J


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/app/Activity;Ljava/lang/String;J)V
    .locals 1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v0, "LoginRunnable init"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->b:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->c:Ljava/lang/String;

    iput-wide p4, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->d:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xee

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v1, "LoginRunnable run"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    const/4 v1, 0x2

    iput v1, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->k()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "miLogin_dismissOverlay_fail_ex:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    const/4 v1, 0x3

    iput v1, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$1000(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_1

    :goto_1
    :try_start_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->a:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$1000(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v3, v4, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_1

    const-wide/16 v0, 0x32

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "miLogin error:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->c:Ljava/lang/String;

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$LoginRunnable;->d:J

    invoke-static {v0, v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$1100(Landroid/app/Activity;Ljava/lang/String;J)V

    return-void
.end method
