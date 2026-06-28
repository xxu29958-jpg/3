.class public Lcom/xinyue/sdk/quick/XinyuePaySQLTools;
.super Landroid/database/sqlite/SQLiteOpenHelper;


# static fields
.field private static final DB_NAME:Ljava/lang/String; = "XinyuePay.db"

.field private static final DB_VERSION:I = 0x1

.field private static final TABLE_NAME:Ljava/lang/String; = "order_list"

.field private static final TAG:Ljava/lang/String; = "[xinyue]"

.field private static mSQLTools:Lcom/xinyue/sdk/quick/XinyuePaySQLTools;


# instance fields
.field private mReadDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mWriteDB:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x1

    const-string v1, "XinyuePay.db"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    iput-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mSQLTools:Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    if-nez v0, :cond_0

    new-instance v0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    invoke-direct {v0, p0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mSQLTools:Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    :cond_0
    sget-object p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mSQLTools:Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    return-object p0
.end method


# virtual methods
.method public closeLink()V
    .locals 2

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    iput-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    :cond_0
    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    iput-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    :cond_1
    return-void
.end method

.method public getReadDBLink()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mSQLTools:Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    :cond_1
    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method public getWriteDBLink()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mSQLTools:Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    :cond_1
    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method public insert(Lcom/xinyue/sdk/quick/XinyuePaySQLParam;)J
    .locals 3

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    iget-object v1, p1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueProductId:Ljava/lang/String;

    const-string v2, "xinyue_product_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    const-string v2, "ext"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->getTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "create_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object p1, p1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueOrderId:Ljava/lang/String;

    const-string v1, "xinyue_order_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mWriteDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "order_list"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    const-string v0, "[xinyue]"

    const-string v1, "onCreate: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "CREATE TABLE IF NOT EXISTS order_list (_id                INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,xinyue_product_id  VARCHAR NOT NULL,ext                VARCHAR NOT NULL,xinyue_order_id    VARCHAR,create_time        INTEGER NOT NULL);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    return-void
.end method

.method public queryParam(Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/xinyue/sdk/quick/XinyuePaySQLParam;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->mReadDB:Landroid/database/sqlite/SQLiteDatabase;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "order_list"

    const/4 v3, 0x0

    const-string v4, "xinyue_order_id=?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    invoke-direct {v1}, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;-><init>()V

    const/4 v2, 0x0

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->_id:I

    const/4 v2, 0x1

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueProductId:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    const/4 v2, 0x3

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueOrderId:Ljava/lang/String;

    const/4 v2, 0x4

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->setTime(J)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method
