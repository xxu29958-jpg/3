.class public Lcom/bantuxiaomi/Payment;
.super Ljava/lang/Object;
.source "Payment.java"


# static fields
.field private static final e:Ljava/lang/String; = "BaseLib.Payment"

.field private static f:Lcom/bantuxiaomi/Payment;


# instance fields
.field public a:Z

.field public b:Z

.field public c:Z

.field public d:Z

.field private g:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

.field private h:Z

.field private i:Z

.field private j:Z

.field private k:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 34
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/Payment;->f:Lcom/bantuxiaomi/Payment;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/Payment;->g:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 36
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/Payment;->a:Z

    .line 37
    iput-boolean v1, p0, Lcom/bantuxiaomi/Payment;->h:Z

    .line 38
    iput-boolean v1, p0, Lcom/bantuxiaomi/Payment;->i:Z

    .line 39
    iput-boolean v1, p0, Lcom/bantuxiaomi/Payment;->j:Z

    .line 40
    iput-boolean v1, p0, Lcom/bantuxiaomi/Payment;->k:Z

    .line 41
    iput-boolean v1, p0, Lcom/bantuxiaomi/Payment;->b:Z

    .line 42
    iput-boolean v1, p0, Lcom/bantuxiaomi/Payment;->c:Z

    .line 43
    iput-boolean v1, p0, Lcom/bantuxiaomi/Payment;->d:Z

    .line 49
    invoke-static {}, Lcom/bantuxiaomi/utility/a;->a()Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/Payment;->g:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 50
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/Payment;)Z
    .locals 1

    .prologue
    .line 38
    iget-boolean v0, p0, Lcom/bantuxiaomi/Payment;->i:Z

    return v0
.end method

.method static synthetic b(Lcom/bantuxiaomi/Payment;)V
    .locals 1

    .prologue
    .line 38
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/Payment;->i:Z

    return-void
.end method

.method static synthetic c(Lcom/bantuxiaomi/Payment;)Lcom/bantuxiaomi/apiadapter/IAdapterFactory;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/bantuxiaomi/Payment;->g:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    return-object v0
.end method

.method static synthetic d(Lcom/bantuxiaomi/Payment;)Z
    .locals 1

    .prologue
    .line 40
    iget-boolean v0, p0, Lcom/bantuxiaomi/Payment;->k:Z

    return v0
.end method

.method static synthetic e(Lcom/bantuxiaomi/Payment;)V
    .locals 1

    .prologue
    .line 40
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/Payment;->k:Z

    return-void
.end method

.method static synthetic f(Lcom/bantuxiaomi/Payment;)Z
    .locals 1

    .prologue
    .line 39
    iget-boolean v0, p0, Lcom/bantuxiaomi/Payment;->j:Z

    return v0
.end method

.method static synthetic g(Lcom/bantuxiaomi/Payment;)V
    .locals 1

    .prologue
    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/Payment;->j:Z

    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/Payment;
    .locals 1

    .prologue
    .line 58
    sget-object v0, Lcom/bantuxiaomi/Payment;->f:Lcom/bantuxiaomi/Payment;

    if-nez v0, :cond_0

    .line 59
    new-instance v0, Lcom/bantuxiaomi/Payment;

    invoke-direct {v0}, Lcom/bantuxiaomi/Payment;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/Payment;->f:Lcom/bantuxiaomi/Payment;

    .line 61
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/Payment;->f:Lcom/bantuxiaomi/Payment;

    return-object v0
.end method


