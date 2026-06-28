.class public Lcom/bantuxiaomi/net/Connect;
.super Ljava/lang/Object;
.source "Connect.java"


# static fields
.field private static a:Ljava/lang/String;

.field private static b:Lcom/bantuxiaomi/net/Connect;

.field private static c:Landroid/app/Activity;


# instance fields
.field private d:Lcom/bantuxiaomi/net/a;

.field private e:Z

.field private final f:I

.field private final g:I

.field private final h:I

.field private final i:I

.field private final j:I

.field private final k:I

.field private final l:I

.field private final m:I

.field private final n:I

.field private final o:I

.field private final p:I

.field private q:Landroid/os/Handler;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 42
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/net/Connect;->b:Lcom/bantuxiaomi/net/Connect;

    .line 43
    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .prologue
    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v1, Lcom/bantuxiaomi/net/a;

    invoke-direct {v1}, Lcom/bantuxiaomi/net/a;-><init>()V

    iput-object v1, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    .line 46
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bantuxiaomi/net/Connect;->e:Z

    .line 48
    const/4 v1, 0x3

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->f:I

    .line 49
    const/4 v1, 0x4

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->g:I

    .line 50
    const/4 v1, 0x5

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->h:I

    .line 51
    const/4 v1, 0x6

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->i:I

    .line 52
    const/4 v1, 0x7

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->j:I

    .line 53
    const/16 v1, 0x8

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->k:I

    .line 54
    const/16 v1, 0x9

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->l:I

    .line 55
    const/16 v1, 0xa

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->m:I

    .line 56
    const/16 v1, 0xb

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->n:I

    .line 57
    const/16 v1, 0xc

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->o:I

    .line 58
    const/16 v1, 0xd

    iput v1, p0, Lcom/bantuxiaomi/net/Connect;->p:I

    .line 62
    new-instance v1, Lcom/bantuxiaomi/net/Connect$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/net/Connect$1;-><init>(Lcom/bantuxiaomi/net/Connect;)V

    iput-object v1, p0, Lcom/bantuxiaomi/net/Connect;->q:Landroid/os/Handler;

    .line 192
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    .line 193
    .local v0, "className":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "BaseLib "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bantuxiaomi/net/Connect;->a:Ljava/lang/String;

    .line 194
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/net/Connect;)Lcom/bantuxiaomi/net/a;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    return-object v0
.end method

.method private a(Landroid/content/Context;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 265
    new-instance v0, Lcom/bantuxiaomi/net/Connect$11;

    invoke-direct {v0, p0, p1}, Lcom/bantuxiaomi/net/Connect$11;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;)V

    .line 295
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 296
    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 7
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "token"    # Ljava/lang/String;
    .param p5, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 582
    new-instance v0, Lcom/bantuxiaomi/net/Connect$15;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/bantuxiaomi/net/Connect$15;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 613
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 614
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/net/Connect;Z)V
    .locals 0

    .prologue
    .line 46
    iput-boolean p1, p0, Lcom/bantuxiaomi/net/Connect;->e:Z

    return-void
.end method

.method static synthetic b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->q:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic d()Ljava/lang/String;
    .locals 1

    .prologue
    .line 40
    sget-object v0, Lcom/bantuxiaomi/net/Connect;->a:Ljava/lang/String;

    return-object v0
.end method

.method private e()V
    .locals 2

    .prologue
    .line 302
    new-instance v0, Lcom/bantuxiaomi/net/Connect$12;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/net/Connect$12;-><init>(Lcom/bantuxiaomi/net/Connect;)V

    .line 364
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 365
    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/net/Connect;
    .locals 1

    .prologue
    .line 202
    sget-object v0, Lcom/bantuxiaomi/net/Connect;->b:Lcom/bantuxiaomi/net/Connect;

    if-nez v0, :cond_0

    .line 203
    new-instance v0, Lcom/bantuxiaomi/net/Connect;

    invoke-direct {v0}, Lcom/bantuxiaomi/net/Connect;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/net/Connect;->b:Lcom/bantuxiaomi/net/Connect;

    .line 205
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/net/Connect;->b:Lcom/bantuxiaomi/net/Connect;

    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 2

    .prologue
    .line 214
    new-instance v0, Lcom/bantuxiaomi/net/Connect$10;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/net/Connect$10;-><init>(Lcom/bantuxiaomi/net/Connect;)V

    .line 256
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 257
    return-void
.end method

