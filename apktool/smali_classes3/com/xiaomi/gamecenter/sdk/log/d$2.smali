.class public Lcom/xiaomi/gamecenter/sdk/log/d$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/log/d;->a(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/log/d;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/log/d;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/log/d$2;->a:Lcom/xiaomi/gamecenter/sdk/log/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/d$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3a3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/log/d$2;->a:Lcom/xiaomi/gamecenter/sdk/log/d;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Lcom/xiaomi/gamecenter/sdk/log/d;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Lcom/xiaomi/gamecenter/sdk/log/d;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/log/d$2;->a:Lcom/xiaomi/gamecenter/sdk/log/d;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/log/d;->b(Lcom/xiaomi/gamecenter/sdk/log/d;)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_1
    :goto_1
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_2
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/log/d$2;->a:Lcom/xiaomi/gamecenter/sdk/log/d;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/log/d;->c(Lcom/xiaomi/gamecenter/sdk/log/d;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_4
    const/16 v4, 0x64

    if-ge v0, v4, :cond_1

    add-int/lit8 v0, v0, 0x1

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/log/d$2;->a:Lcom/xiaomi/gamecenter/sdk/log/d;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/log/d;->d(Lcom/xiaomi/gamecenter/sdk/log/d;)Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    invoke-direct {v5, v3, v6}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method
