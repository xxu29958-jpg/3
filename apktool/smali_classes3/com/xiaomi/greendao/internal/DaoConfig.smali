.class public final Lcom/xiaomi/greendao/internal/DaoConfig;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public final a:Landroid/database/sqlite/SQLiteDatabase;

.field public final b:Ljava/lang/String;

.field public final c:[Lcom/xiaomi/greendao/Property;

.field public final d:[Ljava/lang/String;

.field public final e:[Ljava/lang/String;

.field public final f:[Ljava/lang/String;

.field public final g:Lcom/xiaomi/greendao/Property;

.field public final h:Z

.field public final i:Lcom/xiaomi/greendao/internal/TableStatements;

.field public j:Lcom/xiaomi/greendao/identityscope/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/identityscope/a<",
            "**>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "**>;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->a:Landroid/database/sqlite/SQLiteDatabase;

    :try_start_0
    const-string v0, "TABLENAME"

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->b:Ljava/lang/String;

    invoke-static {p2}, Lcom/xiaomi/greendao/internal/DaoConfig;->a(Ljava/lang/Class;)[Lcom/xiaomi/greendao/Property;

    move-result-object p2

    iput-object p2, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->c:[Lcom/xiaomi/greendao/Property;

    array-length v0, p2

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->d:[Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move-object v5, v1

    move v4, v3

    :goto_0
    array-length v6, p2

    if-ge v4, v6, :cond_1

    aget-object v6, p2, v4

    iget-object v7, v6, Lcom/xiaomi/greendao/Property;->e:Ljava/lang/String;

    iget-object v8, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->d:[Ljava/lang/String;

    aput-object v7, v8, v4

    iget-boolean v8, v6, Lcom/xiaomi/greendao/Property;->d:Z

    if-eqz v8, :cond_0

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v5, v6

    goto :goto_1

    :cond_0
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [Ljava/lang/String;

    invoke-interface {v2, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->f:[Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->e:[Ljava/lang/String;

    array-length v0, p2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    move-object v1, v5

    :cond_2
    iput-object v1, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->g:Lcom/xiaomi/greendao/Property;

    new-instance v0, Lcom/xiaomi/greendao/internal/TableStatements;

    iget-object v4, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->b:Ljava/lang/String;

    iget-object v5, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->d:[Ljava/lang/String;

    invoke-direct {v0, p1, v4, v5, p2}, Lcom/xiaomi/greendao/internal/TableStatements;-><init>(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->i:Lcom/xiaomi/greendao/internal/TableStatements;

    if-eqz v1, :cond_4

    iget-object p1, v1, Lcom/xiaomi/greendao/Property;->b:Ljava/lang/Class;

    sget-object p2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    const-class p2, Ljava/lang/Long;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    const-class p2, Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    sget-object p2, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    const-class p2, Ljava/lang/Short;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    sget-object p2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    const-class p2, Ljava/lang/Byte;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    move v3, v2

    :cond_4
    iput-boolean v3, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->h:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    new-instance p2, Lcom/xiaomi/greendao/DaoException;

    const-string v0, "Could not init DAOConfig"

    invoke-direct {p2, v0, p1}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public constructor <init>(Lcom/xiaomi/greendao/internal/DaoConfig;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->a:Landroid/database/sqlite/SQLiteDatabase;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->a:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->b:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->c:[Lcom/xiaomi/greendao/Property;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->c:[Lcom/xiaomi/greendao/Property;

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->d:[Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->d:[Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->e:[Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->e:[Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->f:[Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->f:[Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->g:Lcom/xiaomi/greendao/Property;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->g:Lcom/xiaomi/greendao/Property;

    iget-object v0, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->i:Lcom/xiaomi/greendao/internal/TableStatements;

    iput-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->i:Lcom/xiaomi/greendao/internal/TableStatements;

    iget-boolean p1, p1, Lcom/xiaomi/greendao/internal/DaoConfig;->h:Z

    iput-boolean p1, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->h:Z

    return-void
.end method

.method public static a(Ljava/lang/Class;)[Lcom/xiaomi/greendao/Property;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "**>;>;)[",
            "Lcom/xiaomi/greendao/Property;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "$Properties"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v4

    const/16 v5, 0x9

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/xiaomi/greendao/Property;

    if-eqz v4, :cond_0

    check-cast v3, Lcom/xiaomi/greendao/Property;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Lcom/xiaomi/greendao/Property;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/greendao/Property;

    iget v2, v1, Lcom/xiaomi/greendao/Property;->a:I

    aget-object v3, p0, v2

    if-nez v3, :cond_2

    aput-object v1, p0, v2

    goto :goto_1

    :cond_2
    new-instance p0, Lcom/xiaomi/greendao/DaoException;

    const-string v0, "Duplicate property ordinals"

    invoke-direct {p0, v0}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    return-object p0
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/internal/DaoConfig;
    .locals 1

    new-instance v0, Lcom/xiaomi/greendao/internal/DaoConfig;

    invoke-direct {v0, p0}, Lcom/xiaomi/greendao/internal/DaoConfig;-><init>(Lcom/xiaomi/greendao/internal/DaoConfig;)V

    return-object v0
.end method

.method public a(Lcom/xiaomi/greendao/identityscope/IdentityScopeType;)V
    .locals 3

    sget-object v0, Lcom/xiaomi/greendao/identityscope/IdentityScopeType;->None:Lcom/xiaomi/greendao/identityscope/IdentityScopeType;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->j:Lcom/xiaomi/greendao/identityscope/a;

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/greendao/identityscope/IdentityScopeType;->Session:Lcom/xiaomi/greendao/identityscope/IdentityScopeType;

    if-ne p1, v0, :cond_2

    iget-boolean p1, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->h:Z

    if-eqz p1, :cond_1

    new-instance p1, Lcom/xiaomi/greendao/identityscope/IdentityScopeLong;

    invoke-direct {p1}, Lcom/xiaomi/greendao/identityscope/IdentityScopeLong;-><init>()V

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/xiaomi/greendao/identityscope/IdentityScopeObject;

    invoke-direct {p1}, Lcom/xiaomi/greendao/identityscope/IdentityScopeObject;-><init>()V

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(Lcom/xiaomi/greendao/identityscope/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/identityscope/a<",
            "**>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->j:Lcom/xiaomi/greendao/identityscope/a;

    return-void
.end method

.method public b()Lcom/xiaomi/greendao/identityscope/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/identityscope/a<",
            "**>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/greendao/internal/DaoConfig;->j:Lcom/xiaomi/greendao/identityscope/a;

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/xiaomi/greendao/internal/DaoConfig;->a()Lcom/xiaomi/greendao/internal/DaoConfig;

    move-result-object v0

    return-object v0
.end method
