.class final Lcom/xiaomi/onetrack/util/t;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/onetrack/util/s$a;


# instance fields
.field final synthetic a:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/xiaomi/onetrack/util/t;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Z
    .locals 1

    .line 30
    iget-boolean v0, p0, Lcom/xiaomi/onetrack/util/t;->a:Z

    if-eqz v0, :cond_0

    .line 31
    invoke-static {p1}, Lcom/xiaomi/onetrack/util/s;->a(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 33
    :cond_0
    invoke-static {p1}, Lcom/xiaomi/onetrack/util/s;->b(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
