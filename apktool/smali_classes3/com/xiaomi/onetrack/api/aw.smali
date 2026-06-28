.class Lcom/xiaomi/onetrack/api/aw;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/xiaomi/onetrack/api/au;


# direct methods
.method constructor <init>(Lcom/xiaomi/onetrack/api/au;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/xiaomi/onetrack/api/aw;->a:Lcom/xiaomi/onetrack/api/au;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 140
    invoke-static {}, Lcom/xiaomi/onetrack/c/j;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/xiaomi/onetrack/api/aw;->a:Lcom/xiaomi/onetrack/api/au;

    invoke-static {v0}, Lcom/xiaomi/onetrack/api/au;->a(Lcom/xiaomi/onetrack/api/au;)V

    return-void
.end method
