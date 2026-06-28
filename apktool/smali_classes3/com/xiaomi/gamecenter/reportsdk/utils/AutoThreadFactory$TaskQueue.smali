.class public Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TaskQueue"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;
    }
.end annotation


# static fields
.field public static final DEF_MAX_WAIT_TIME:I = 0xea60


# instance fields
.field public contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

.field public name:Ljava/lang/String;

.field public priority:I

.field public wait_time:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0xea60

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->wait_time:J

    const/4 v0, 0x3

    iput v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->priority:I

    return-void
.end method

.method public constructor <init>(JILjava/lang/String;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0xea60

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->wait_time:J

    const/4 v2, 0x3

    iput v2, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->priority:I

    const/4 v3, 0x1

    if-lt p3, v3, :cond_1

    const/16 v3, 0xa

    if-le p3, v3, :cond_0

    goto :goto_0

    :cond_0
    iput p3, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->priority:I

    goto :goto_1

    :cond_1
    :goto_0
    iput v2, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->priority:I

    :goto_1
    cmp-long p3, p1, v0

    if-gez p3, :cond_2

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->wait_time:J

    goto :goto_2

    :cond_2
    iput-wide p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->wait_time:J

    :goto_2
    iput-object p4, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->name:Ljava/lang/String;

    return-void
.end method

.method public static synthetic access$200(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;)J
    .locals 2

    iget-wide v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->wait_time:J

    return-wide v0
.end method

.method public static synthetic access$302(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;)Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    return-object p1
.end method

.method private checkThreadStatus()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;-><init>(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->name:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    iget v1, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->priority:I

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_1
    invoke-static {v0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->access$000(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;-><init>(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->name:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public appendTask(Ljava/lang/Runnable;)V
    .locals 1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->checkThreadStatus()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->append(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public appendTask([Ljava/lang/Runnable;)V
    .locals 1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->checkThreadStatus()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->append([Ljava/lang/Runnable;)V

    return-void
.end method

.method public getTaskCount()I
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->access$100(Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public terminat()V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue;->contoller:Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/utils/AutoThreadFactory$TaskQueue$WorkThreads;->cancel()V

    :cond_0
    return-void
.end method
