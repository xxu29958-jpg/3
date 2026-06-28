.class public Lcom/xinyue/sdk/quick/XinyuePayV2;
.super Ljava/lang/Object;


# static fields
.field public static final CHANNEL_GOOGLE:Ljava/lang/String; = "CHANNEL_GOOGLE"

.field public static final CHANNEL_HUAWEI:Ljava/lang/String; = "CHANNEL_HUAWEI"

.field public static final CHANNEL_QUICK:Ljava/lang/String; = "CHANNEL_QUICK"

.field public static final CHANNEL_XINYUE:Ljava/lang/String; = "CHANNEL_XINYUE"

.field public static final TAG:Ljava/lang/String; = "[xinyue]"

.field public static final XinyuePayStatusChannelError:I = -0x1

.field public static final XinyuePayStatusError:I = 0x1

.field public static final XinyuePayStatusJsonError:I = 0x6

.field public static final XinyuePayStatusListIsEmpty:I = 0x8

.field public static final XinyuePayStatusServerError:I = 0x7

.field public static final XinyuePayStatusSuccess:I

.field private static mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

.field private static mProductList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xinyue/sdk/quick/XinyuePayV2Product;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Buy(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;)V
    .locals 5

    new-instance v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->code:I

    const-string v1, "offline pay success"

    iput-object v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->message:Ljava/lang/String;

    if-eqz p0, :cond_0

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    iput-object v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    if-eqz v1, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "offline_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->orderId:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, ""

    iput-object v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    :cond_1
    const-string v1, "offline_order"

    iput-object v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->orderId:Ljava/lang/String;

    :goto_0
    sget-object v1, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    if-eqz v1, :cond_2

    invoke-interface {v1, v0}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V

    :cond_2

    return-void
.end method

