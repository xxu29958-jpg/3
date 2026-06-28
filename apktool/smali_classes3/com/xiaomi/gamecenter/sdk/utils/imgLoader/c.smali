.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;


# static fields
.field static final a:Ljava/lang/String; = "MiGameImgLoader"

.field static final b:I = -0x1

.field static final c:I = 0x0

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field static final d:I = 0x1

.field static final e:I = 0x2

.field private static volatile q:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;


# instance fields
.field private volatile f:Z

.field private volatile g:Z

.field private h:Z

.field private i:Ljava/util/concurrent/ExecutorService;

.field private j:Landroid/os/Handler;

.field private k:I

.field private l:Ljava/lang/String;

.field private m:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;",
            ">;"
        }
    .end annotation
.end field

.field private n:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/widget/ImageView;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private o:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;",
            ">;"
        }
    .end annotation
.end field

.field private p:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->f:Z

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->g:Z

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->h:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->k:I

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x81d

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->q:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    if-nez v0, :cond_2

    const-class v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->q:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->q:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    :cond_1
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->q:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    return-object v0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->i:Ljava/util/concurrent/ExecutorService;

    return-object p1
.end method

.method private a(Landroid/content/Context;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x81e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->f:Z

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->i:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->n:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImageLoader$1;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->j:Landroid/os/Handler;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->h:Z

    return p1
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->o:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->g:Z

    return p1
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->i:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->h:Z

    return p0
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->n:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static synthetic f(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->j:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/Image;

    aput-object v0, v6, v4

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    const/4 v4, 0x0

    const/16 v5, 0x820

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    return-object p1

    :cond_0
    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->getImagePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    const/4 v4, 0x0

    const/16 v5, 0x81f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    return-object p1

    :cond_0
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->f:Z

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;)V

    :cond_1
    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->l:Ljava/lang/String;

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->l:Ljava/lang/String;

    invoke-direct {p1, p2, v0, p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;-><init>(ILjava/lang/String;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;)V

    iget p2, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->k:I

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->c()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    return-object p1
.end method

.method public a(I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x821

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->n:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_1

    const-string p1, "MiGameImgLoader"

    const-string v0, "ImgList is null!"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->n:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f()Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->d()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->n:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f()Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->n:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->m:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f()Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x822

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->j:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a(Landroid/os/Handler;)V

    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->g:Z

    if-eqz v0, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->i:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->i:Ljava/util/concurrent/ExecutorService;

    :cond_2
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->h:Z

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a()V

    :cond_3
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void

    :cond_4
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->o:Ljava/util/LinkedList;

    if-nez v0, :cond_5

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->o:Ljava/util/LinkedList;

    :cond_5
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->o:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->k:I

    return-object p0
.end method