# virtual methods
.method public doPay(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 12
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p3, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p4, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;

    .prologue
    .line 98
    :try_start_0
    new-instance v0, Lcom/bantuxiaomi/Payment$1;

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p4

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/bantuxiaomi/Payment$1;-><init>(Lcom/bantuxiaomi/Payment;Landroid/app/Activity;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 184
    .local v0, "connectNotifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    iget-object v1, p0, Lcom/bantuxiaomi/Payment;->g:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v1}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtPay()Lcom/bantuxiaomi/apiadapter/IPayAdapter;

    move-result-object v1

    invoke-interface {v1}, Lcom/bantuxiaomi/apiadapter/IPayAdapter;->getPayParams()Ljava/lang/String;

    move-result-object v9

    .line 185
    .local v9, "payParams":Ljava/lang/String;
    if-eqz v9, :cond_0

    .line 186
    const-string v1, "null"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 187
    :cond_0
    const-string v9, ""

    .line 190
    :cond_1
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "0"

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/4 v4, 0x2

    invoke-static {v1, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Ljava/lang/String;

    const/4 v5, 0x2

    invoke-static {v4, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/String;-><init>([B)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    :goto_0
    invoke-virtual {p2, v1}, Lcom/bantuxiaomi/entity/OrderInfo;->setGoodsID(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsDesc()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_7

    const-string v2, ""

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_2

    const-string v3, "null"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    move-object v1, v2

    :cond_3
    invoke-virtual {p2, v1}, Lcom/bantuxiaomi/entity/OrderInfo;->setGoodsDesc(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v1

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v3

    const-wide/16 v4, 0x0

    cmpg-double v4, v1, v4

    if-lez v4, :cond_4

    if-gtz v3, :cond_8

    :cond_4
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    :cond_5
    :goto_2
    invoke-virtual {p2, v1, v2}, Lcom/bantuxiaomi/entity/OrderInfo;->setPrice(D)V

    .line 192
    :goto_3
    invoke-static {p3}, Lcom/bantuxiaomi/utility/i;->a(Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 194
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/UserInfo;->getPlatformUid()Ljava/lang/String;

    move-result-object v4

    .line 195
    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/UserInfo;->getToken()Ljava/lang/String;

    move-result-object v6

    move-object v2, p1

    move-object v7, p2

    move-object v8, p3

    move-object v10, v0

    .line 194
    invoke-virtual/range {v1 .. v10}, Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/notifier/PayNotifier;)V

    .line 202
    .end local v0    # "connectNotifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    .end local v9    # "payParams":Ljava/lang/String;
    :goto_4
    return-void

    .restart local v0    # "connectNotifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    .restart local v9    # "payParams":Ljava/lang/String;
    :cond_6
    move-object v1, v2

    .line 190
    goto :goto_0

    :cond_7
    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1

    :cond_8
    new-instance v4, Ljava/math/BigDecimal;

    int-to-double v5, v3

    div-double/2addr v1, v5

    invoke-direct {v4, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v1, 0x2

    const/4 v2, 0x4

    invoke-virtual {v4, v1, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpg-double v3, v1, v3

    if-gez v3, :cond_5

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    goto :goto_2

    :cond_9
    const-string v1, "BaseLib.PUs"

    const-string v2, "=>checkOrderInfo, roleInfo null error"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 197
    .end local v0    # "connectNotifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    .end local v9    # "payParams":Ljava/lang/String;
    :catch_0
    move-exception v11

    .line 198
    .local v11, "ex":Ljava/lang/Exception;
    const-string v1, "BaseLib.Payment"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "=>doPay Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-static {v11}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 200
    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v11, v1}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_4
.end method

.method public pay(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 6
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p3, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;

    .prologue
    const/4 v5, 0x0

    .line 75
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    .line 76
    .local v0, "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    if-nez v0, :cond_1

    .line 77
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 78
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v1

    .line 79
    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u7528\u6237\u672a\u767b\u5f55"

    const-string v4, ""

    invoke-interface {v1, v2, v3, v4}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :cond_0
    :goto_0
    return-void

    .line 85
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v1

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v5

    const/4 v4, 0x1

    .line 86
    aput-object p2, v3, v4

    const/4 v4, 0x2

    aput-object p3, v3, v4

    const/4 v4, 0x3

    aput-object v0, v3, v4

    .line 85
    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 87
    iget-boolean v1, p0, Lcom/bantuxiaomi/Payment;->h:Z

    if-eqz v1, :cond_2

    .line 88
    iput-boolean v5, p0, Lcom/bantuxiaomi/Payment;->h:Z

    .line 92
    :cond_2
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/bantuxiaomi/Payment;->doPay(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Lcom/bantuxiaomi/entity/UserInfo;)V

    goto :goto_0
.end method
