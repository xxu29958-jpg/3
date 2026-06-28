.class public abstract Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;
.super Lcom/xiaomi/greendao/test/DbTest;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/xiaomi/greendao/AbstractDaoMaster;",
        "S:",
        "Lcom/xiaomi/greendao/AbstractDaoSession;",
        ">",
        "Lcom/xiaomi/greendao/test/DbTest;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field public b:Lcom/xiaomi/greendao/AbstractDaoMaster;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public c:Lcom/xiaomi/greendao/AbstractDaoSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TS;"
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
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;-><init>(Ljava/lang/Class;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;Z)V"
        }
    .end annotation

    invoke-direct {p0, p2}, Lcom/xiaomi/greendao/test/DbTest;-><init>(Z)V

    iput-object p1, p0, Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;->a:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public setUp()V
    .locals 7

    invoke-super {p0}, Lcom/xiaomi/greendao/test/DbTest;->setUp()V

    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;->a:Ljava/lang/Class;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/database/sqlite/SQLiteDatabase;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iget-object v2, p0, Lcom/xiaomi/greendao/test/DbTest;->k:Landroid/database/sqlite/SQLiteDatabase;

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v2, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/greendao/AbstractDaoMaster;

    iput-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;->b:Lcom/xiaomi/greendao/AbstractDaoMaster;

    iget-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;->a:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "createAllTables"

    const/4 v3, 0x2

    :try_start_1
    new-array v5, v3, [Ljava/lang/Class;

    const-class v6, Landroid/database/sqlite/SQLiteDatabase;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v0, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/xiaomi/greendao/test/DbTest;->k:Landroid/database/sqlite/SQLiteDatabase;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v4

    aput-object v5, v3, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    iget-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;->b:Lcom/xiaomi/greendao/AbstractDaoMaster;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDaoMaster;->newSession()Lcom/xiaomi/greendao/AbstractDaoSession;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/greendao/test/AbstractDaoSessionTest;->c:Lcom/xiaomi/greendao/AbstractDaoSession;

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Could not prepare DAO session test"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
