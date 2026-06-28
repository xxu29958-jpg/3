.class public Lcom/xiaomi/greendao/Property;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public final c:Ljava/lang/String;

.field public final d:Z

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/xiaomi/greendao/Property;->a:I

    iput-object p2, p0, Lcom/xiaomi/greendao/Property;->b:Ljava/lang/Class;

    iput-object p3, p0, Lcom/xiaomi/greendao/Property;->c:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/xiaomi/greendao/Property;->d:Z

    iput-object p5, p0, Lcom/xiaomi/greendao/Property;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, " IS NULL"

    invoke-direct {v0, p0, v1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;)V

    return-object v0
.end method

.method public a(Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, "=?"

    invoke-direct {v0, p0, v1, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    new-instance p1, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string p2, " BETWEEN ? AND ?"

    invoke-direct {p1, p0, p2, v0}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public a(Ljava/lang/String;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, " LIKE ?"

    invoke-direct {v0, p0, v1, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public a(Ljava/util/Collection;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/xiaomi/greendao/query/WhereCondition;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/greendao/Property;->a([Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    return-object p1
.end method

.method public varargs a([Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " IN ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, p1

    invoke-static {v0, v1}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v1, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v0, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public b()Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, " IS NOT NULL"

    invoke-direct {v0, p0, v1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;)V

    return-object v0
.end method

.method public b(Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, "<>?"

    invoke-direct {v0, p0, v1, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public b(Ljava/util/Collection;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/xiaomi/greendao/query/WhereCondition;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/greendao/Property;->b([Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    return-object p1
.end method

.method public varargs b([Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " NOT IN ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, p1

    invoke-static {v0, v1}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v1, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v0, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public c(Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, ">?"

    invoke-direct {v0, p0, v1, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public d(Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, "<?"

    invoke-direct {v0, p0, v1, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public e(Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, ">=?"

    invoke-direct {v0, p0, v1, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public f(Ljava/lang/Object;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    new-instance v0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;

    const-string v1, "<=?"

    invoke-direct {v0, p0, v1, p1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;-><init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method
