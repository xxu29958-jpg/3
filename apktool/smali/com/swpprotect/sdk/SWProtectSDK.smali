.class public Lcom/swpprotect/sdk/SWProtectSDK;
.super Ljava/lang/Object;


# static fields
.field private static a:Z = false

.field private static volatile b:Lcom/swpprotect/sdk/b/a; = null

.field private static c:Lcom/swpprotect/sdk/Ladder/a; = null

.field private static d:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/swpprotect/sdk/Ladder/a;

    invoke-direct {v0}, Lcom/swpprotect/sdk/Ladder/a;-><init>()V

    sput-object v0, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Init(Ljava/lang/String;)I
    .locals 1

    const/4 p0, 0x0

    return p0

    sget-boolean p0, Lcom/swpprotect/sdk/SWProtectSDK;->a:Z

    if-nez p0, :cond_0

    invoke-static {}, Lcom/swpprotect/sdk/SWProtectSDK;->a()Lcom/swpprotect/sdk/b/a;

    move-result-object p0

    invoke-interface {p0}, Lcom/swpprotect/sdk/b/a;->a()I

    move-result p0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/swpprotect/sdk/SWProtectSDK;->a:Z

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static InitEx()V
    .locals 2

    return-void

    sget-boolean v0, Lcom/swpprotect/sdk/SWProtectSDK;->a:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/swpprotect/sdk/SWProtectSDK;->a()Lcom/swpprotect/sdk/b/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/swpprotect/sdk/b/a;->a()I

    sget-object v0, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/swpprotect/sdk/Ladder/a;->a(Ljava/lang/String;)I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/swpprotect/sdk/SWProtectSDK;->a:Z

    :cond_0
    return-void
.end method

.method public static InitSDK(Ljava/lang/String;)Z
    .locals 2

    const/4 p0, 0x1

    return p0

    sget-boolean v0, Lcom/swpprotect/sdk/SWProtectSDK;->a:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/swpprotect/sdk/SWProtectSDK;->a()Lcom/swpprotect/sdk/b/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/swpprotect/sdk/b/a;->a()I

    sget-object v0, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v0, p0}, Lcom/swpprotect/sdk/Ladder/a;->b(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    move v1, v0

    :cond_0
    sput-boolean v0, Lcom/swpprotect/sdk/SWProtectSDK;->a:Z

    :cond_1
    return v1
.end method

.method private static a()Lcom/swpprotect/sdk/b/a;
    .locals 1

    sget-object v0, Lcom/swpprotect/sdk/SWProtectSDK;->b:Lcom/swpprotect/sdk/b/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/swpprotect/sdk/b/b;

    invoke-direct {v0}, Lcom/swpprotect/sdk/b/b;-><init>()V

    sput-object v0, Lcom/swpprotect/sdk/SWProtectSDK;->b:Lcom/swpprotect/sdk/b/a;

    :cond_0
    sget-object v0, Lcom/swpprotect/sdk/SWProtectSDK;->b:Lcom/swpprotect/sdk/b/a;

    return-object v0
.end method

.method public static eventTrack(Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v1, p0}, Lcom/swpprotect/sdk/Ladder/a;->d(Ljava/lang/String;)I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static getCookie(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    const/4 v2, 0x1

    invoke-virtual {v1, p0, v2}, Lcom/swpprotect/sdk/Ladder/a;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static getFingerprintToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v1, p0, p1}, Lcom/swpprotect/sdk/Ladder/a;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static getSEResult()I
    .locals 2

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v1}, Lcom/swpprotect/sdk/Ladder/a;->d()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getSecInfo()Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v1}, Lcom/swpprotect/sdk/Ladder/a;->b()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getSign(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    const/16 v2, 0x65

    invoke-virtual {v1, p0, v2}, Lcom/swpprotect/sdk/Ladder/a;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static getTransferStringData()Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v1}, Lcom/swpprotect/sdk/Ladder/a;->c()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getUltraSign(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    const/16 v2, 0x66

    invoke-virtual {v1, p0, v2}, Lcom/swpprotect/sdk/Ladder/a;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setGameInfo(Ljava/lang/String;)I
    .locals 2

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v1, p0}, Lcom/swpprotect/sdk/Ladder/a;->c(Ljava/lang/String;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setGuardId(I)Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    invoke-virtual {v1, p0}, Lcom/swpprotect/sdk/Ladder/a;->a(I)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/4 p0, 0x0

    return p0

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    const-string v2, ""

    invoke-virtual {v1, p0, p1, p2, v2}, Lcom/swpprotect/sdk/Ladder/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setUserInfoEx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 8

    const/4 p0, 0x0

    return p0

    const-class v0, Lcom/swpprotect/sdk/SWProtectSDK;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/swpprotect/sdk/SWProtectSDK;->c:Lcom/swpprotect/sdk/Ladder/a;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-virtual/range {v1 .. v7}, Lcom/swpprotect/sdk/Ladder/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
