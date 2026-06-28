.class public Lcom/xiaomi/greendao/async/AsyncSession;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/xiaomi/greendao/AbstractDaoSession;

.field public final b:Lcom/xiaomi/gamecenter/reportsdk/a;

.field public c:I


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/AbstractDaoSession;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/async/AsyncSession;->a:Lcom/xiaomi/greendao/AbstractDaoSession;

    new-instance p1, Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/reportsdk/a;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    return-void
.end method

.method private a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Object;",
            "I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->a:Lcom/xiaomi/greendao/AbstractDaoSession;

    invoke-virtual {v0, p2}, Lcom/xiaomi/greendao/AbstractDaoSession;->getDao(Ljava/lang/Class;)Lcom/xiaomi/greendao/AbstractDao;

    move-result-object v3

    new-instance v1, Lcom/xiaomi/greendao/async/AsyncOperation;

    iget p2, p0, Lcom/xiaomi/greendao/async/AsyncSession;->c:I

    or-int v6, p4, p2

    const/4 v4, 0x0

    move-object v2, p1

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/greendao/async/AsyncOperation;-><init>(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Lcom/xiaomi/greendao/AbstractDao;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;I)V

    iget-object p1, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/reportsdk/a;->a(Lcom/xiaomi/greendao/async/AsyncOperation;)V

    return-object v1
.end method

.method private a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 7

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->a:Lcom/xiaomi/greendao/AbstractDaoSession;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDaoSession;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    new-instance v1, Lcom/xiaomi/greendao/async/AsyncOperation;

    iget v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->c:I

    or-int v6, p3, v0

    const/4 v3, 0x0

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/greendao/async/AsyncOperation;-><init>(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Lcom/xiaomi/greendao/AbstractDao;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;I)V

    iget-object p1, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/reportsdk/a;->a(Lcom/xiaomi/greendao/async/AsyncOperation;)V

    return-object v1
.end method

.method private b(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a()I
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/a;->c()I

    move-result v0

    return v0
.end method

.method public a(Lcom/xiaomi/greendao/query/Query;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/Query<",
            "*>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/query/Query;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/xiaomi/greendao/query/Query;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/Query<",
            "*>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->QueryList:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Ljava/lang/Class;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteAll:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public varargs a(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;I[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p3, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ljava/lang/Iterable;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Load:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public varargs a(Ljava/lang/Class;[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Insert:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Runnable;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Ljava/lang/Runnable;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Runnable;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->TransactionRunnable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/concurrent/Callable;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "*>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Ljava/util/concurrent/Callable;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/concurrent/Callable;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "*>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->TransactionCallable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/a;->a(I)V

    return-void
.end method

.method public a(Lcom/xiaomi/greendao/async/a;)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/a;->a(Lcom/xiaomi/greendao/async/a;)V

    return-void
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/a;->d()I

    move-result v0

    return v0
.end method

.method public b(Lcom/xiaomi/greendao/query/Query;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/Query<",
            "*>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Lcom/xiaomi/greendao/query/Query;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/xiaomi/greendao/query/Query;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/Query<",
            "*>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->QueryUnique:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Class;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Ljava/lang/Class;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Class;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->LoadAll:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public varargs b(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;I[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertOrReplaceInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p3, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Class;Ljava/lang/Iterable;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertOrReplaceInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public varargs b(Ljava/lang/Class;[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertOrReplace:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public b(I)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/a;->b(I)V

    return-void
.end method

.method public b(Lcom/xiaomi/greendao/async/a;)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/a;->b(Lcom/xiaomi/greendao/async/a;)V

    return-void
.end method

.method public c(Ljava/lang/Class;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->c(Ljava/lang/Class;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Class;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Count:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;I[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->UpdateInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p3, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Class;Ljava/lang/Iterable;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->c(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->UpdateInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Ljava/lang/Class;[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->c(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->c(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Update:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public c()Lcom/xiaomi/greendao/async/a;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/a;->a()Lcom/xiaomi/greendao/async/a;

    move-result-object v0

    return-object v0
.end method

.method public c(I)Z
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/reportsdk/a;->c(I)Z

    move-result p1

    return p1
.end method

.method public varargs d(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;I[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p3, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Class;Ljava/lang/Iterable;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->d(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Class;Ljava/lang/Iterable;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/Iterable<",
            "TE;>;I)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/xiaomi/greendao/async/AsyncSession;->a(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Class;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public varargs d(Ljava/lang/Class;[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;[TE;)",
            "Lcom/xiaomi/greendao/async/AsyncOperation;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->d(Ljava/lang/Class;I[Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->d(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Delete:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public d()Lcom/xiaomi/greendao/async/a;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/a;->b()Lcom/xiaomi/greendao/async/a;

    move-result-object v0

    return-object v0
.end method

.method public d(I)V
    .locals 0

    iput p1, p0, Lcom/xiaomi/greendao/async/AsyncSession;->c:I

    return-void
.end method

.method public e(Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->e(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public e(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteByKey:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public e()Z
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/a;->e()Z

    move-result v0

    return v0
.end method

.method public f(Ljava/lang/Object;)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/greendao/async/AsyncSession;->f(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public f(Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Refresh:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-direct {p0, v0, p1, p2}, Lcom/xiaomi/greendao/async/AsyncSession;->b(Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;Ljava/lang/Object;I)Lcom/xiaomi/greendao/async/AsyncOperation;

    move-result-object p1

    return-object p1
.end method

.method public f()V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->b:Lcom/xiaomi/gamecenter/reportsdk/a;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/a;->f()V

    return-void
.end method

.method public g()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/greendao/async/AsyncSession;->c:I

    return v0
.end method
