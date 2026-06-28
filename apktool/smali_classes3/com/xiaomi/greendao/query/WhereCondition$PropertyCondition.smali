.class public Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;
.super Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/greendao/query/WhereCondition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PropertyCondition"
.end annotation


# instance fields
.field public final d:Lcom/xiaomi/greendao/Property;

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->d:Lcom/xiaomi/greendao/Property;

    iput-object p2, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->e:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p1, p3}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->a(Lcom/xiaomi/greendao/Property;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->d:Lcom/xiaomi/greendao/Property;

    iput-object p2, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->e:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/xiaomi/greendao/Property;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    invoke-static {p1, p3}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->a(Lcom/xiaomi/greendao/Property;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->d:Lcom/xiaomi/greendao/Property;

    iput-object p2, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->e:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/xiaomi/greendao/Property;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/xiaomi/greendao/DaoException;

    const-string p1, "Illegal value: found array, but simple object required"

    invoke-direct {p0, p1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/xiaomi/greendao/Property;->b:Ljava/lang/Class;

    const-class v0, Ljava/util/Date;

    if-ne p0, v0, :cond_4

    instance-of p0, p1, Ljava/util/Date;

    if-eqz p0, :cond_2

    check-cast p1, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_2
    instance-of p0, p1, Ljava/lang/Long;

    if-eqz p0, :cond_3

    goto/16 :goto_1

    :cond_3
    new-instance p0, Lcom/xiaomi/greendao/DaoException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal date value: expected java.util.Date or Long for value "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_5

    const-class v0, Ljava/lang/Boolean;

    if-ne p0, v0, :cond_b

    :cond_5
    instance-of p0, p1, Ljava/lang/Boolean;

    if-eqz p0, :cond_6

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_6
    instance-of p0, p1, Ljava/lang/Number;

    const/4 v0, 0x1

    if-eqz p0, :cond_8

    move-object p0, p1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-eqz p0, :cond_b

    if-ne p0, v0, :cond_7

    goto :goto_1

    :cond_7
    new-instance p0, Lcom/xiaomi/greendao/DaoException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal boolean value: numbers must be 0 or 1, but was "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    instance-of p0, p1, Ljava/lang/String;

    if-eqz p0, :cond_b

    move-object p0, p1

    check-cast p0, Ljava/lang/String;

    const-string v1, "TRUE"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_9
    const-string v0, "FALSE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_a
    new-instance p0, Lcom/xiaomi/greendao/DaoException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal boolean value: Strings must be \"TRUE\" or \"FALSE\" (case insensitive), but was "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    :goto_1
    return-object p1
.end method

.method public static a(Lcom/xiaomi/greendao/Property;[Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    aget-object v1, p1, v0

    invoke-static {p0, v1}, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->a(Lcom/xiaomi/greendao/Property;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method


# virtual methods
.method public a(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->d:Lcom/xiaomi/greendao/Property;

    invoke-static {p1, p2, v0}, Lcom/xiaomi/greendao/internal/SqlUtils;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/xiaomi/greendao/Property;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
