.class public final Lcom/xiaomi/greendao/query/CursorQuery$b;
.super Lcom/xiaomi/gamecenter/reportsdk/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/greendao/query/CursorQuery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T2:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/xiaomi/gamecenter/reportsdk/c<",
        "TT2;",
        "Lcom/xiaomi/greendao/query/CursorQuery<",
        "TT2;>;>;"
    }
.end annotation


# instance fields
.field public final e:I

.field public final f:I


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/xiaomi/gamecenter/reportsdk/c;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;)V

    iput p4, p0, Lcom/xiaomi/greendao/query/CursorQuery$b;->e:I

    iput p5, p0, Lcom/xiaomi/greendao/query/CursorQuery$b;->f:I

    return-void
.end method


# virtual methods
.method public synthetic a()Lcom/xiaomi/gamecenter/reportsdk/b;
    .locals 1

    invoke-virtual {p0}, Lcom/xiaomi/greendao/query/CursorQuery$b;->d()Lcom/xiaomi/greendao/query/CursorQuery;

    move-result-object v0

    return-object v0
.end method

.method public d()Lcom/xiaomi/greendao/query/CursorQuery;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/xiaomi/greendao/query/CursorQuery<",
            "TT2;>;"
        }
    .end annotation

    new-instance v0, Lcom/xiaomi/greendao/query/CursorQuery;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/c;->b:Lcom/xiaomi/greendao/AbstractDao;

    iget-object v3, p0, Lcom/xiaomi/gamecenter/reportsdk/c;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/c;->c:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, [Ljava/lang/String;

    iget v5, p0, Lcom/xiaomi/greendao/query/CursorQuery$b;->e:I

    iget v6, p0, Lcom/xiaomi/greendao/query/CursorQuery$b;->f:I

    const/4 v7, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/xiaomi/greendao/query/CursorQuery;-><init>(Lcom/xiaomi/greendao/query/CursorQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;IILcom/xiaomi/greendao/query/CursorQuery$a;)V

    return-object v0
.end method
