.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Void;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Void;

    const/4 v4, 0x0

    const/16 v5, 0x807

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Void;

    return-object v0

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    monitor-enter v1

    :try_start_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)Ljava/io/Writer;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    monitor-exit v1

    return-object v4

    :cond_1
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;I)I

    :cond_2
    monitor-exit v1

    return-object v4

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Object;

    const/4 v4, 0x0

    const/16 v5, 0x808

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Ljava/lang/Object;

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;->a()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
