.class public Lcom/xiaomi/greendao/async/AsyncOperation;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;
    }
.end annotation


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x2

.field public static final c:I = 0x4


# instance fields
.field public final d:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public final e:Lcom/xiaomi/greendao/AbstractDao;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/AbstractDao<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Landroid/database/sqlite/SQLiteDatabase;

.field public final g:Ljava/lang/Object;

.field public final h:I

.field public volatile i:J

.field public volatile j:J

.field public volatile k:Z

.field public volatile l:Ljava/lang/Throwable;

.field public final m:Ljava/lang/Exception;

.field public volatile n:Ljava/lang/Object;

.field public volatile o:I

.field public p:I


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Lcom/xiaomi/greendao/AbstractDao;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "**>;",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/Object;",
            "I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->d:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    iput p5, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->h:I

    iput-object p2, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->e:Lcom/xiaomi/greendao/AbstractDao;

    iput-object p3, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->f:Landroid/database/sqlite/SQLiteDatabase;

    iput-object p4, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->g:Ljava/lang/Object;

    and-int/lit8 p1, p5, 0x4

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/Exception;

    const-string p2, "AsyncOperation was created here"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->m:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Throwable;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->l:Ljava/lang/Throwable;

    return-object v0
.end method

.method public a(Ljava/lang/Throwable;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->l:Ljava/lang/Throwable;

    return-void
.end method

.method public declared-synchronized a(I)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    int-to-long v0, p1

    :try_start_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    new-instance v0, Lcom/xiaomi/greendao/DaoException;

    const-string v1, "Interrupted while waiting for operation to complete"

    invoke-direct {v0, v1, p1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    :goto_0
    iget-boolean p1, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public a(Lcom/xiaomi/greendao/async/AsyncOperation;)Z
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/greendao/async/AsyncOperation;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/xiaomi/greendao/async/AsyncOperation;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/greendao/async/AsyncOperation;->f()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {p1}, Lcom/xiaomi/greendao/async/AsyncOperation;->f()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public b()Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->d:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    return-object v0
.end method

.method public c()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->g:Ljava/lang/Object;

    return-object v0
.end method

.method public declared-synchronized d()Ljava/lang/Object;
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/greendao/async/AsyncOperation;->l()Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->l:Ljava/lang/Throwable;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->n:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_1
    :try_start_1
    new-instance v0, Lcom/xiaomi/greendao/async/AsyncDaoException;

    iget-object v1, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->l:Ljava/lang/Throwable;

    invoke-direct {v0, p0, v1}, Lcom/xiaomi/greendao/async/AsyncDaoException;-><init>(Lcom/xiaomi/greendao/async/AsyncOperation;Ljava/lang/Throwable;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public e()Z
    .locals 2

    iget v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->h:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public f()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->f:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->e:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public g()J
    .locals 2

    iget-wide v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->i:J

    return-wide v0
.end method

.method public h()J
    .locals 2

    iget-wide v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->j:J

    return-wide v0
.end method

.method public i()J
    .locals 4

    iget-wide v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->j:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->j:J

    iget-wide v2, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->i:J

    sub-long/2addr v0, v2

    return-wide v0

    :cond_0
    new-instance v0, Lcom/xiaomi/greendao/DaoException;

    const-string v1, "This operation did not yet complete"

    invoke-direct {v0, v1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public j()Z
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->l:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public k()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z

    return v0
.end method

.method public declared-synchronized l()Ljava/lang/Object;
    .locals 3

    monitor-enter p0

    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v1, Lcom/xiaomi/greendao/DaoException;

    const-string v2, "Interrupted while waiting for operation to complete"

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->n:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public declared-synchronized m()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public n()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->l:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public o()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->o:I

    return v0
.end method

.method public p()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->p:I

    return v0
.end method

.method public q()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->i:J

    iput-wide v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->j:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->k:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->l:Ljava/lang/Throwable;

    iput-object v1, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->n:Ljava/lang/Object;

    iput v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->o:I

    return-void
.end method

.method public r()Ljava/lang/Exception;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncOperation;->m:Ljava/lang/Exception;

    return-object v0
.end method
