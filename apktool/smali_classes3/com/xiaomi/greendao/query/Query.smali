.class public Lcom/xiaomi/greendao/query/Query;
.super Lcom/xiaomi/gamecenter/reportsdk/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/greendao/query/Query$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/xiaomi/gamecenter/reportsdk/d<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Lcom/xiaomi/greendao/query/Query$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/query/Query$b<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/query/Query$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/Query$b<",
            "TT;>;",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/gamecenter/reportsdk/d;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V

    iput-object p1, v0, Lcom/xiaomi/greendao/query/Query;->a:Lcom/xiaomi/greendao/query/Query$b;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/xiaomi/greendao/query/Query$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;IILcom/xiaomi/greendao/query/Query$a;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/xiaomi/greendao/query/Query;-><init>(Lcom/xiaomi/greendao/query/Query$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V

    return-void
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;)Lcom/xiaomi/greendao/query/Query;
    .locals 1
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
            "Lcom/xiaomi/greendao/query/Query<",
            "TT2;>;"
        }
    .end annotation

    const/4 v0, -0x1

    invoke-static {p0, p1, p2, v0, v0}, Lcom/xiaomi/greendao/query/Query;->a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;II)Lcom/xiaomi/greendao/query/Query;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;II)Lcom/xiaomi/greendao/query/Query;
    .locals 6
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
            "II)",
            "Lcom/xiaomi/greendao/query/Query<",
            "TT2;>;"
        }
    .end annotation

    new-instance v0, Lcom/xiaomi/greendao/query/Query$b;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/reportsdk/b;->toStringArray([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/greendao/query/Query$b;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/c;->b()Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/greendao/query/Query;

    return-object p0
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/query/Query;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/Query<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/Query;->a:Lcom/xiaomi/greendao/query/Query$b;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/c;->a(Lcom/xiaomi/gamecenter/reportsdk/b;)Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/greendao/query/Query;

    return-object v0
.end method

.method public a(ILjava/lang/Boolean;)Lcom/xiaomi/greendao/query/Query;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Boolean;",
            ")",
            "Lcom/xiaomi/greendao/query/Query<",
            "TT;>;"
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/d;->setParameter(ILjava/lang/Boolean;)Lcom/xiaomi/gamecenter/reportsdk/d;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/greendao/query/Query;

    return-object p1
.end method

.method public a(ILjava/lang/Object;)Lcom/xiaomi/greendao/query/Query;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Lcom/xiaomi/greendao/query/Query<",
            "TT;>;"
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/d;->setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/d;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/greendao/query/Query;

    return-object p1
.end method

.method public a(ILjava/util/Date;)Lcom/xiaomi/greendao/query/Query;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Date;",
            ")",
            "Lcom/xiaomi/greendao/query/Query<",
            "TT;>;"
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/d;->setParameter(ILjava/util/Date;)Lcom/xiaomi/gamecenter/reportsdk/d;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/greendao/query/Query;

    return-object p1
.end method

.method public b()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->daoAccess:Lcom/xiaomi/greendao/InternalQueryDaoAccess;

    invoke-virtual {v1, v0}, Lcom/xiaomi/greendao/InternalQueryDaoAccess;->a(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public c()Lcom/xiaomi/greendao/query/LazyList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/LazyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/greendao/query/LazyList;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->daoAccess:Lcom/xiaomi/greendao/InternalQueryDaoAccess;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v0, v3}, Lcom/xiaomi/greendao/query/LazyList;-><init>(Lcom/xiaomi/greendao/InternalQueryDaoAccess;Landroid/database/Cursor;Z)V

    return-object v1
.end method

.method public d()Lcom/xiaomi/greendao/query/LazyList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/LazyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/greendao/query/LazyList;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->daoAccess:Lcom/xiaomi/greendao/InternalQueryDaoAccess;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lcom/xiaomi/greendao/query/LazyList;-><init>(Lcom/xiaomi/greendao/InternalQueryDaoAccess;Landroid/database/Cursor;Z)V

    return-object v1
.end method

.method public e()Lcom/xiaomi/greendao/query/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/a<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/Query;->d()Lcom/xiaomi/greendao/query/LazyList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/LazyList;->g()Lcom/xiaomi/greendao/query/a;

    move-result-object v0

    return-object v0
.end method

.method public f()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->daoAccess:Lcom/xiaomi/greendao/InternalQueryDaoAccess;

    invoke-virtual {v1, v0}, Lcom/xiaomi/greendao/InternalQueryDaoAccess;->b(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public g()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/Query;->f()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Lcom/xiaomi/greendao/DaoException;

    const-string v1, "No entity found for query"

    invoke-direct {v0, v1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic setLimit(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/d;->setLimit(I)V

    return-void
.end method

.method public bridge synthetic setOffset(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/d;->setOffset(I)V

    return-void
.end method

.method public synthetic setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/b;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/greendao/query/Query;->a(ILjava/lang/Object;)Lcom/xiaomi/greendao/query/Query;

    move-result-object p1

    return-object p1
.end method

.method public synthetic setParameter(ILjava/lang/Boolean;)Lcom/xiaomi/gamecenter/reportsdk/d;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/greendao/query/Query;->a(ILjava/lang/Boolean;)Lcom/xiaomi/greendao/query/Query;

    move-result-object p1

    return-object p1
.end method

.method public synthetic setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/d;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/greendao/query/Query;->a(ILjava/lang/Object;)Lcom/xiaomi/greendao/query/Query;

    move-result-object p1

    return-object p1
.end method

.method public synthetic setParameter(ILjava/util/Date;)Lcom/xiaomi/gamecenter/reportsdk/d;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/greendao/query/Query;->a(ILjava/util/Date;)Lcom/xiaomi/greendao/query/Query;

    move-result-object p1

    return-object p1
.end method