.method public final a(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "updateHandler"    # Landroid/os/Handler;

    .prologue
    .line 1011
    new-instance v0, Lcom/bantuxiaomi/net/Connect$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/bantuxiaomi/net/Connect$4;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Landroid/os/Handler;)V

    .line 1072
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 1073
    return-void
.end method

.method public final a(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;
    .param p3, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;

    .prologue
    .line 533
    new-instance v0, Lcom/bantuxiaomi/net/Connect$14;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/bantuxiaomi/net/Connect$14;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 564
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 565
    return-void
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "eventCode"    # Ljava/lang/String;
    .param p3, "eventParams"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1257
    new-instance v2, Lcom/bantuxiaomi/net/Connect$8;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/bantuxiaomi/net/Connect$8;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1284
    .local v2, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    const-string v4, "stopDataCount"

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1286
    .local v0, "isOpenUpload":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    const-string v4, "logReport"

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1287
    .local v1, "isOpenUploadNet":Ljava/lang/String;
    const-string v3, "BaseLib"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "isOpenUploadNet: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1288
    const-string v3, "1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1289
    :cond_0
    const-string v3, "0"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1290
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 1297
    :goto_0
    return-void

    .line 1292
    :cond_1
    const-string v3, "BaseLib"

    const-string v4, "closed uploadNode xml"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1295
    :cond_2
    const-string v3, "BaseLib"

    const-string v4, "closed uploadNode net"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;)V
    .locals 7
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p5, "message"    # Ljava/lang/String;

    .prologue
    .line 675
    new-instance v0, Lcom/bantuxiaomi/net/Connect$17;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/bantuxiaomi/net/Connect$17;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;)V

    .line 707
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 708
    return-void
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/entity/LevelNode;Ljava/lang/String;)V
    .locals 9
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "username"    # Ljava/lang/String;
    .param p4, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p5, "sceneName"    # Ljava/lang/String;
    .param p6, "type"    # Lcom/bantuxiaomi/entity/LevelNode;
    .param p7, "desc"    # Ljava/lang/String;

    .prologue
    .line 629
    new-instance v0, Lcom/bantuxiaomi/net/Connect$16;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/bantuxiaomi/net/Connect$16;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/entity/LevelNode;Ljava/lang/String;)V

    .line 661
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 662
    return-void
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "eventCode"    # Ljava/lang/String;
    .param p3, "eventParams"    # Ljava/lang/String;
    .param p4, "deviceID"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1305
    new-instance v0, Lcom/bantuxiaomi/net/Connect$9;

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/bantuxiaomi/net/Connect$9;-><init>(Lcom/bantuxiaomi/net/Connect;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 1322
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 1323
    return-void
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/notifier/PayNotifier;)V
    .locals 11
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "platform_uid"    # Ljava/lang/String;
    .param p4, "userName"    # Ljava/lang/String;
    .param p5, "token"    # Ljava/lang/String;
    .param p6, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p7, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p8, "payParams"    # Ljava/lang/String;
    .param p9, "notifier"    # Lcom/bantuxiaomi/notifier/PayNotifier;

    .prologue
    .line 788
    new-instance v0, Lcom/bantuxiaomi/net/Connect$2;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/bantuxiaomi/net/Connect$2;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/notifier/PayNotifier;)V

    .line 884
    .local v0, "task":Ljava/lang/Runnable;
    iget-object v1, p0, Lcom/bantuxiaomi/net/Connect;->q:Landroid/os/Handler;

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 885
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 886
    return-void
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/notifier/h;)V
    .locals 12
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "roleId"    # Ljava/lang/String;
    .param p5, "roleName"    # Ljava/lang/String;
    .param p6, "eType"    # Ljava/lang/String;
    .param p7, "eTrace"    # Ljava/lang/String;
    .param p8, "crashNode"    # Ljava/lang/String;
    .param p9, "isCrash"    # Ljava/lang/String;
    .param p10, "notifier"    # Lcom/bantuxiaomi/notifier/h;

    .prologue
    .line 967
    new-instance v0, Lcom/bantuxiaomi/net/Connect$3;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/bantuxiaomi/net/Connect$3;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/notifier/h;)V

    .line 1001
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 1002
    return-void
.end method

.method public final b()V
    .locals 2

    .prologue
    .line 764
    sget-object v0, Lcom/bantuxiaomi/net/Connect;->a:Ljava/lang/String;

    const-string v1, "ol: stop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->q:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 766
    return-void
.end method

