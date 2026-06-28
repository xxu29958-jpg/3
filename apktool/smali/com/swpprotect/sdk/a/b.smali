.class public Lcom/swpprotect/sdk/a/b;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/lang/String; = "MoveEvent"

.field private static b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/swpprotect/sdk/a/a;",
            ">;"
        }
    .end annotation
.end field

.field private static c:Ljava/util/Timer;

.field private static d:J

.field private static e:Ljava/util/concurrent/locks/Lock;

.field private static f:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static g:Z

.field private static h:I

.field private static i:I

.field private static j:I

.field private static k:Ljava/lang/String;

.field private static l:Ljava/lang/String;

.field private static m:Ljava/lang/String;

.field private static n:Ljava/lang/String;

.field private static o:I

.field private static p:I

.field private static q:I

.field private static r:Ljava/util/concurrent/locks/Lock;

.field private static s:Ljava/util/TimerTask;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xfa0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/swpprotect/sdk/a/b;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    sput-object v0, Lcom/swpprotect/sdk/a/b;->c:Ljava/util/Timer;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/swpprotect/sdk/a/b;->d:J

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/swpprotect/sdk/a/b;->e:Ljava/util/concurrent/locks/Lock;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/swpprotect/sdk/a/b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    sput-boolean v1, Lcom/swpprotect/sdk/a/b;->g:Z

    sput v1, Lcom/swpprotect/sdk/a/b;->h:I

    sput v1, Lcom/swpprotect/sdk/a/b;->i:I

    sput v1, Lcom/swpprotect/sdk/a/b;->j:I

    const-string v0, ""

    sput-object v0, Lcom/swpprotect/sdk/a/b;->k:Ljava/lang/String;

    sput-object v0, Lcom/swpprotect/sdk/a/b;->l:Ljava/lang/String;

    const-string v2, "582845"

    sput-object v2, Lcom/swpprotect/sdk/a/b;->m:Ljava/lang/String;

    sput-object v0, Lcom/swpprotect/sdk/a/b;->n:Ljava/lang/String;

    const/high16 v0, 0xa00000

    sput v0, Lcom/swpprotect/sdk/a/b;->o:I

    sput v1, Lcom/swpprotect/sdk/a/b;->p:I

    const v0, 0x493e0

    sput v0, Lcom/swpprotect/sdk/a/b;->q:I

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/swpprotect/sdk/a/b;->r:Ljava/util/concurrent/locks/Lock;

    new-instance v0, Lcom/swpprotect/sdk/a/b$1;

    invoke-direct {v0}, Lcom/swpprotect/sdk/a/b$1;-><init>()V

    sput-object v0, Lcom/swpprotect/sdk/a/b;->s:Ljava/util/TimerTask;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(JIIIFF)V
    .locals 9

    const/4 v0, 0x0

    cmpg-float v1, p5, v0

    if-gez v1, :cond_0

    move p5, v0

    goto :goto_0

    :cond_0
    sget v1, Lcom/swpprotect/sdk/a/b;->h:I

    int-to-float v2, v1

    cmpl-float v2, p5, v2

    if-lez v2, :cond_1

    int-to-float p5, v1

    :cond_1
    :goto_0
    cmpg-float v1, p6, v0

    if-gez v1, :cond_2

    move p6, v0

    goto :goto_1

    :cond_2
    sget v0, Lcom/swpprotect/sdk/a/b;->i:I

    int-to-float v1, v0

    cmpl-float v1, p6, v1

    if-lez v1, :cond_3

    int-to-float p6, v0

    :cond_3
    :goto_1
    new-instance v0, Lcom/swpprotect/sdk/a/a;

    move-object v1, v0

    move-wide v2, p0

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/swpprotect/sdk/a/a;-><init>(JIIIFF)V

    sget-object v1, Lcom/swpprotect/sdk/a/b;->e:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    sget-object v1, Lcom/swpprotect/sdk/a/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/swpprotect/sdk/a/b;->e:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "time: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " action: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " orientation: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " tooltype: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " rawX: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " rawY: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;)V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/swpprotect/sdk/a/b;->n:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v0, Lcom/swpprotect/sdk/a/b;->h:I

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput p0, Lcom/swpprotect/sdk/a/b;->i:I

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/swpprotect/sdk/a/b;->m:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/swpprotect/sdk/a/b;->k:Ljava/lang/String;

    sput-object p1, Lcom/swpprotect/sdk/a/b;->l:Ljava/lang/String;

    invoke-static {}, Lcom/swpprotect/sdk/a/b;->c()V

    sget-object p0, Lcom/swpprotect/sdk/a/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 p0, 0x0

    sput p0, Lcom/swpprotect/sdk/a/b;->p:I

    sget-object p0, Lcom/swpprotect/sdk/a/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method

