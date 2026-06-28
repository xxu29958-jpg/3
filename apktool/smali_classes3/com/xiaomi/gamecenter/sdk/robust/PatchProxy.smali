.class public Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;
.super Ljava/lang/Object;


# static fields
.field private static final disableArray:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static disablePatch:Z

.field private static registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;",
            ">;"
        }
    .end annotation
.end field

.field private static robustExtensionThreadLocal:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->robustExtensionThreadLocal:Ljava/lang/ThreadLocal;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->disablePatch:Z

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->disableArray:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accessDispatch([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 8

    const/4 v0, 0x0

    if-nez p2, :cond_1

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->robustExtensionThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->robustExtensionThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    if-eqz p2, :cond_0

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;->describeSelfFunction()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->notify(Ljava/lang/String;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;

    move-object v2, p0

    move-object v3, p1

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;-><init>([Ljava/lang/Object;Ljava/lang/Object;ZI[Ljava/lang/Class;Ljava/lang/Class;)V

    invoke-interface {p2, v1}, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;->accessDispatch(Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0

    :cond_1
    move-object v2, p0

    move-object v3, p1

    move v4, p3

    move v5, p4

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->getClassMethod(ZI)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-object v0

    :cond_2
    const-string p1, "patch execute ,other extension will be ignore "

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->notify(Ljava/lang/String;)V

    invoke-static {v2, v3, v4}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->getObjects([Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;->accessDispatch(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static accessDispatchVoid([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 8

    if-nez p2, :cond_0

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->robustExtensionThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->robustExtensionThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    if-eqz p2, :cond_1

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;->describeSelfFunction()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->notify(Ljava/lang/String;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;

    move-object v2, p0

    move-object v3, p1

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;-><init>([Ljava/lang/Object;Ljava/lang/Object;ZI[Ljava/lang/Class;Ljava/lang/Class;)V

    invoke-interface {p2, v1}, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;->accessDispatch(Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;)Ljava/lang/Object;

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    move v4, p3

    move v5, p4

    const-string p0, "patch execute ,other extension will be ignore "

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->notify(Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->getClassMethod(ZI)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-static {v2, v3, v4}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->getObjects([Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;->accessDispatch(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static getClassMethod(ZI)Ljava/lang/String;
    .locals 2

    const-string v0, "::"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method private static getClassMethodName()[Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getObjects([Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    array-length v0, p0

    if-eqz p2, :cond_1

    new-array v1, v0, [Ljava/lang/Object;

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v0, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_2

    aget-object v3, p0, v2

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-nez p2, :cond_3

    aput-object p1, v1, v2

    :cond_3
    return-object v1
.end method

.method private static isMethodDisabled(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->disableArray:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isSupport([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Z
    .locals 9

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->disablePatch:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->isMethodDisabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-nez p2, :cond_4

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    sget-object p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;

    move-object v3, p0

    move-object v4, p1

    move v5, p3

    move v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;-><init>([Ljava/lang/Object;Ljava/lang/Object;ZI[Ljava/lang/Class;Ljava/lang/Class;)V

    invoke-interface {v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;->isSupport(Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->robustExtensionThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {p0, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    :cond_2
    move-object p0, v3

    move-object p1, v4

    move p3, v5

    move p4, v6

    move-object p5, v7

    move-object p6, v8

    goto :goto_0

    :cond_3
    :goto_1
    return v1

    :cond_4
    move-object v3, p0

    move-object v4, p1

    move v5, p3

    move v6, p4

    invoke-static {v5, v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->getClassMethod(ZI)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    return v1

    :cond_5
    invoke-static {v3, v4, v5}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->getObjects([Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object p1

    :try_start_0
    invoke-interface {p2, p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;->isSupport(Ljava/lang/String;[Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_6
    :goto_2
    return v1
.end method

.method private static notify(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;

    invoke-interface {v1, p0}, Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;->notifyListner(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;
    .locals 2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;-><init>()V

    invoke-static/range {p0 .. p6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->isSupport([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    invoke-static/range {p0 .. p6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->accessDispatch([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public static declared-synchronized register(Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;)Z
    .locals 2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static reset()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->robustExtensionThreadLocal:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public static setDisable(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->disableArray:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static setDisablePatch(Z)V
    .locals 0

    sput-boolean p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->disablePatch:Z

    return-void
.end method

.method public static setEnable(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->disableArray:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public static declared-synchronized unregister(Lcom/xiaomi/gamecenter/sdk/robust/RobustExtension;)Z
    .locals 2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->registerExtensionList:Ljava/util/concurrent/CopyOnWriteArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :cond_0
    :try_start_1
    invoke-virtual {v1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