.method public bindPlatformUser(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "platformUid"    # Ljava/lang/String;
    .param p4, "platform"    # Ljava/lang/String;

    .prologue
    .line 1209
    new-instance v0, Lcom/bantuxiaomi/net/Connect$7;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/bantuxiaomi/net/Connect$7;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1223
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 1224
    return-void
.end method

.method public final c()V
    .locals 2

    .prologue
    .line 769
    sget-object v0, Lcom/bantuxiaomi/net/Connect;->a:Ljava/lang/String;

    const-string v1, "ol: reset"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->q:Landroid/os/Handler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 771
    return-void
.end method

.method public checkCoins(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 11
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "openId"    # Ljava/lang/String;
    .param p3, "openKey"    # Ljava/lang/String;
    .param p4, "payToken"    # Ljava/lang/String;
    .param p5, "appId"    # Ljava/lang/String;
    .param p6, "ts"    # Ljava/lang/String;
    .param p7, "pf"    # Ljava/lang/String;
    .param p8, "pfKey"    # Ljava/lang/String;
    .param p9, "zoneId"    # Ljava/lang/String;
    .param p10, "usertype"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 903
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    invoke-virtual/range {v0 .. v10}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v0

    return-object v0
.end method

.method public checkReal(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;
    .param p3, "action"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/bantuxiaomi/entity/UserInfo;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 568
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v0

    return-object v0
.end method

.method public extramsDataPut(Landroid/content/Context;Ljava/util/HashMap;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;
    .param p3, "action"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1248
    .local p2, "paramsMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/util/HashMap;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v0

    return-object v0
.end method

.method public extramsNetApi(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1236
    .local p3, "paramsMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceUsers(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .prologue
    .line 1149
    new-instance v0, Lcom/bantuxiaomi/net/Connect$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/bantuxiaomi/net/Connect$6;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Landroid/os/Handler;)V

    .line 1198
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 1199
    return-void
.end method

.method public getGameRoleData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "userId"    # Ljava/lang/String;
    .param p3, "gameRoleId"    # Ljava/lang/String;
    .param p4, "handler"    # Landroid/os/Handler;

    .prologue
    .line 1086
    new-instance v0, Lcom/bantuxiaomi/net/Connect$5;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/bantuxiaomi/net/Connect$5;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V

    .line 1137
    .local v0, "task":Ljava/lang/Runnable;
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 1138
    return-void
.end method

.method public getRealNameConfigForPlugin()Lcom/quickjoy/lib/jkhttp/Response;
    .locals 5

    .prologue
    .line 376
    const/4 v1, 0x0

    .line 378
    .local v1, "res":Lcom/quickjoy/lib/jkhttp/Response;
    :try_start_0
    iget-object v2, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    invoke-virtual {v2}, Lcom/bantuxiaomi/net/a;->b()Lcom/quickjoy/lib/jkhttp/Response;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 384
    :goto_0
    return-object v1

    .line 379
    :catch_0
    move-exception v0

    .line 381
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 382
    const-string v2, "BaseLib"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "realNameConfig ex: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public login(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/notifier/LoginNotifier;)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;
    .param p3, "notifier"    # Lcom/bantuxiaomi/notifier/LoginNotifier;

    .prologue
    .line 396
    new-instance v0, Lcom/bantuxiaomi/net/Connect$13;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/bantuxiaomi/net/Connect$13;-><init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/notifier/LoginNotifier;)V

    .line 528
    .local v0, "task":Ljava/lang/Runnable;
    iget-object v1, p0, Lcom/bantuxiaomi/net/Connect;->q:Landroid/os/Handler;

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 529
    invoke-static {}, Lcom/bantuxiaomi/utility/j;->a()Lcom/bantuxiaomi/utility/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/utility/j;->a(Ljava/lang/Runnable;)V

    .line 530
    return-void
.end method

.method public tencentPay(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 9
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "orderId"    # Ljava/lang/String;
    .param p3, "openId"    # Ljava/lang/String;
    .param p4, "openKey"    # Ljava/lang/String;
    .param p5, "pf"    # Ljava/lang/String;
    .param p6, "pfKey"    # Ljava/lang/String;
    .param p7, "zoneId"    # Ljava/lang/String;
    .param p8, "usertype"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 919
    iget-object v0, p0, Lcom/bantuxiaomi/net/Connect;->d:Lcom/bantuxiaomi/net/a;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-virtual/range {v0 .. v8}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;

    move-result-object v0

    return-object v0
.end method
