.class public abstract Lcom/xiaomi/greendao/AbstractDaoMaster;
.super Ljava/lang/Object;


# instance fields
.field public final daoConfigMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "**>;>;",
            "Lcom/xiaomi/greendao/internal/DaoConfig;",
            ">;"
        }
    .end annotation
.end field

.field public final db:Landroid/database/sqlite/SQLiteDatabase;

.field public final schemaVersion:I


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteDatabase;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->db:Landroid/database/sqlite/SQLiteDatabase;

    iput p2, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->schemaVersion:I

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->daoConfigMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->db:Landroid/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method public getSchemaVersion()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->schemaVersion:I

    return v0
.end method

.method public abstract newSession()Lcom/xiaomi/greendao/AbstractDaoSession;
.end method

.method public abstract newSession(Lcom/xiaomi/greendao/identityscope/IdentityScopeType;)Lcom/xiaomi/greendao/AbstractDaoSession;
.end method

.method public registerDaoClass(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "**>;>;)V"
        }
    .end annotation

    new-instance v0, Lcom/xiaomi/greendao/internal/DaoConfig;

    iget-object v1, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {v0, v1, p1}, Lcom/xiaomi/greendao/internal/DaoConfig;-><init>(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->daoConfigMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
