.class public Lcom/xiaomi/greendao/query/LazyList$LazyIterator;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/greendao/query/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/greendao/query/LazyList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LazyIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/xiaomi/greendao/query/a<",
        "TE;>;"
    }
.end annotation


# instance fields
.field public a:I

.field public final b:Z

.field public final synthetic c:Lcom/xiaomi/greendao/query/LazyList;


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/query/LazyList;IZ)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->c:Lcom/xiaomi/greendao/query/LazyList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    iput-boolean p3, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->b:Z

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public close()V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->c:Lcom/xiaomi/greendao/query/LazyList;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/query/LazyList;->close()V

    return-void
.end method

.method public hasNext()Z
    .locals 2

    iget v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    iget-object v1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->c:Lcom/xiaomi/greendao/query/LazyList;

    invoke-static {v1}, Lcom/xiaomi/greendao/query/LazyList;->a(Lcom/xiaomi/greendao/query/LazyList;)I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasPrevious()Z
    .locals 1

    iget v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    iget v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    iget-object v1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->c:Lcom/xiaomi/greendao/query/LazyList;

    invoke-static {v1}, Lcom/xiaomi/greendao/query/LazyList;->a(Lcom/xiaomi/greendao/query/LazyList;)I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->c:Lcom/xiaomi/greendao/query/LazyList;

    iget v1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    invoke-virtual {v0, v1}, Lcom/xiaomi/greendao/query/LazyList;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    iget-object v2, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->c:Lcom/xiaomi/greendao/query/LazyList;

    invoke-static {v2}, Lcom/xiaomi/greendao/query/LazyList;->a(Lcom/xiaomi/greendao/query/LazyList;)I

    move-result v2

    if-ne v1, v2, :cond_0

    iget-boolean v1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->b:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->close()V

    :cond_0
    return-object v0

    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public nextIndex()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    return v0
.end method

.method public previous()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    iget v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    iget-object v1, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->c:Lcom/xiaomi/greendao/query/LazyList;

    invoke-virtual {v1, v0}, Lcom/xiaomi/greendao/query/LazyList;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public previousIndex()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/greendao/query/LazyList$LazyIterator;->a:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public remove()V
    .locals 1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
