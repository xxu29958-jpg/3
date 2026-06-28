.class public Lcom/xiaomi/onetrack/c/v;
.super Landroid/os/Handler;


# static fields
.field private static final a:Ljava/lang/String; = "UploadTimer"

.field private static final b:I = 0x1388

.field private static final c:I = 0x3a98

.field private static final d:I = 0x124f80


# instance fields
.field private final e:I

.field private final f:I

.field private final g:I

.field private h:I

.field private i:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 1

    .line 30
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/16 p1, 0x3e8

    .line 22
    iput p1, p0, Lcom/xiaomi/onetrack/c/v;->e:I

    const/16 p1, 0x2710

    .line 23
    iput p1, p0, Lcom/xiaomi/onetrack/c/v;->f:I

    const v0, 0x124f80

    .line 24
    iput v0, p0, Lcom/xiaomi/onetrack/c/v;->g:I

    .line 26
    iput p1, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    .line 27
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/xiaomi/onetrack/c/v;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/onetrack/c/v;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/xiaomi/onetrack/c/v;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private a(IJ)V
    .locals 2

    .line 91
    invoke-virtual {p0, p1}, Lcom/xiaomi/onetrack/c/v;->removeMessages(I)V

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "will post msg, prio="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", delay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UploadTimer"

    invoke-static {v1, v0}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    invoke-virtual {p0, p1, p2, p3}, Lcom/xiaomi/onetrack/c/v;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private b()V
    .locals 4

    .line 72
    invoke-static {}, Lcom/xiaomi/onetrack/c/y;->a()Lcom/xiaomi/onetrack/c/y;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/xiaomi/onetrack/c/y;->a(I)Z

    move-result v0

    .line 74
    const-string v2, "UploadTimer"

    if-nez v0, :cond_1

    const/16 v0, 0x3e8

    .line 75
    invoke-virtual {p0, v0}, Lcom/xiaomi/onetrack/c/v;->removeMessages(I)V

    .line 76
    iget v3, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    mul-int/2addr v3, v1

    iput v3, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    const v1, 0x124f80

    if-le v3, v1, :cond_0

    .line 78
    iput v1, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    .line 80
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "will restart retry msg after "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget v1, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/xiaomi/onetrack/c/v;->sendEmptyMessageDelayed(IJ)Z

    return-void

    :cond_1
    const/16 v0, 0x2710

    .line 84
    iput v0, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    .line 85
    const-string v0, "retry success"

    invoke-static {v2, v0}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 123
    new-instance v0, Lcom/xiaomi/onetrack/c/x;

    invoke-direct {v0, p0}, Lcom/xiaomi/onetrack/c/x;-><init>(Lcom/xiaomi/onetrack/c/v;)V

    invoke-static {v0}, Lcom/xiaomi/onetrack/util/i;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(IZ)V
    .locals 4

    const/16 v0, 0x3e8

    .line 34
    invoke-virtual {p0, v0}, Lcom/xiaomi/onetrack/c/v;->hasMessages(I)Z

    move-result v0

    const-string v1, "UploadTimer"

    if-eqz v0, :cond_0

    .line 36
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "in retry mode, return, prio="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 40
    invoke-virtual {p0, p1}, Lcom/xiaomi/onetrack/c/v;->removeMessages(I)V

    .line 42
    :cond_1
    invoke-virtual {p0, p1}, Lcom/xiaomi/onetrack/c/v;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p2, :cond_2

    const-wide/16 v2, 0x0

    goto :goto_0

    .line 43
    :cond_2
    invoke-static {p1}, Lcom/xiaomi/onetrack/b/m;->a(I)I

    move-result p2

    int-to-long v2, p2

    .line 44
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "will check prio="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", delay="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-direct {p0, p1, v2, v3}, Lcom/xiaomi/onetrack/c/v;->a(IJ)V

    :cond_3
    return-void
.end method

.method public a(Z)V
    .locals 1

    .line 97
    new-instance v0, Lcom/xiaomi/onetrack/c/w;

    invoke-direct {v0, p0, p1}, Lcom/xiaomi/onetrack/c/w;-><init>(Lcom/xiaomi/onetrack/c/v;Z)V

    invoke-static {v0}, Lcom/xiaomi/onetrack/c/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 51
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 52
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_0

    .line 53
    invoke-direct {p0}, Lcom/xiaomi/onetrack/c/v;->b()V

    return-void

    .line 57
    :cond_0
    iget p1, p1, Landroid/os/Message;->what:I

    .line 58
    invoke-static {}, Lcom/xiaomi/onetrack/c/y;->a()Lcom/xiaomi/onetrack/c/y;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/xiaomi/onetrack/c/y;->a(I)Z

    move-result v0

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handleCheckUpload ret="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", prio="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "UploadTimer"

    invoke-static {v2, p1}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_1

    .line 61
    const-string p1, "handleCheckUpload failed, will check if need to send retry msg"

    invoke-static {v2, p1}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0, v1}, Lcom/xiaomi/onetrack/c/v;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_1

    .line 64
    iget p1, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    int-to-long v3, p1

    invoke-virtual {p0, v1, v3, v4}, Lcom/xiaomi/onetrack/c/v;->sendEmptyMessageDelayed(IJ)Z

    .line 65
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "fire retry timer after "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/xiaomi/onetrack/c/v;->h:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
