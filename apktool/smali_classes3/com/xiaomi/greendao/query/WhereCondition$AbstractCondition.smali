.class public abstract Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/greendao/query/WhereCondition;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/greendao/query/WhereCondition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "AbstractCondition"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/Object;

.field public final c:[Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->a:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->b:Ljava/lang/Object;

    iput-object v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->c:[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->b:Ljava/lang/Object;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->a:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->c:[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->b:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->a:Z

    iput-object p1, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->c:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->a:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->b:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;->c:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
