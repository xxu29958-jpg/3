.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2d5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->a:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1$1;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;)[B

    move-result-object v1

    monitor-enter v1

    :try_start_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;)[B

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_1
    :try_start_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v0

    const/16 v3, 0xb7

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1$2;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1$2;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1$3;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1$3;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyQQWapFragment$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :goto_2
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method
