.class public Lcom/bantuxiaomi/utility/j;
.super Ljava/lang/Object;
.source "ThreadPool.java"


# static fields
.field private static volatile a:Lcom/bantuxiaomi/utility/j; = null

.field private static final b:I = 0x5

.field private static final c:I = 0x8

.field private static final d:I


# instance fields
.field private e:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method private constructor <init>()V
    .locals 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/j;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 20
    iget-object v0, p0, Lcom/bantuxiaomi/utility/j;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    if-nez v0, :cond_0

    .line 21
    new-instance v6, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    .line 22
    .local v6, "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x5

    const/16 v2, 0x8

    const-wide/16 v3, 0x0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/bantuxiaomi/utility/j;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 24
    .end local v6    # "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    :cond_0
    return-void
.end method

.method public static a()Lcom/bantuxiaomi/utility/j;
    .locals 2

    .prologue
    .line 27
    sget-object v0, Lcom/bantuxiaomi/utility/j;->a:Lcom/bantuxiaomi/utility/j;

    if-nez v0, :cond_1

    .line 28
    const-class v1, Lcom/bantuxiaomi/utility/j;

    monitor-enter v1

    .line 29
    :try_start_0
    sget-object v0, Lcom/bantuxiaomi/utility/j;->a:Lcom/bantuxiaomi/utility/j;

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Lcom/bantuxiaomi/utility/j;

    invoke-direct {v0}, Lcom/bantuxiaomi/utility/j;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/utility/j;->a:Lcom/bantuxiaomi/utility/j;

    .line 28
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    :cond_1
    sget-object v0, Lcom/bantuxiaomi/utility/j;->a:Lcom/bantuxiaomi/utility/j;

    return-object v0

    .line 28
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private b()V
    .locals 1

    .prologue
    .line 42
    iget-object v0, p0, Lcom/bantuxiaomi/utility/j;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 43
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "command"    # Ljava/lang/Runnable;

    .prologue
    .line 38
    iget-object v0, p0, Lcom/bantuxiaomi/utility/j;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 39
    return-void
.end method
