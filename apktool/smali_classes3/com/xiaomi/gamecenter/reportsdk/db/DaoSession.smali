.class public Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;
.super Lcom/xiaomi/greendao/AbstractDaoSession;


# instance fields
.field public final reportDataDao:Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

.field public final reportDataDaoConfig:Lcom/xiaomi/greendao/internal/DaoConfig;


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteDatabase;Lcom/xiaomi/greendao/identityscope/IdentityScopeType;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Lcom/xiaomi/greendao/identityscope/IdentityScopeType;",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "**>;>;",
            "Lcom/xiaomi/greendao/internal/DaoConfig;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/xiaomi/greendao/AbstractDaoSession;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    const-class p1, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/greendao/internal/DaoConfig;

    invoke-virtual {p1}, Lcom/xiaomi/greendao/internal/DaoConfig;->a()Lcom/xiaomi/greendao/internal/DaoConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;->reportDataDaoConfig:Lcom/xiaomi/greendao/internal/DaoConfig;

    invoke-virtual {p1, p2}, Lcom/xiaomi/greendao/internal/DaoConfig;->a(Lcom/xiaomi/greendao/identityscope/IdentityScopeType;)V

    new-instance p2, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    invoke-direct {p2, p1, p0}, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;-><init>(Lcom/xiaomi/greendao/internal/DaoConfig;Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;)V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;->reportDataDao:Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    const-class p1, Lcom/xiaomi/gamecenter/reportsdk/db/ReportData;

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/greendao/AbstractDaoSession;->registerDao(Ljava/lang/Class;Lcom/xiaomi/greendao/AbstractDao;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;->reportDataDaoConfig:Lcom/xiaomi/greendao/internal/DaoConfig;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/internal/DaoConfig;->b()Lcom/xiaomi/greendao/identityscope/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/greendao/identityscope/a;->a()V

    return-void
.end method

.method public getReportDataDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;->reportDataDao:Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    return-object v0
.end method
