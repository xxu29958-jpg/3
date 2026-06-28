.class public Lcom/xiaomi/greendao/async/AsyncDaoException;
.super Lcom/xiaomi/greendao/DaoException;


# static fields
.field public static final b:J = 0x517e182e78643b2eL


# instance fields
.field public final c:Lcom/xiaomi/greendao/async/AsyncOperation;


# direct methods
.method public constructor <init>(Lcom/xiaomi/greendao/async/AsyncOperation;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/xiaomi/greendao/DaoException;-><init>(Ljava/lang/Throwable;)V

    iput-object p1, p0, Lcom/xiaomi/greendao/async/AsyncDaoException;->c:Lcom/xiaomi/greendao/async/AsyncOperation;

    return-void
.end method


# virtual methods
.method public a()Lcom/xiaomi/greendao/async/AsyncOperation;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/greendao/async/AsyncDaoException;->c:Lcom/xiaomi/greendao/async/AsyncOperation;

    return-object v0
.end method
