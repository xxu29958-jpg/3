.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Landroid/os/Message;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x823

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget v1, p1, Landroid/os/Message;->arg1:I

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget v3, p1, Landroid/os/Message;->what:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_4

    if-eqz v3, :cond_3

    if-eq v3, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_2

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->e()V

    goto :goto_1

    :cond_3
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Z)Z

    :cond_4
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Z)Z

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/LinkedList;

    move-result-object p1

    if-nez p1, :cond_6

    :goto_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f()Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_6
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    if-nez p1, :cond_7

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/ExecutorService;

    :cond_7
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a()V

    :cond_8
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_2

    :cond_9
    :goto_3
    return-void
.end method
