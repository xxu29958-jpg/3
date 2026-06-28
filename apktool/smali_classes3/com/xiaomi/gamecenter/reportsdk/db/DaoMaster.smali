.class public Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;
.super Lcom/xiaomi/greendao/AbstractDaoMaster;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$DevOpenHelper;,
        Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$OpenHelper;
    }
.end annotation


# static fields
.field public static final SCHEMA_VERSION:I = 0x1


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/xiaomi/greendao/AbstractDaoMaster;-><init>(Landroid/database/sqlite/SQLiteDatabase;I)V

    const-class p1, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    invoke-virtual {p0, p1}, Lcom/xiaomi/greendao/AbstractDaoMaster;->registerDaoClass(Ljava/lang/Class;)V

    return-void
.end method

.method public static createAllTables(Landroid/database/sqlite/SQLiteDatabase;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;->createTable(Landroid/database/sqlite/SQLiteDatabase;Z)V

    return-void
.end method

.method public static dropAllTables(Landroid/database/sqlite/SQLiteDatabase;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;->dropTable(Landroid/database/sqlite/SQLiteDatabase;Z)V

    return-void
.end method


# virtual methods
.method public newSession()Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;
    .locals 4

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    iget-object v1, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->db:Landroid/database/sqlite/SQLiteDatabase;

    sget-object v2, Lcom/xiaomi/greendao/identityscope/IdentityScopeType;->Session:Lcom/xiaomi/greendao/identityscope/IdentityScopeType;

    iget-object v3, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->daoConfigMap:Ljava/util/Map;

    invoke-direct {v0, v1, v2, v3}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;-><init>(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/greendao/identityscope/IdentityScopeType;Ljava/util/Map;)V

    return-object v0
.end method

.method public newSession(Lcom/xiaomi/greendao/identityscope/IdentityScopeType;)Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;
    .locals 3

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    iget-object v1, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->db:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v2, p0, Lcom/xiaomi/greendao/AbstractDaoMaster;->daoConfigMap:Ljava/util/Map;

    invoke-direct {v0, v1, p1, v2}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;-><init>(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/greendao/identityscope/IdentityScopeType;Ljava/util/Map;)V

    return-object v0
.end method

.method public bridge synthetic newSession()Lcom/xiaomi/greendao/AbstractDaoSession;
    .locals 1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;->newSession()Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic newSession(Lcom/xiaomi/greendao/identityscope/IdentityScopeType;)Lcom/xiaomi/greendao/AbstractDaoSession;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;->newSession(Lcom/xiaomi/greendao/identityscope/IdentityScopeType;)Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    move-result-object p1

    return-object p1
.end method
