.class public final Lcom/xiaomi/greendao/InternalQueryDaoAccess;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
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
            "TT;*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/AbstractDao;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/InternalQueryDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    return-void
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;)Lcom/xiaomi/greendao/internal/TableStatements;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT2;*>;)",
            "Lcom/xiaomi/greendao/internal/TableStatements;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/AbstractDao;->getStatements()Lcom/xiaomi/greendao/internal/TableStatements;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/internal/TableStatements;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalQueryDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getStatements()Lcom/xiaomi/greendao/internal/TableStatements;

    move-result-object v0

    return-object v0
.end method

.method public a(Landroid/database/Cursor;IZ)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "IZ)TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalQueryDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0, p1, p2, p3}, Lcom/xiaomi/greendao/AbstractDao;->loadCurrent(Landroid/database/Cursor;IZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/database/Cursor;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalQueryDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0, p1}, Lcom/xiaomi/greendao/AbstractDao;->loadAllAndCloseCursor(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/database/Cursor;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/InternalQueryDaoAccess;->a:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0, p1}, Lcom/xiaomi/greendao/AbstractDao;->loadUniqueAndCloseCursor(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
