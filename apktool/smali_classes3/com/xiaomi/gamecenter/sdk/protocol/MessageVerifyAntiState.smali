.class public Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->e:Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->f:Ljava/lang/String;

    return-void
.end method

.method private b()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x411

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_1
    const-string v0, "http://127.0.0.1"

    return-object v0
.end method

.method private c()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x412

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "KtmpVJRHtNgeMz7i"

    return-object v0

    :cond_1
    const-string v0, "lDhModTw8IufDtiE"

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 12

    const-string v0, "verifyid response="

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v6, 0x410

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v4, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v4, :cond_0

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->b:Ljava/lang/String;

    const-string v4, ""

    if-nez v2, :cond_1

    return-object v4

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->b:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/SocketTouch;->b()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/xiaomi/gamecenter/sdk/Client;->g:Ljava/lang/String;

    iget-object v8, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v10, "pid"

    const-string v11, "7010"

    invoke-direct {v9, v10, v11}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v8, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v10, "uid"

    iget-object v11, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->c:Ljava/lang/String;

    invoke-direct {v9, v10, v11}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v8, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v10, "session"

    iget-object v11, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->e:Ljava/lang/String;

    invoke-direct {v9, v10, v11}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v8, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v10, "actionType"

    invoke-direct {v9, v10, v5}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v8, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v9, "appId"

    iget-object v10, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->f:Ljava/lang/String;

    invoke-direct {v8, v9, v10}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v8, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v9, "nonce"

    invoke-direct {v8, v9, v6}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v8, "ua"

    invoke-direct {v6, v8, v7}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v7, "ver"

    const-string v8, "SDK_MI_SP_3.4.7"

    invoke-direct {v6, v7, v8}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;

    const-string v7, "openId"

    iget-object v8, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->d:Ljava/lang/String;

    invoke-direct {v6, v7, v8}, Lcom/xiaomi/gamecenter/sdk/utils/ParamEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->a:Ljava/util/ArrayList;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/f;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "verify param===="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "&key="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->c()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->c()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/utils/MD5;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "&sign="

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "verifyid request>>>>>"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageVerifyAntiState;->b()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/4 v7, 0x0

    invoke-static {v5, v6, v2, v7, v1}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-result-object v2

    :try_start_0
    new-instance v5, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;

    invoke-direct {v5}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;-><init>()V

    invoke-virtual {v5, v2, v1}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;->a(Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_2

    return-object v4

    :cond_2
    :try_start_1
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->a()[B

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v0, :cond_3

    return-object v2

    :catch_0
    :cond_3
    return-object v4
.end method
