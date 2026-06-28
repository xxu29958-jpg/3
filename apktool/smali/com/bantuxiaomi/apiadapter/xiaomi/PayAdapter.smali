.class public Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;
.super Ljava/lang/Object;
.source "PayAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IPayAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$AdapterHolder;
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private orderID:Ljava/lang/String;

.field private orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "channel.xiaomi"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->TAG:Ljava/lang/String;

    return-void
.end method

.method private callMiReportOrder(Z)V
    .locals 2

    .line 113
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;-><init>()V

    .line 114
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->getOrderId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;->setCpOrderId(Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;->setDelivery(Z)V

    .line 116
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miReportOrder(Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;)V

    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;
    .locals 1

    .line 104
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$AdapterHolder;->-$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public charge(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 0

    return-void
.end method

.method public getOrderId()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v0}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderID:Ljava/lang/String;

    return-object v0
.end method

.method public getPayParams()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public pay(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 10

    const-string p3, "pay serverName = "

    const-string v0, "pay roleId = "

    const-string v1, "pay roleName = "

    const-string v2, "pay partyName = "

    const-string v3, "pay roleLevel = "

    const-string v4, "pay vipLevel = "

    const-string v5, "pay gameBalcance = "

    const-string v6, "pay: use_billing_point == "

    .line 29
    const-string v7, "pay"

    const-string v8, "channel.xiaomi"

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p4, :cond_0

    .line 31
    const-string p1, "\u652f\u4ed8\u5931\u8d25,\u6ca1\u6709\u8ba2\u5355\u53f7"

    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->payFailed(Ljava/lang/String;)V

    return-void

    .line 35
    :cond_0
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderID:Ljava/lang/String;

    .line 36
    iput-object p4, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    .line 39
    :try_start_0
    new-instance p2, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-direct {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;-><init>()V

    .line 40
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->getOrderId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->setCpOrderId(Ljava/lang/String;)V

    .line 42
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v7

    const-string v9, "use_billing_point"

    invoke-virtual {v7, v9}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 43
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    const-string v6, "true"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 46
    invoke-virtual {p4}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsID()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->setProductCode(Ljava/lang/String;)V

    .line 47
    invoke-virtual {p4}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v6

    invoke-virtual {p2, v6}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->setCount(I)V

    goto :goto_0

    .line 50
    :cond_1
    const-string v6, ""

    invoke-virtual {p2, v6}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->setCpUserInfo(Ljava/lang/String;)V

    .line 51
    invoke-virtual {p4}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v6

    double-to-int v6, v6

    invoke-virtual {p2, v6}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->setAmount(I)V

    .line 55
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v8, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object p3

    new-instance p5, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;

    invoke-direct {p5, p0, p4}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;-><init>(Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;Lcom/bantuxiaomi/entity/OrderInfo;)V

    invoke-virtual {p3, p1, p2, p5}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miUniPay(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 88
    const-string p2, "pay Exception"

    invoke-static {v8, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-static {p1}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 90
    sget-object p2, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {p1, p2}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    .line 92
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 93
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object p2

    invoke-virtual {p4}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p4, p1}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public payCanceled()V
    .locals 2

    .line 164
    const-string v0, "channel.xiaomi"

    const-string v1, "pay canceled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 166
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v1}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/bantuxiaomi/notifier/PayNotifier;->onCancel(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 167
    invoke-direct {p0, v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->callMiReportOrder(Z)V

    :cond_0
    return-void
.end method

.method public payFailed(Ljava/lang/String;)V
    .locals 3

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pay failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 155
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v1}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez p1, :cond_0

    move-object p1, v2

    :cond_0
    invoke-interface {v0, v1, p1, v2}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 156
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->callMiReportOrder(Z)V

    :cond_1
    return-void
.end method

.method public payFailed(Ljava/lang/Throwable;)V
    .locals 3

    .line 141
    const-string v0, "channel.xiaomi"

    const-string v1, "pay failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-static {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 143
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 144
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v1}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v2, ""

    invoke-interface {v0, v1, p1, v2}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 145
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->callMiReportOrder(Z)V

    :cond_0
    return-void
.end method

.method public paySuccessed()V
    .locals 4

    .line 130
    const-string v0, "channel.xiaomi"

    const-string v1, "pay success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderID:Ljava/lang/String;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v3}, Lcom/bantuxiaomi/entity/OrderInfo;->getExtrasParams()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lcom/bantuxiaomi/notifier/PayNotifier;->onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 133
    invoke-direct {p0, v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->callMiReportOrder(Z)V

    :cond_0
    return-void
.end method
