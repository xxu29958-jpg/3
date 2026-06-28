.class public Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->onActivityDestroyed(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager$1;->a:Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x366

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityDestroyed: double check activityList:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager$1;->a:Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityLifeCycle"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager$1;->a:Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager$1;->a:Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;->a(Lcom/xiaomi/gamecenter/sdk/jar/watcher/SDKActivityLifeCycleManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;

    invoke-interface {v1}, Lcom/xiaomi/gamecenter/sdk/jar/watcher/a;->a()V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
