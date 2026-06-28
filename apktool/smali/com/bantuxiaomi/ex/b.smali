.class public Lcom/bantuxiaomi/ex/b;
.super Ljava/lang/Object;
.source "ExHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib ExH"

.field private static volatile b:Lcom/bantuxiaomi/ex/b;

.field private static c:Landroid/content/Context;


# instance fields
.field private d:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/ex/b;->c:Landroid/content/Context;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/bantuxiaomi/ex/b;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 29
    sget-object v0, Lcom/bantuxiaomi/ex/b;->b:Lcom/bantuxiaomi/ex/b;

    if-nez v0, :cond_2

    .line 30
    const-class v1, Lcom/bantuxiaomi/ex/b;

    monitor-enter v1

    .line 31
    if-nez p0, :cond_0

    .line 32
    :try_start_0
    const-string v0, "BaseLib ExH"

    const-string v2, "ExHandler getInstance context is null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    monitor-exit v1

    const/4 v0, 0x0

    .line 45
    :goto_0
    return-object v0

    .line 36
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/ex/b;->b:Lcom/bantuxiaomi/ex/b;

    if-nez v0, :cond_1

    .line 37
    new-instance v0, Lcom/bantuxiaomi/ex/b;

    invoke-direct {v0}, Lcom/bantuxiaomi/ex/b;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/ex/b;->b:Lcom/bantuxiaomi/ex/b;

    .line 38
    sput-object p0, Lcom/bantuxiaomi/ex/b;->c:Landroid/content/Context;

    .line 39
    const-string v0, "BaseLib ExH"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ExHandler getInstance mContext = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    sget-object v3, Lcom/bantuxiaomi/ex/b;->c:Landroid/content/Context;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 39
    invoke-static {v0, v2}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    :cond_2
    sget-object v0, Lcom/bantuxiaomi/ex/b;->b:Lcom/bantuxiaomi/ex/b;

    goto :goto_0

    .line 30
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public final a()V
    .locals 2

    .prologue
    .line 49
    sget-object v0, Lcom/bantuxiaomi/ex/b;->c:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 50
    const-string v0, "BaseLib ExH"

    const-string v1, "ExHandler init context is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    :goto_0
    return-void

    .line 54
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/ex/b;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 55
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    goto :goto_0
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2
    .param p1, "thread"    # Ljava/lang/Thread;
    .param p2, "ex"    # Ljava/lang/Throwable;

    .prologue
    .line 61
    const-string v0, "BaseLib ExH"

    const-string v1, "ExHandler uncaughtException"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    sget-object v0, Lcom/bantuxiaomi/ex/b;->c:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 64
    const-string v0, "BaseLib ExH"

    const-string v1, "ExHandler uncaughtException context is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :goto_0
    return-void

    .line 67
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->UNCERTAIN:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {p2, v0}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    .line 76
    invoke-static {p2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/ex/b;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    .line 79
    const-string v0, "BaseLib ExH"

    const-string v1, "ExHandler uncaughtException...if"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/ex/b;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 82
    :cond_1
    const-string v0, "BaseLib ExH"

    const-string v1, "ExHandler uncaughtException...else"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    goto :goto_0
.end method
