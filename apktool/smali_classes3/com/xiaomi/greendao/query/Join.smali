.class public Lcom/xiaomi/greendao/query/Join;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<SRC:",
        "Ljava/lang/Object;",
        "DST:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lcom/xiaomi/greendao/AbstractDao;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TDST;*>;"
        }
    .end annotation
.end field

.field public final c:Lcom/xiaomi/greendao/Property;

.field public final d:Lcom/xiaomi/greendao/Property;

.field public final e:Ljava/lang/String;

.field public final f:Lcom/xiaomi/gamecenter/reportsdk/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/gamecenter/reportsdk/e<",
            "TDST;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/xiaomi/greendao/Property;Lcom/xiaomi/greendao/AbstractDao;Lcom/xiaomi/greendao/Property;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/xiaomi/greendao/Property;",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TDST;*>;",
            "Lcom/xiaomi/greendao/Property;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/Join;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/greendao/query/Join;->c:Lcom/xiaomi/greendao/Property;

    iput-object p3, p0, Lcom/xiaomi/greendao/query/Join;->b:Lcom/xiaomi/greendao/AbstractDao;

    iput-object p4, p0, Lcom/xiaomi/greendao/query/Join;->d:Lcom/xiaomi/greendao/Property;

    iput-object p5, p0, Lcom/xiaomi/greendao/query/Join;->e:Ljava/lang/String;

    new-instance p1, Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-direct {p1, p3, p5}, Lcom/xiaomi/gamecenter/reportsdk/e;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/Join;->f:Lcom/xiaomi/gamecenter/reportsdk/e;

    return-void
.end method


# virtual methods
.method public varargs a(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/Join;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            "[",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            ")",
            "Lcom/xiaomi/greendao/query/Join<",
            "TSRC;TDST;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/Join;->f:Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-virtual {p0, p1, p2, p3}, Lcom/xiaomi/greendao/query/Join;->b(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Lcom/xiaomi/greendao/query/WhereCondition;

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)V

    return-object p0
.end method

.method public varargs a(Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/Join;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            "[",
            "Lcom/xiaomi/greendao/query/WhereCondition;",
            ")",
            "Lcom/xiaomi/greendao/query/Join<",
            "TSRC;TDST;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/query/Join;->f:Lcom/xiaomi/gamecenter/reportsdk/e;

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)V

    return-object p0
.end method

.method public a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/Join;->e:Ljava/lang/String;

    return-object v0
.end method

.method public varargs b(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/greendao/query/Join;->f:Lcom/xiaomi/gamecenter/reportsdk/e;

    const-string v1, " OR "

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Ljava/lang/String;Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/greendao/query/Join;->f:Lcom/xiaomi/gamecenter/reportsdk/e;

    const-string v1, " AND "

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/xiaomi/gamecenter/reportsdk/e;->a(Ljava/lang/String;Lcom/xiaomi/greendao/query/WhereCondition;Lcom/xiaomi/greendao/query/WhereCondition;[Lcom/xiaomi/greendao/query/WhereCondition;)Lcom/xiaomi/greendao/query/WhereCondition;

    move-result-object p1

    return-object p1
.end method
