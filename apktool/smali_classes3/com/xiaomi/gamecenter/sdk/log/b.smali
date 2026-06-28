.class public Lcom/xiaomi/gamecenter/sdk/log/b;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/lang/String; = "http://127.0.0.1"

.field public static b:Ljava/lang/String; = "http://127.0.0.1"

.field public static c:Ljava/lang/String; = "http://127.0.0.1"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field public static d:Ljava/lang/String; = "http://127.0.0.1"

.field private static e:Lcom/xiaomi/gamecenter/sdk/log/b;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/log/b;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/b;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/log/b;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x37e

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/log/b;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/b;->e:Lcom/xiaomi/gamecenter/sdk/log/b;

    if-nez v0, :cond_2

    const-class v1, Lcom/xiaomi/gamecenter/sdk/log/b;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/b;->e:Lcom/xiaomi/gamecenter/sdk/log/b;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/log/b;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/log/b;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/log/b;->e:Lcom/xiaomi/gamecenter/sdk/log/b;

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
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/b;->e:Lcom/xiaomi/gamecenter/sdk/log/b;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;)Lcom/xiaomi/gamecenter/sdk/log/c;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/b;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;

    aput-object v0, v6, v8

    const-class v7, Lcom/xiaomi/gamecenter/sdk/log/c;

    const/4 v4, 0x0

    const/16 v5, 0x380

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/log/c;

    return-object p1

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/b;->c:Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/b;->d:Ljava/lang/String;

    :goto_0
    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;->a(Z)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/log/UploadJsonPayMonitorEntity;->c()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/c;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/log/e;)Lcom/xiaomi/gamecenter/sdk/log/c;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/b;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/log/e;

    aput-object v0, v6, v8

    const-class v7, Lcom/xiaomi/gamecenter/sdk/log/c;

    const/4 v4, 0x0

    const/16 v5, 0x37f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/log/c;

    return-object p1

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/b;->a:Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/b;->b:Ljava/lang/String;

    :goto_0
    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;->a(Z)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/log/e;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/c;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/log/e;I)Lcom/xiaomi/gamecenter/sdk/log/c;
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 v3, 0x1

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/log/b;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/log/e;

    aput-object v0, v7, v9

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    const-class v8, Lcom/xiaomi/gamecenter/sdk/log/c;

    const/4 v5, 0x0

    const/16 v6, 0x381

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/log/c;

    return-object p1

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/b;->a:Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/b;->b:Ljava/lang/String;

    :goto_0
    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;->a(Z)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/log/e;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/log/BasicAuthConnection;->a(Ljava/lang/String;I)Lcom/xiaomi/gamecenter/sdk/log/c;

    move-result-object p1

    return-object p1
.end method
