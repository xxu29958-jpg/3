.class public abstract Lcom/xiaomi/greendao/test/AbstractDaoTest;
.super Lcom/xiaomi/greendao/test/DbTest;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Lcom/xiaomi/greendao/AbstractDao<",
        "TT;TK;>;T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/xiaomi/greendao/test/DbTest;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TD;>;"
        }
    .end annotation
.end field

.field public b:Lcom/xiaomi/greendao/AbstractDao;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TD;"
        }
    .end annotation
.end field

.field public c:Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/InternalUnitTestDaoAccess<",
            "TT;TK;>;"
        }
    .end annotation
.end field

.field public d:Lcom/xiaomi/greendao/Property;

.field public e:Lcom/xiaomi/greendao/identityscope/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/identityscope/a<",
            "TK;TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TD;>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/xiaomi/greendao/test/AbstractDaoTest;-><init>(Ljava/lang/Class;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TD;>;Z)V"
        }
    .end annotation

    invoke-direct {p0, p2}, Lcom/xiaomi/greendao/test/DbTest;-><init>(Z)V

    iput-object p1, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->a:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->a:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "createTable"

    const/4 v2, 0x2

    :try_start_1
    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/greendao/test/DbTest;->k:Landroid/database/sqlite/SQLiteDatabase;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v5

    aput-object v3, v2, v6

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    const-string v0, "No createTable method"

    invoke-static {v0}, Lcom/xiaomi/greendao/DaoLog;->c(Ljava/lang/String;)I

    return-void
.end method

.method public a(Lcom/xiaomi/greendao/identityscope/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/identityscope/a<",
            "TK;TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->e:Lcom/xiaomi/greendao/identityscope/a;

    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->e:Lcom/xiaomi/greendao/identityscope/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/xiaomi/greendao/identityscope/a;->a()V

    const-string v0, "Identity scope cleared"

    :goto_0
    invoke-static {v0}, Lcom/xiaomi/greendao/DaoLog;->b(Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "No identity scope to clear"

    goto :goto_0
.end method

.method public c()V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->b:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getTablename()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/greendao/test/DbTest;->a(Ljava/lang/String;)V

    return-void
.end method

.method public setUp()V
    .locals 4

    invoke-super {p0}, Lcom/xiaomi/greendao/test/DbTest;->setUp()V

    :try_start_0
    invoke-virtual {p0}, Lcom/xiaomi/greendao/test/AbstractDaoTest;->a()V

    new-instance v0, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;

    iget-object v1, p0, Lcom/xiaomi/greendao/test/DbTest;->k:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v2, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->a:Ljava/lang/Class;

    iget-object v3, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->e:Lcom/xiaomi/greendao/identityscope/a;

    invoke-direct {v0, v1, v2, v3}, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;-><init>(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;Lcom/xiaomi/greendao/identityscope/a;)V

    iput-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->c:Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/InternalUnitTestDaoAccess;->c()Lcom/xiaomi/greendao/AbstractDao;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoTest;->b:Lcom/xiaomi/greendao/AbstractDao;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Could not prepare DAO Test"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
