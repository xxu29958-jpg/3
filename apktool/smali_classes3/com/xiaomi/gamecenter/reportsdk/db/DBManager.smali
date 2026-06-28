.class public Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;
.super Ljava/lang/Object;


# static fields
.field public static final DB_NAME:Ljava/lang/String; = "report2.db"

.field public static sDB:Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$DevOpenHelper;

.field public static sDaoMaster:Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;

.field public static sDaoSession:Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDaoSession()Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->sDaoSession:Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    return-object v0
.end method

.method public static getReadableDB()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->sDB:Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$DevOpenHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getReportDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;
    .locals 1

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getDaoSession()Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getDaoSession()Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;->getReportDataDao()Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getWritableDB()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->sDB:Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$DevOpenHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$DevOpenHelper;

    const-string v1, "report2.db"

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$DevOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->sDB:Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster$DevOpenHelper;

    :try_start_0
    new-instance p0, Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->getWritableDB()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    sput-object p0, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->sDaoMaster:Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    sget-object p0, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->sDaoMaster:Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/db/DaoMaster;->newSession()Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    move-result-object p0

    sput-object p0, Lcom/xiaomi/gamecenter/reportsdk/db/DBManager;->sDaoSession:Lcom/xiaomi/gamecenter/reportsdk/db/DaoSession;

    :cond_0
    return-void
.end method
