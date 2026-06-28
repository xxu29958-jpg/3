.class Lcom/xiaomi/onetrack/api/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/xiaomi/onetrack/api/c;


# direct methods
.method constructor <init>(Lcom/xiaomi/onetrack/api/c;Landroid/content/Context;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/xiaomi/onetrack/api/d;->b:Lcom/xiaomi/onetrack/api/c;

    iput-object p2, p0, Lcom/xiaomi/onetrack/api/d;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 112
    iget-object v0, p0, Lcom/xiaomi/onetrack/api/d;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/xiaomi/onetrack/api/d;->b:Lcom/xiaomi/onetrack/api/c;

    invoke-static {v0, v1}, Lcom/xiaomi/onetrack/CrashAnalysis;->getInstance(Landroid/content/Context;Lcom/xiaomi/onetrack/api/c;)Lcom/xiaomi/onetrack/CrashAnalysis;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/onetrack/CrashAnalysis;->isSupport()Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/xiaomi/onetrack/api/d;->b:Lcom/xiaomi/onetrack/api/c;

    new-instance v1, Lcom/xiaomi/onetrack/api/ap;

    iget-object v2, p0, Lcom/xiaomi/onetrack/api/d;->b:Lcom/xiaomi/onetrack/api/c;

    invoke-direct {v1, v2}, Lcom/xiaomi/onetrack/api/ap;-><init>(Lcom/xiaomi/onetrack/api/c;)V

    iput-object v1, v0, Lcom/xiaomi/onetrack/api/c;->d:Lcom/xiaomi/onetrack/api/ap;

    .line 114
    iget-object v0, p0, Lcom/xiaomi/onetrack/api/d;->b:Lcom/xiaomi/onetrack/api/c;

    iget-object v0, v0, Lcom/xiaomi/onetrack/api/c;->d:Lcom/xiaomi/onetrack/api/ap;

    invoke-virtual {v0}, Lcom/xiaomi/onetrack/api/ap;->a()V

    :cond_0
    return-void
.end method
