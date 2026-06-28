.class public Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Lcom/xiaomi/greendao/AbstractDao;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;TK;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;Lcom/xiaomi/greendao/identityscope/a;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/Class<",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;TK;>;>;",
            "Lcom/xiaomi/greendao/identityscope/a<",
            "**>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/xiaomi/greendao/internal/DaoConfig;

    invoke-direct {v0, p1, p2}, Lcom/xiaomi/greendao/internal/DaoConfig;-><init>(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)V

    invoke-virtual {v0, p3}, Lcom/xiaomi/greendao/internal/DaoConfig;->a(Lcom/xiaomi/greendao/identityscope/a;)V

    const/4 p1, 0x1

    new-array p3, p1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/greendao/internal/DaoConfig;

    const/4 v2, 0x0

    aput-object v1, p3, v2

    invoke-virtual {p2, p3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    new-array p1, p1, [Ljava/lang/Object;

    aput-object v0, p1, v2

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/greendao/AbstractDao;

    iput-object p1, p0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    return-void
.end method


# virtual methods
.method public a(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "I)TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/greendao/AbstractDao;->readEntity(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TK;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0, p1}, Lcom/xiaomi/greendao/AbstractDao;->getKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a()[Lcom/xiaomi/greendao/Property;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getProperties()[Lcom/xiaomi/greendao/Property;

    move-result-object v0

    return-object v0
.end method

.method public b(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "I)TK;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/greendao/AbstractDao;->readKey(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public b()Z
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->isEntityUpdateable()Z

    move-result v0

    return v0
.end method

.method public c()Lcom/xiaomi/greendao/AbstractDao;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;TK;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    return-object v0
.end method