.method public static a(Ljava/util/List;Z)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/swpprotect/sdk/a/a;",
            ">;Z)[B"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/swpprotect/sdk/a/a;

    iget-wide v0, p1, Lcom/swpprotect/sdk/a/a;->a:J

    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x1000

    invoke-direct {p1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    :try_start_0
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v2, v0, v1}, Ljava/io/DataOutputStream;->writeLong(J)V

    sget v3, Lcom/swpprotect/sdk/a/b;->i:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    sget v3, Lcom/swpprotect/sdk/a/b;->h:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/swpprotect/sdk/a/a;

    iget-wide v4, v3, Lcom/swpprotect/sdk/a/a;->a:J

    sub-long/2addr v4, v0

    invoke-static {v4, v5}, Lcom/swpprotect/sdk/a/c;->a(J)[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->write([B)V

    iget-byte v4, v3, Lcom/swpprotect/sdk/a/a;->b:B

    and-int/lit8 v4, v4, 0x7

    shl-int/lit8 v4, v4, 0x5

    iget-byte v5, v3, Lcom/swpprotect/sdk/a/a;->c:B

    and-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0x3

    or-int/2addr v4, v5

    iget-byte v5, v3, Lcom/swpprotect/sdk/a/a;->d:B

    and-int/lit8 v5, v5, 0x7

    or-int/2addr v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget-short v4, v3, Lcom/swpprotect/sdk/a/a;->e:S

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget-short v3, v3, Lcom/swpprotect/sdk/a/a;->f:S

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    :try_start_1
    sget-object v0, Lcom/swpprotect/sdk/a/b;->a:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "cpu"

    sget v2, Lcom/swpprotect/sdk/a/b;->j:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "platform"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "role_account"

    sget-object v2, Lcom/swpprotect/sdk/a/b;->k:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "role_id"

    sget-object v2, Lcom/swpprotect/sdk/a/b;->l:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "event"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "package"

    sget-object v1, Lcom/swpprotect/sdk/a/b;->n:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    :try_start_1
    sget-object v1, Lcom/swpprotect/sdk/a/b;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b()V
    .locals 1

    return-void

    sget-boolean v0, Lcom/swpprotect/sdk/a/b;->g:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "startMonitor begin"

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/swpprotect/sdk/a/b$2;

    invoke-direct {v0}, Lcom/swpprotect/sdk/a/b$2;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static b(Landroid/app/Activity;)V
    .locals 2

    return-void

    const-class v0, Lcom/swpprotect/sdk/a/b;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/swpprotect/sdk/a/b;->g:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/swpprotect/sdk/a/b;->g:Z

    invoke-static {p0}, Lcom/swpprotect/sdk/a/b;->a(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/swpprotect/sdk/a/b;->c(Landroid/app/Activity;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static c()V
    .locals 2

    sget-object v0, Lcom/swpprotect/sdk/a/b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private static c(Landroid/app/Activity;)V
    .locals 6

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Landroid/view/View;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    new-instance v2, Lcom/swpprotect/sdk/a/b$3;

    invoke-direct {v2, p0}, Lcom/swpprotect/sdk/a/b$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/swpprotect/sdk/a/b;->c:Ljava/util/Timer;

    sget-object v1, Lcom/swpprotect/sdk/a/b;->s:Ljava/util/TimerTask;

    const-wide/16 v2, 0x2710

    const-wide/16 v4, 0x7530

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/swpprotect/sdk/a/b;->d:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    sget-object v0, Lcom/swpprotect/sdk/a/b;->a:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic d()V
    .locals 0

    invoke-static {}, Lcom/swpprotect/sdk/a/b;->j()V

    return-void
.end method

.method static synthetic e()V
    .locals 0

    invoke-static {}, Lcom/swpprotect/sdk/a/b;->k()V

    return-void
.end method

.method static synthetic f()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/swpprotect/sdk/a/b;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic g()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/swpprotect/sdk/a/b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic h()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/swpprotect/sdk/a/b;->k:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic i()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/swpprotect/sdk/a/b;->l:Ljava/lang/String;

    return-object v0
.end method

.method private static j()V
    .locals 6

    const-string v0, "packDataAndSend begin "

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/swpprotect/sdk/a/b;->d:J

    sub-long/2addr v0, v2

    sget-object v2, Lcom/swpprotect/sdk/a/b;->e:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    sget-object v2, Lcom/swpprotect/sdk/a/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0xfa0

    if-ge v2, v3, :cond_0

    sget v2, Lcom/swpprotect/sdk/a/b;->q:I

    int-to-long v4, v2

    cmp-long v0, v0, v4

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "condition is not ok, event size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/swpprotect/sdk/a/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " time interval:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/swpprotect/sdk/a/b;->q:I

    div-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/swpprotect/sdk/a/b;->e:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :cond_0
    sget-object v0, Lcom/swpprotect/sdk/a/b;->b:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v1, Lcom/swpprotect/sdk/a/b;->b:Ljava/util/ArrayList;

    sget-object v1, Lcom/swpprotect/sdk/a/b;->e:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/swpprotect/sdk/a/b;->a(Ljava/util/List;Z)[B

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-static {v1}, Lcom/swpprotect/sdk/a/c;->a([B)[B

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    sget-object v1, Lcom/swpprotect/sdk/a/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    sget v1, Lcom/swpprotect/sdk/a/b;->p:I

    sget v2, Lcom/swpprotect/sdk/a/b;->o:I

    if-le v1, v2, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uploaded data exceed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/swpprotect/sdk/a/b;->p:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/swpprotect/sdk/a/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    sget-object v0, Lcom/swpprotect/sdk/a/b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :cond_3
    array-length v2, v0

    add-int/2addr v1, v2

    sput v1, Lcom/swpprotect/sdk/a/b;->p:I

    sget-object v1, Lcom/swpprotect/sdk/a/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/swpprotect/sdk/a/b;->d:J

    invoke-static {v0}, Lcom/swpprotect/sdk/a/b;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/swpprotect/sdk/a/b;->m:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static k()V
    .locals 4

    const-string v0, "found activity: "

    const-class v1, Lcom/swpprotect/sdk/a/b;

    monitor-enter v1

    :try_start_0
    sget-boolean v2, Lcom/swpprotect/sdk/a/b;->g:Z

    if-eqz v2, :cond_0

    monitor-exit v1

    return-void

    :cond_0
    invoke-static {}, Lcom/swpprotect/sdk/a/c;->a()Landroid/app/Activity;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v0, "find activity error"

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    monitor-exit v1

    return-void

    :cond_1
    const/4 v3, 0x1

    sput-boolean v3, Lcom/swpprotect/sdk/a/b;->g:Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/swpprotect/sdk/a/b;->a(Landroid/app/Activity;)V

    invoke-static {v2}, Lcom/swpprotect/sdk/a/b;->c(Landroid/app/Activity;)V

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method
