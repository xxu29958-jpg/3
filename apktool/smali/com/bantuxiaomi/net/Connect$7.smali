.class final Lcom/bantuxiaomi/net/Connect$7;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->bindPlatformUser(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;

.field private final synthetic b:Landroid/content/Context;

.field private final synthetic c:Ljava/lang/String;

.field private final synthetic d:Ljava/lang/String;

.field private final synthetic e:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$7;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$7;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$7;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/bantuxiaomi/net/Connect$7;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/bantuxiaomi/net/Connect$7;->e:Ljava/lang/String;

    .line 1209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .prologue
    .line 1215
    :try_start_0
    iget-object v1, p0, Lcom/bantuxiaomi/net/Connect$7;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v1}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/net/Connect$7;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$7;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$7;->d:Ljava/lang/String;

    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$7;->e:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/bantuxiaomi/net/a;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1220
    :goto_0
    return-void

    .line 1216
    :catch_0
    move-exception v0

    .line 1217
    .local v0, "ex":Ljava/lang/Exception;
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bp Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1218
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
