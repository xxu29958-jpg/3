.class public Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/util/List;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Z

.field final synthetic f:Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->f:Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->b:Ljava/util/List;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->d:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->e:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x394

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->a:Ljava/lang/String;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->b:Ljava/util/List;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->c:Ljava/lang/String;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->f:Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;->a(Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->d:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->d()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v8

    iget-boolean v10, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->e:Z

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->f:Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;->b(Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;)Ljava/lang/String;

    move-result-object v11

    const/4 v9, 0x0

    invoke-static/range {v3 .. v11}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->a(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter$1;->f:Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;->c(Lcom/xiaomi/gamecenter/sdk/log/RuntimeLogWriter;)V

    :cond_1
    :goto_0
    return-void
.end method
