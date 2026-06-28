.class final Lcom/xiaomi/onetrack/c/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/xiaomi/onetrack/c/k;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/onetrack/c/k;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 93
    invoke-static {}, Lcom/xiaomi/onetrack/api/ah;->a()Lcom/xiaomi/onetrack/api/ah;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/onetrack/api/ah;->e()V

    .line 94
    iget-object v0, p0, Lcom/xiaomi/onetrack/c/k;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/xiaomi/onetrack/c/k;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/xiaomi/onetrack/c/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
