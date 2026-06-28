.class public abstract Lcom/xiaomi/gamecenter/reportsdk/b;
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
.field public final dao:Lcom/xiaomi/greendao/AbstractDao;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;"
        }
    .end annotation
.end field

.field public final daoAccess:Lcom/xiaomi/greendao/InternalQueryDaoAccess;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/InternalQueryDaoAccess<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final ownerThread:Ljava/lang/Thread;

.field public final parameters:[Ljava/lang/String;

.field public final sql:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    new-instance v0, Lcom/xiaomi/greendao/InternalQueryDaoAccess;

    invoke-direct {v0, p1}, Lcom/xiaomi/greendao/InternalQueryDaoAccess;-><init>(Lcom/xiaomi/greendao/AbstractDao;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->daoAccess:Lcom/xiaomi/greendao/InternalQueryDaoAccess;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->ownerThread:Ljava/lang/Thread;

    return-void
.end method

.method public static toStringArray([Ljava/lang/Object;)[Ljava/lang/String;
    .locals 4

    array-length v0, p0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    aput-object v3, v1, v2

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method


# virtual methods
.method public checkThread()V
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->ownerThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/greendao/DaoException;

    const-string v1, "Method may be called only in owner thread, use forCurrentThread to get an instance for this thread"

    invoke-direct {v0, v1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/b;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Lcom/xiaomi/gamecenter/reportsdk/b<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v0, p1

    return-object p0

    :cond_0
    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    const/4 v0, 0x0

    aput-object v0, p2, p1

    return-object p0
.end method
