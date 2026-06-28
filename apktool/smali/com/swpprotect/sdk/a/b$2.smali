.class final Lcom/swpprotect/sdk/a/b$2;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/swpprotect/sdk/a/b;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "thread begin"

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Lcom/swpprotect/sdk/Ladder/a;

    invoke-direct {v0}, Lcom/swpprotect/sdk/Ladder/a;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_1

    invoke-virtual {v0}, Lcom/swpprotect/sdk/Ladder/a;->a()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    move v1, v4

    goto :goto_1

    :cond_0
    const-string v3, "getPostData return 0 "

    invoke-static {v3}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    const-wide/16 v3, 0xbb8

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v1, :cond_2

    const-string v0, "\u4e0d\u5f00\u542f\u8bb0\u5f55"

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-static {}, Lcom/swpprotect/sdk/a/b;->c()V

    const-wide/16 v0, 0x2710

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    const-string v0, "begin to startMonitor2"

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/swpprotect/sdk/a/b;->e()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/swpprotect/sdk/a/b;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    const-string v0, "thread end"

    invoke-static {v0}, Lcom/swpprotect/sdk/a/c;->a(Ljava/lang/String;)V

    return-void
.end method