.method public static GetProductList()V
    .locals 4

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyuePayV2;->ensureOfflineProductList()V

    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v2, "offline product list"

    sget-object v3, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-interface {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->GetProductListCallback(ILjava/lang/String;Ljava/util/List;)V

    :cond_0

    return-void
.end method

.method public static Init(Lcom/xinyue/sdk/quick/XinyuePayV2Listener;)V
    .locals 2

    if-nez p0, :cond_0

    const-string p0, "[xinyue]"

    const-string v0, "\u672a\u8bbe\u7f6e\u652f\u4ed8\u56de\u8c03\u3002"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sput-object p0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sput-object p0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p0

    new-instance v0, Lcom/xinyue/sdk/quick/XinyuePayV2$1;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2$1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/Platform;->setPayNotifier(Lcom/bantuxiaomi/notifier/PayNotifier;)Lcom/bantuxiaomi/Platform;

    sget-object p0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    const/4 v0, 0x0

    const-string v1, "\u521d\u59cb\u5316\u6210\u529f"

    invoke-interface {p0, v0, v1}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->InitCallback(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic access$000()Lcom/xinyue/sdk/quick/XinyuePayV2Listener;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    return-object v0
.end method

.method private static addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V
    .locals 2

    new-instance v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2Product;-><init>()V

    const-string v1, "offline"

    iput-object v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->appId:Ljava/lang/String;

    const/4 v1, 0x1

    iput v1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->status:I

    iput-object p0, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    iput-object p1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productName:Ljava/lang/String;

    iput-object p1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productDes:Ljava/lang/String;

    iput-wide p2, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->amount:D

    iput-object p0, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->channelProductId:Ljava/lang/Object;

    iput-object p0, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->channelProductInfo:Ljava/lang/Object;

    iput-object p0, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->metaInfo:Ljava/lang/Object;

    sget-object v1, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static ensureOfflineProductList()V
    .locals 4

    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    :goto_0
    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-string v0, "trssgshz01"

    const-string v1, "trssgshz01"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz02"

    const-string v1, "trssgshz02"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz03"

    const-string v1, "trssgshz03"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz04"

    const-string v1, "trssgshz04"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz05"

    const-string v1, "trssgshz05"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz06"

    const-string v1, "trssgshz06"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz07"

    const-string v1, "trssgshz07"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz08"

    const-string v1, "trssgshz08"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz09"

    const-string v1, "trssgshz09"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz10"

    const-string v1, "trssgshz10"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz11"

    const-string v1, "trssgshz11"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz12"

    const-string v1, "trssgshz12"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz13"

    const-string v1, "trssgshz13"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz14"

    const-string v1, "trssgshz14"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz15"

    const-string v1, "trssgshz15"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz16"

    const-string v1, "trssgshz16"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz17"

    const-string v1, "trssgshz17"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz18"

    const-string v1, "trssgshz18"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    const-string v0, "trssgshz19"

    const-string v1, "trssgshz19"

    invoke-static {v0, v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyuePayV2;->addOfflineProduct(Ljava/lang/String;Ljava/lang/String;D)V

    return-void
.end method

.method private static doQuickBuy(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 6

    const-string v0, "[xinyue]"

    const-string v1, "\u53d1\u8d77 quick \u652f\u4ed8."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    const-string v1, "orderId"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    const-string v1, "price"

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v1, p1, Ljava/lang/Number;

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    goto :goto_0

    :cond_0
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_1

    :try_start_0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    move-wide v4, v2

    :goto_0
    cmpg-double p1, v4, v2

    if-gtz p1, :cond_2

    new-instance p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

    invoke-direct {p0}, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;-><init>()V

    const/4 p1, 0x2

    iput p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->code:I

    const-string p1, "\u652f\u4ed8\u4ef7\u683c\u9519\u8bef\uff01"

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->message:Ljava/lang/String;

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->orderId:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    sget-object p1, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    invoke-interface {p1, p0}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V

    return-void

    :cond_2
    new-instance p1, Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-direct {p1}, Lcom/bantuxiaomi/entity/OrderInfo;-><init>()V

    invoke-virtual {p1, v0}, Lcom/bantuxiaomi/entity/OrderInfo;->setCpOrderID(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v1, v1, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/bantuxiaomi/entity/OrderInfo;->setGoodsName(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v1, v1, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/bantuxiaomi/entity/OrderInfo;->setGoodsID(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v1, v1, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->productDes:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/bantuxiaomi/entity/OrderInfo;->setGoodsDesc(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/bantuxiaomi/entity/OrderInfo;->setCount(I)V

    invoke-virtual {p1, v4, v5}, Lcom/bantuxiaomi/entity/OrderInfo;->setAmount(D)V

    invoke-virtual {p1, v0}, Lcom/bantuxiaomi/entity/OrderInfo;->setExtrasParams(Ljava/lang/String;)V

    new-instance v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    invoke-direct {v1}, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;-><init>()V

    iput-object v0, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueOrderId:Ljava/lang/String;

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v0, v0, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    iput-object v0, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueProductId:Ljava/lang/String;

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    iput-object v0, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getContext()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->insert(Lcom/xinyue/sdk/quick/XinyuePaySQLParam;)J

    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyuePayV2;->getGameRoleInfo(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;)Lcom/bantuxiaomi/entity/GameRoleInfo;

    move-result-object p0

    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1, p1, p0}, Lcom/bantuxiaomi/Payment;->pay(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    return-void
.end method

.method private static getGameRoleInfo(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;)Lcom/bantuxiaomi/entity/GameRoleInfo;
    .locals 1

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->roleInfo:Lcom/bantuxiaomi/entity/GameRoleInfo;

    if-nez p0, :cond_0

    new-instance p0, Lcom/bantuxiaomi/entity/GameRoleInfo;

    invoke-direct {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;-><init>()V

    const-string v0, "1"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerID(Ljava/lang/String;)V

    const-string v0, "\u51b3\u6218\u5929\u4e0b"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerName(Ljava/lang/String;)V

    const-string v0, "\u77f3\u5934"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleName(Ljava/lang/String;)V

    const-string v0, "xinyue8895"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleID(Ljava/lang/String;)V

    const-string v0, "1473141432"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setRoleCreateTime(Ljava/lang/String;)V

    const-string v0, "12"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameUserLevel(Ljava/lang/String;)V

    const-string v0, "9"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setVipLevel(Ljava/lang/String;)V

    const-string v0, "5000"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameBalance(Ljava/lang/String;)V

    const-string v0, "\u65e0\u654c\u8054\u76df"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyName(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method static synthetic lambda$Buy$2(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/xinyue/sdk/quick/XinyuePayV2;->doQuickBuy(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueResponse;)V

    return-void
.end method

.method static synthetic lambda$Buy$3(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 1

    iget v0, p2, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    if-eqz v0, :cond_0

    iput v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->code:I

    iget-object v0, p2, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->message:Ljava/lang/String;

    iget-object p1, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    sget-object p1, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    invoke-interface {p1, p0}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Buy: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p2, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "[xinyue]"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sget-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    new-instance v0, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2}, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda1;-><init>(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueResponse;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$GetProductList$0(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 3

    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mPayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    iget v1, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    sget-object v2, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-interface {v0, v1, p0, v2}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->GetProductListCallback(ILjava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$GetProductList$1(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 4

    iget v0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    if-nez v0, :cond_0

    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :try_start_0
    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    const-string v1, "list"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    new-instance v3, Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    invoke-direct {v3}, Lcom/xinyue/sdk/quick/XinyuePayV2Product;-><init>()V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->setInfoWithJsonString(Ljava/lang/String;)V

    sget-object v2, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    iput v1, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    goto :goto_1

    :cond_0
    const-string v0, "GetProductList Error "

    invoke-static {v0}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/xinyue/sdk/quick/XinyuePayV2$$ExternalSyntheticLambda2;-><init>(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static productInCache(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;)Z
    .locals 3

    sget-object v0, Lcom/xinyue/sdk/quick/XinyuePayV2;->mProductList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v1, v1, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v2, v2, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    if-ne v1, v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
