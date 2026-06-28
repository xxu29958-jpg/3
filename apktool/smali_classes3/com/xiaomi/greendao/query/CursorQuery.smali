.class public Lcom/xiaomi/greendao/query/CursorQuery;
.super Lcom/xiaomi/gamecenter/reportsdk/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/greendao/query/CursorQuery$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/xiaomi/gamecenter/reportsdk/d<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Lcom/xiaomi/greendao/query/CursorQuery$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/query/CursorQuery$b<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/query/CursorQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/greendao/query/CursorQuery$b<",
            "TT;>;",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/gamecenter/reportsdk/d;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V

    iput-object p1, v0, Lcom/xiaomi/greendao/query/CursorQuery;->a:Lcom/xiaomi/greendao/query/CursorQuery$b;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/xiaomi/greendao/query/CursorQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;IILcom/xiaomi/greendao/query/CursorQuery$a;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/xiaomi/greendao/query/CursorQuery;-><init>(Lcom/xiaomi/greendao/query/CursorQuery$b;Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V

    return-void
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;)Lcom/xiaomi/greendao/query/CursorQuery;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lcom/xiaomi/greendao/query/CursorQuery<",
            "TT2;>;"
        }
    .end annotation

    const/4 v0, -0x1

    invoke-static {p0, p1, p2, v0, v0}, Lcom/xiaomi/greendao/query/CursorQuery;->a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;II)Lcom/xiaomi/greendao/query/CursorQuery;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/Object;II)Lcom/xiaomi/greendao/query/CursorQuery;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/xiaomi/greendao/AbstractDao<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            "II)",
            "Lcom/xiaomi/greendao/query/CursorQuery<",
            "TT2;>;"
        }
    .end annotation

    new-instance v0, Lcom/xiaomi/greendao/query/CursorQuery$b;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/reportsdk/b;->toStringArray([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/greendao/query/CursorQuery$b;-><init>(Lcom/xiaomi/greendao/AbstractDao;Ljava/lang/String;[Ljava/lang/String;II)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/reportsdk/c;->b()Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/greendao/query/CursorQuery;

    return-object p0
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/query/CursorQuery;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/query/CursorQuery;->a:Lcom/xiaomi/greendao/query/CursorQuery$b;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/c;->a(Lcom/xiaomi/gamecenter/reportsdk/b;)Lcom/xiaomi/gamecenter/reportsdk/b;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/greendao/query/CursorQuery;

    return-object v0
.end method

.method public b()Landroid/database/Cursor;
    .locals 3

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/reportsdk/b;->checkThread()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->dao:Lcom/xiaomi/greendao/AbstractDao;

    invoke-virtual {v0}, Lcom/xiaomi/greendao/AbstractDao;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->sql:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/b;->parameters:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic setLimit(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/d;->setLimit(I)V

    return-void
.end method

.method public bridge synthetic setOffset(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/xiaomi/gamecenter/reportsdk/d;->setOffset(I)V

    return-void
.end method

.method public bridge synthetic setParameter(ILjava/lang/Boolean;)Lcom/xiaomi/gamecenter/reportsdk/d;
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/d;->setParameter(ILjava/lang/Boolean;)Lcom/xiaomi/gamecenter/reportsdk/d;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/d;
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/d;->setParameter(ILjava/lang/Object;)Lcom/xiaomi/gamecenter/reportsdk/d;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setParameter(ILjava/util/Date;)Lcom/xiaomi/gamecenter/reportsdk/d;
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/xiaomi/gamecenter/reportsdk/d;->setParameter(ILjava/util/Date;)Lcom/xiaomi/gamecenter/reportsdk/d;

    move-result-object p1

    return-object p1
.end method
