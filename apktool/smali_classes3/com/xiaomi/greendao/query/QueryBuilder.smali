.class public Lcom/xiaomi/greendao/query/QueryBuilder;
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


# static fields
.field public static a:Z

.field public static b:Z


# instance fields
.field public final c:Lcom/xiaomi/gamecenter/reportsdk/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/gamecenter/reportsdk/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field public d:Ljava/lang/StringBuilder;

.field public final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xiaomi/greendao/query/Join<",
            "TT;*>;>;"
        }
    .end annotation
.end field

.field public final g:Lcom/xiaomi/greendao/AbstractDao;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;"
        }
    .end annotation
.end field

.field public final h:Ljava/lang/String;

.field public i:Ljava/lang/Integer;

.field public j:Ljava/lang/Integer;

.field public k:Z


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/AbstractDao;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;)V"
        }
    .end annotation

    const-string v0, "T"

    invoke-direct {p0, p1, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    iput-object p2, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->f:Ljava/util/List;

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-direct {v0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/e;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    return-void
.end method

.method private a(Ljava/lang/StringBuilder;)I
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->i:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    const-string v0, " LIMIT ?"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->i:Ljava/lang/Integer;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private a(Ljava/lang/String;Lcom/xiaomi/greendao/Property;Lcom/xiaomi/greendao/AbstractDao;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lcom/xiaomi/greendao/Property;",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TJ;*>;",
            "Lcom/xiaomi/greendao/Property;",
            ")",
            "Lcom/xiaomi/greendao/query/Join<",
            "TT;TJ;>;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "J"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->f:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v2, Lcom/xiaomi/greendao/query/Join;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/xiaomi/greendao/query/Join;-><init>(Ljava/lang/String;Lcom/xiaomi/greendao/Property;Lcom/xiaomi/greendao/AbstractDao;Lcom/xiaomi/greendao/Property;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->f:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT2;*>;)",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT2;>;"
        }
    .end annotation

    new-instance v0, Lcom/xiaomi/greendao/query/QueryBuilder;

    invoke-direct {v0, p0}, Lcom/xiaomi/greendao/query/QueryBuilder;-><init>(Lcom/xiaomi/greendao/AbstractDao;)V

    return-object v0
.end method

.method private varargs a(Ljava/lang/String;[Lcom/xiaomi/greendao/Property;)V
    .locals 4

    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    invoke-direct {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->m()V

    iget-object v3, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3, v2}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/StringBuilder;Lcom/xiaomi/greendao/Property;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lcom/xiaomi/greendao/Property;->b:Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    const-string v3, " COLLATE LOCALIZED"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v2, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/greendao/query/Join;

    const-string v2, " JOIN "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/xiaomi/greendao/query/Join;->b:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v2}, Lcom/xiaomi/greendao/AbstractDao;->getTablename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/xiaomi/greendao/query/Join;->e:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ON "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/xiaomi/greendao/query/Join;->a:Ljava/lang/String;

    iget-object v3, v1, Lcom/xiaomi/greendao/query/Join;->c:Lcom/xiaomi/greendao/Property;

    invoke-static {p1, v2, v3}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/xiaomi/greendao/Property;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/xiaomi/greendao/query/Join;->e:Ljava/lang/String;

    iget-object v1, v1, Lcom/xiaomi/greendao/query/Join;->d:Lcom/xiaomi/greendao/Property;

    invoke-static {p1, v2, v1}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/xiaomi/greendao/Property;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/e;->a()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    const-string v2, " WHERE "

    if-nez v0, :cond_1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    iget-object v3, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-virtual {v0, p1, p2, v3}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    iget-object p2, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->f:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/greendao/query/Join;

    iget-object v3, v0, Lcom/xiaomi/greendao/query/Join;->f:Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/reportsdk/e;->a()Z

    move-result v3

    if-nez v3, :cond_2

    if-nez v1, :cond_3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    const-string v3, " AND "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    iget-object v3, v0, Lcom/xiaomi/greendao/query/Join;->f:Lcom/xiaomi/gamecenter/reportsdk/e;

    iget-object v0, v0, Lcom/xiaomi/greendao/query/Join;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-virtual {v3, p1, v0, v4}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method private b(Ljava/lang/StringBuilder;)I
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->j:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->i:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    const-string v0, " OFFSET ?"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->j:Ljava/lang/Integer;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Offset cannot be set without limit"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private b(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/xiaomi/greendao/query/QueryBuilder;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Built SQL for query: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/greendao/DaoLog;->b(Ljava/lang/String;)I

    :cond_0
    sget-boolean p1, Lcom/xiaomi/greendao/query/QueryBuilder;->b:Z

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Values for query: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/greendao/DaoLog;->b(Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method private m()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    return-void
.end method

.method private n()Ljava/lang/StringBuilder;
    .locals 4

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getTablename()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v2}, Lcom/xiaomi/greendao/AbstractDao;->getAllColumns()[Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->k:Z

    invoke-static {v0, v1, v2, v3}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, " ORDER BY "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_0
    return-object v1
.end method


# virtual methods
.method public a(Lcom/xiaomi/greendao/Property;Ljava/lang/Class;)Lcom/xiaomi/greendao/query/Join;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/Property;",
            "Ljava/lang/Class<",
            "TJ;>;)",
            "Lcom/xiaomi/greendao/query/Join<",
            "TT;TJ;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getSession()Lcom/xiaomi/greendao/AbstractDaoSession;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/xiaomi/greendao/AbstractDaoSession;->getDao(Ljava/lang/Class;)Lcom/xiaomi/greendao/AbstractDao;

    move-result-object p2

    invoke-virtual {p2}, Lcom/xiaomi/greendao/AbstractDao;->getPkProperty()Lcom/xiaomi/greendao/Property;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-direct {p0, v1, p1, p2, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/String;Lcom/xiaomi/greendao/Property;Lcom/xiaomi/greendao/AbstractDao;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/xiaomi/greendao/Property;Ljava/lang/Class;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/Property;",
            "Ljava/lang/Class<",
            "TJ;>;",
            "Lcom/xiaomi/greendao/Property;",
            ")",
            "Lcom/xiaomi/greendao/query/Join<",
            "TT;TJ;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getSession()Lcom/xiaomi/greendao/AbstractDaoSession;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/xiaomi/greendao/AbstractDaoSession;->getDao(Ljava/lang/Class;)Lcom/xiaomi/greendao/AbstractDao;

    move-result-object p2

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/String;Lcom/xiaomi/greendao/Property;Lcom/xiaomi/greendao/AbstractDao;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/xiaomi/greendao/query/Join;Lcom/xiaomi/greendao/Property;Ljava/lang/Class;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/query/Join<",
            "*TT;>;",
            "Lcom/xiaomi/greendao/Property;",
            "Ljava/lang/Class<",
            "TJ;>;",
            "Lcom/xiaomi/greendao/Property;",
            ")",
            "Lcom/xiaomi/greendao/query/Join<",
            "TT;TJ;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getSession()Lcom/xiaomi/greendao/AbstractDaoSession;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/xiaomi/greendao/AbstractDaoSession;->getDao(Ljava/lang/Class;)Lcom/xiaomi/greendao/AbstractDao;

    move-result-object p3

    iget-object p1, p1, Lcom/xiaomi/greendao/query/Join;->e:Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/String;Lcom/xiaomi/greendao/Property;Lcom/xiaomi/greendao/AbstractDao;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TJ;>;",
            "Lcom/xiaomi/greendao/Property;",
            ")",
            "Lcom/xiaomi/greendao/query/Join<",
            "TT;TJ;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getPkProperty()Lcom/xiaomi/greendao/Property;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Lcom/xiaomi/greendao/Property;Ljava/lang/Class;Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/Join;

    move-result-object p1

    return-object p1
.end method

.method public a()Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->k:Z

    return-object p0
.end method

.method public a(I)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->i:Ljava/lang/Integer;

    return-object p0
.end method

.method public a(Lcom/xiaomi/greendao/Property;Ljava/lang/String;)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/Property;",
            "Ljava/lang/String;",
            ")",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->m()V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, p1}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/StringBuilder;Lcom/xiaomi/greendao/Property;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public varargs a(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            "[",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            ")",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-virtual {p0, p1, p2, p3}, Lcom/xiaomi/greendao/query/QueryBuilder;->b(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Lcom/xiaomi/greendao/query/WhereCondition;

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)V

    return-object p0
.end method

.method public varargs a(Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            "[",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            ")",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->m()V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->d:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public varargs a([Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/xiaomi/greendao/Property;",
            ")",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    const-string v0, " ASC"

    invoke-direct {p0, v0, p1}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/String;[Lcom/xiaomi/greendao/Property;)V

    return-object p0
.end method

.method public a(Ljava/lang/StringBuilder;Lcom/xiaomi/greendao/Property;)Ljava/lang/StringBuilder;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-virtual {v0, p2}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Lcom/xiaomi/greendao/Property;)V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/xiaomi/greendao/Property;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-object p1
.end method

.method public b()Lcom/xiaomi/greendao/query/Query;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/Query<",
            "TT;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->n()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/StringBuilder;)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b(Ljava/lang/StringBuilder;)I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    iget-object v4, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v0, v4, v1, v2}, Lcom/xiaomi/greendao/query/Query;->a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;II)Lcom/xiaomi/greendao/query/Query;

    move-result-object v0

    return-object v0
.end method

.method public b(I)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->j:Ljava/lang/Integer;

    return-object p0
.end method

.method public varargs b([Lcom/xiaomi/greendao/Property;)Lcom/xiaomi/greendao/query/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/xiaomi/greendao/Property;",
            ")",
            "Lcom/xiaomi/greendao/query/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    const-string v0, " DESC"

    invoke-direct {p0, v0, p1}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/String;[Lcom/xiaomi/greendao/Property;)V

    return-object p0
.end method

.method public varargs b(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    const-string v1, " OR "

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Ljava/lang/String;Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    return-object p1
.end method

.method public c()Lcom/xiaomi/greendao/query/CursorQuery;
    .locals 5

    invoke-direct {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->n()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/StringBuilder;)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b(Ljava/lang/StringBuilder;)I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    iget-object v4, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v0, v4, v1, v2}, Lcom/xiaomi/greendao/query/CursorQuery;->a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;II)Lcom/xiaomi/greendao/query/CursorQuery;

    move-result-object v0

    return-object v0
.end method

.method public varargs c(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->c:Lcom/xiaomi/gamecenter/reportsdk/e;

    const-string v1, " AND "

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Ljava/lang/String;Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    return-object p1
.end method

.method public d()Lcom/xiaomi/greendao/query/DeleteQuery;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/DeleteQuery<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getTablename()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-direct {p0, v2, v1}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\".\""

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    iget-object v2, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/xiaomi/greendao/query/DeleteQuery;->a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;)Lcom/xiaomi/greendao/query/DeleteQuery;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v0, Lcom/xiaomi/greendao/DaoException;

    const-string v1, "JOINs are not supported for DELETE queries"

    invoke-direct {v0, v1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public e()Lcom/xiaomi/greendao/query/CountQuery;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/CountQuery<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getTablename()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->h:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->a(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->g:Lcom/xiaomi/greendao/AbstractDao;

    iget-object v2, p0, Lcom/xiaomi/greendao/query/QueryBuilder;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/xiaomi/greendao/query/CountQuery;->a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;)Lcom/xiaomi/greendao/query/CountQuery;

    move-result-object v0

    return-object v0
.end method

.method public f()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b()Lcom/xiaomi/greendao/query/Query;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/Query;->b()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public g()Lcom/xiaomi/greendao/query/LazyList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/LazyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b()Lcom/xiaomi/greendao/query/Query;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/Query;->c()Lcom/xiaomi/greendao/query/LazyList;

    move-result-object v0

    return-object v0
.end method

.method public h()Lcom/xiaomi/greendao/query/LazyList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/LazyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b()Lcom/xiaomi/greendao/query/Query;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/Query;->d()Lcom/xiaomi/greendao/query/LazyList;

    move-result-object v0

    return-object v0
.end method

.method public i()Lcom/xiaomi/greendao/query/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/a<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b()Lcom/xiaomi/greendao/query/Query;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/Query;->e()Lcom/xiaomi/greendao/query/a;

    move-result-object v0

    return-object v0
.end method

.method public j()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b()Lcom/xiaomi/greendao/query/Query;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/Query;->f()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public k()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->b()Lcom/xiaomi/greendao/query/Query;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/Query;->g()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public l()J
    .locals 2

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/QueryBuilder;->e()Lcom/xiaomi/greendao/query/CountQuery;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/CountQuery;->b()J

    move-result-wide v0

    return-wide v0
.end method
