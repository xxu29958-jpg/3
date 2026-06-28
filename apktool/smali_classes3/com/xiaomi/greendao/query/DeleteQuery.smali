.class public Lcom/xiaomi/greendao/query/DeleteQuery;
.super Lcom/xiaomi/gamecenter/reportsdk/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/greendao/query/DeleteQuery$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/xiaomi/gamecenter/reportsdk/b<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Lcom/xiaomi/greendao/query/DeleteQuery$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/query/DeleteQuery$b<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/query/DeleteQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/DeleteQuery$b<",
            "TT;>;",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p2, p3, p4}, Lcom/xiaomi/gamecenter/reportsdk/b;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/DeleteQuery;->a:Lcom/xiaomi/greendao/query/DeleteQuery$b;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/xiaomi/greendao/query/DeleteQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;Lcom/xiaomi/greendao/query/DeleteQuery$a;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/xiaomi/greendao/query/DeleteQuery;-><init>(Lcom/xiaomi/greendao/query/DeleteQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;)Lcom/xiaomi/greendao/query/DeleteQuery;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lcom/xiaomi/greendao/query/DeleteQuery<",
            "TT2;>;"
        }
    .end annotation

    new-instance v0, Lcom/xiaomi/greendao/query/DeleteQuery$b;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/reportsdk/b;->toStringArray([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/xiaomi/greendao/query/DeleteQuery$b;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;Lcom/xiaomi/greendao/query/DeleteQuery$a;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/c;->b()Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/greendao/query/DeleteQuery;

    return-object p0
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/query/DeleteQuery;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/DeleteQuery<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/DeleteQuery;->a:Lcom/xiaomi/greendao/query/DeleteQuery$b;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/c;->a(Lcom/xiaomi/gamecenter/reportsdk/b;)Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/greendao/query/DeleteQuery;

    return-object v0
.end method

.method public b()V
    .locals 4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isDbLockedByCurrentThread()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    :try_start_0
    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v1}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v3, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v1
.end method

.method public bridge synthetic setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/b;
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/b;->setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object p1

    return-object p1
.end method
