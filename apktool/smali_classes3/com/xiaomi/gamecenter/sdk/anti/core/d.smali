.class public Lcom/xiaomi/gamecenter/sdk/anti/core/d;
.super Ljava/lang/Object;


# static fields
.field private static final a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

.field private static b:Z

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private c:Landroid/content/Context;

.field private d:Landroid/os/Handler;

.field private e:Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

.field private f:Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

.field private g:Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

.field private h:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private i:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

.field private j:Ljava/lang/String;

.field private k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

.field private l:Lcom/xiaomi/gamecenter/sdk/anti/core/a;

.field private m:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

.field private n:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

.field private o:Lcom/xiaomi/gamecenter/sdk/anti/b;

.field private p:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private q:Lcom/xiaomi/gamecenter/sdk/anti/core/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->b:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->h:Ljava/util/Set;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->q:Lcom/xiaomi/gamecenter/sdk/anti/core/b;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->d:Landroid/os/Handler;

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    return-object v0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1bd

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    return-object p0

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object p0

    return-object p0
.end method

.method private a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;Lcom/xiaomi/gamecenter/sdk/anti/core/c;)Z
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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;

    aput-object v0, v6, v5

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1ba

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->l:Lcom/xiaomi/gamecenter/sdk/anti/core/a;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/DefaultAppStateInterceptor;

    invoke-direct {v0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/DefaultAppStateInterceptor;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->l:Lcom/xiaomi/gamecenter/sdk/anti/core/a;

    :cond_1
    iput-object p3, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->q:Lcom/xiaomi/gamecenter/sdk/anti/core/b;

    invoke-interface {p3, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/c;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/b;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;

    invoke-direct {v0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;-><init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o:Lcom/xiaomi/gamecenter/sdk/anti/b;

    invoke-interface {p3}, Lcom/xiaomi/gamecenter/sdk/anti/core/c;->c()Z

    move-result p1

    return p1
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1be

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    return-object p0

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object p0

    return-object p0
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o:Lcom/xiaomi/gamecenter/sdk/anti/b;

    return-object p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->d:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->l:Lcom/xiaomi/gamecenter/sdk/anti/core/a;

    return-object p0
.end method

.method static synthetic f(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->i:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

    return-object p0
.end method

.method private f(Ljava/lang/String;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1ae

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->e(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v8

    :cond_1
    sget-boolean v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->b:Z

    if-nez v1, :cond_2

    return v8

    :cond_2
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f()Z

    move-result v1

    if-nez v1, :cond_3

    return v8

    :cond_3
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    return v8

    :cond_4
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->m()V

    return v0
.end method

.method private m()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "should call MiAntiSDK.init first or use MiAntiSDK.setAppStateWatcher to use your owen !!!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    const/4 v4, 0x0

    const/16 v5, 0x1bb

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    return-object v0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->m:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->m:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->m:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    return-object v0
.end method

.method private o()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    const/4 v4, 0x0

    const/16 v5, 0x1bc

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    return-object v0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/HeartBeatTimeReporter;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->p:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->g:Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->e:Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f:Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/anti/core/a;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->l:Lcom/xiaomi/gamecenter/sdk/anti/core/a;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/anti/core/c;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->i:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1ac

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Z)V
    .locals 9

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x1af

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->m()V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Z)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Z)V

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;)Z
    .locals 9

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v8, 0x1

    aput-object p2, v1, v8

    const/4 v3, 0x2

    aput-object p3, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1ab

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->c:Landroid/content/Context;

    if-eqz v0, :cond_1

    const-string p1, "MiAntiSDK"

    const-string p2, "inited, ignore!"

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v8

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->c:Landroid/content/Context;

    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->j:Ljava/lang/String;

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->c:Landroid/content/Context;

    invoke-direct {p2, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, p3, p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;Lcom/xiaomi/gamecenter/sdk/anti/core/c;)Z

    move-result p1

    return p1
.end method

.method public b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Z)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v1

    invoke-interface {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a()V

    const/4 v1, 0x0

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->m:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v3

    invoke-interface {v3, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Z)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a()V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/c;->d()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1ad

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v1

    instance-of v1, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->n()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;

    invoke-virtual {v1, p1, v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/BaseAntiTimeReporter;->a(Ljava/lang/String;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public b(Z)V
    .locals 0

    sput-boolean p1, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->b:Z

    return-void
.end method

.method public c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/c;->f()V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->h:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public d()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x1b2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/c;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->h:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public e()Landroid/app/Activity;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Landroid/app/Activity;

    const/4 v4, 0x0

    const/16 v5, 0x1b3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k:Lcom/xiaomi/gamecenter/sdk/anti/core/c;

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/c;->e()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->p:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    return-object v0
.end method

.method public e(Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->h:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public f()Z
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1b9

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->k()Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->e()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;->d()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public g()Lcom/xiaomi/gamecenter/sdk/anti/b;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->o:Lcom/xiaomi/gamecenter/sdk/anti/b;

    return-object v0
.end method

.method public h()Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->e:Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    return-object v0
.end method

.method public i()Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->g:Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    return-object v0
.end method

.method public j()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->j:Ljava/lang/String;

    return-object v0
.end method

.method public k()Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f:Lcom/xiaomi/gamecenter/sdk/anti/bean/UserInfo;

    return-object v0
.end method

.method public l()Z
    .locals 1

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->b:Z

    return v0
.end method
