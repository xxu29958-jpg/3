.class public Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;

.field final synthetic b:[B

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;[B)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;->c:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;->b:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x127

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    const/16 v1, 0xe

    iput v1, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->a(Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;->b:[B

    monitor-enter p1

    :try_start_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;->b:[B

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
