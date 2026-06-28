.class public Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;,
        Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;,
        Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;,
        Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeUrlActionListener;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String;

.field private static final b:Ljava/lang/String; = "gamesdk.config.getinitconfig"

.field private static final c:I = 0x3e8

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field private static final d:I = 0x3e9

.field private static final e:I = 0x3ea

.field private static final f:Ljava/lang/String; = "current.config"

.field private static final g:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static j:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;


# instance fields
.field private h:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

.field private i:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

.field private k:Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

.field private l:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;",
            ">;"
        }
    .end annotation
.end field

.field private m:Landroid/app/Activity;

.field private n:Lcom/xiaomi/gamecenter/sdk/notice/a;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".NoticeManager"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a:Ljava/lang/String;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->g:Landroid/util/SparseArray;

    const/4 v1, 0x0

    const-string v2, "success"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xfa1

    const-string v2, "invalid param"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xfa2

    const-string v2, "invalid proto"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xfa3

    const-string v2, "db error"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xfa4

    const-string v2, "server error"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xfa5

    const-string v2, "no match notice"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->h:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->m:Landroid/app/Activity;

    return-object p0
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x3da

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->j:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    if-nez v0, :cond_2

    const-class v1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->j:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->j:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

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
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->j:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    return-object v0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Ljava/util/Queue;)Ljava/util/Queue;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->l:Ljava/util/Queue;

    return-object p1
.end method

.method private a(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3df

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/ui/notice/NoticeActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object p3, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    aput-object v0, v6, v5

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3dd

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->i:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->b:Ljava/util/Queue;

    if-eqz v0, :cond_1

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a:Ljava/lang/String;

    const-string p2, "notice is showing."

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->k:Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;

    invoke-direct {p2, p0, p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;-><init>(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Landroid/content/Context;)V

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    aput-object v0, v6, v2

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x3e0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->n:Lcom/xiaomi/gamecenter/sdk/notice/a;

    return-object p0
.end method

.method static synthetic b()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->h:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->k:Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/notice/a;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/notice/a;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3de

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->m:Landroid/app/Activity;

    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->n:Lcom/xiaomi/gamecenter/sdk/notice/a;

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->l:Ljava/util/Queue;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/Queue;->size()I

    move-result p1

    if-lez p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->i:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->l:Ljava/util/Queue;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a(Ljava/util/Queue;)V

    return-void

    :cond_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->n:Lcom/xiaomi/gamecenter/sdk/notice/a;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->b()V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3dc

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "gamesdk.config.getinitconfig"

    invoke-direct {p0, p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3db

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/NoticeHelper;->a(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->init(Landroid/content/Context;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;-><init>(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Landroid/os/Looper;)V

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->i:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->h:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-void
.end method
