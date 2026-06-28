.class public Lcom/xiaomi/greendao/query/CountQuery;
.super Lcom/xiaomi/gamecenter/reportsdk/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/greendao/query/CountQuery$b;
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
.field public final a:Lcom/xiaomi/greendao/query/CountQuery$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/query/CountQuery$b<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/query/CountQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/CountQuery$b<",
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

    iput-object p1, p0, Lcom/xiaomi/greendao/query/CountQuery;->a:Lcom/xiaomi/greendao/query/CountQuery$b;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/xiaomi/greendao/query/CountQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;Lcom/xiaomi/greendao/query/CountQuery$a;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/xiaomi/greendao/query/CountQuery;-><init>(Lcom/xiaomi/greendao/query/CountQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;)Lcom/xiaomi/greendao/query/CountQuery;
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
            "Lcom/xiaomi/greendao/query/CountQuery<",
            "TT2;>;"
        }
    .end annotation

    new-instance v0, Lcom/xiaomi/greendao/query/CountQuery$b;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/reportsdk/b;->toStringArray([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/xiaomi/greendao/query/CountQuery$b;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;Lcom/xiaomi/greendao/query/CountQuery$a;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/c;->b()Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/greendao/query/CountQuery;

    return-object p0
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/query/CountQuery;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/CountQuery<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/CountQuery;->a:Lcom/xiaomi/greendao/query/CountQuery$b;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/c;->a(Lcom/xiaomi/gamecenter/reportsdk/b;)Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/greendao/query/CountQuery;

    return-object v0
.end method

.method public b()J
    .locals 5

    const-string v0, "Unexpected column count: "

    const-string v1, "Unexpected row count: "

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v2}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    iget-object v3, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v4, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Landroid/database/Cursor;->isLast()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Landroid/database/Cursor;->getColumnCount()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    const/4 v0, 0x0

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    return-wide v0

    :cond_0
    :try_start_1
    new-instance v1, Lcom/xiaomi/greendao/DaoException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Landroid/database/Cursor;->getColumnCount()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    new-instance v0, Lcom/xiaomi/greendao/DaoException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Lcom/xiaomi/greendao/DaoException;

    const-string v1, "No result for count"

    invoke-direct {v0, v1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v0
.end method

.method public bridge synthetic setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/b;
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/b;->setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object p1

    return-object p1
.end method
