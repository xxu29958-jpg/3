.class Lcom/xiaomi/onetrack/c/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/xiaomi/onetrack/c/v;


# direct methods
.method constructor <init>(Lcom/xiaomi/onetrack/c/v;Z)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/xiaomi/onetrack/c/w;->b:Lcom/xiaomi/onetrack/c/v;

    iput-boolean p2, p0, Lcom/xiaomi/onetrack/c/w;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 100
    iget-object v0, p0, Lcom/xiaomi/onetrack/c/w;->b:Lcom/xiaomi/onetrack/c/v;

    invoke-virtual {v0}, Lcom/xiaomi/onetrack/c/v;->a()V

    .line 102
    :try_start_0
    iget-boolean v0, p0, Lcom/xiaomi/onetrack/c/w;->a:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 103
    filled-new-array {v2, v1, v0}, [I

    move-result-object v0

    :goto_0
    const/4 v1, 0x3

    if-ge v2, v1, :cond_1

    .line 109
    aget v1, v0, v2

    .line 110
    invoke-static {v1}, Lcom/xiaomi/onetrack/b/m;->a(I)I

    move-result v3

    .line 111
    iget-object v4, p0, Lcom/xiaomi/onetrack/c/w;->b:Lcom/xiaomi/onetrack/c/v;

    invoke-virtual {v4, v1}, Lcom/xiaomi/onetrack/c/v;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_0

    .line 112
    iget-object v4, p0, Lcom/xiaomi/onetrack/c/w;->b:Lcom/xiaomi/onetrack/c/v;

    int-to-long v5, v3

    invoke-virtual {v4, v1, v5, v6}, Lcom/xiaomi/onetrack/c/v;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netReceiver error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UploadTimer"

    invoke-static {v1, v0}, Lcom/xiaomi/onetrack/util/q;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
