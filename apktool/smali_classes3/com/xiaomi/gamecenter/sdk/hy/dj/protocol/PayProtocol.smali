.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

.field private b:Landroid/content/Context;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

.field private k:Ljava/lang/String;

.field private l:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->l:Z

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->b()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->d:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->e()[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->k:Ljava/lang/String;

    instance-of p1, p3, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/UnrepeatPurchase;

    const-string p2, "\u8ba1\u8d39\u4ee3\u7801\u4e0d\u80fd\u4e3a\u7a7a"

    const-string v0, "1"

    if-eqz p1, :cond_1

    move-object p1, p3

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/UnrepeatPurchase;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/UnrepeatPurchase;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->e:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->f:Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    instance-of p1, p3, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/RepeatPurchase;

    if-eqz p1, :cond_3

    move-object p1, p3

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/RepeatPurchase;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/RepeatPurchase;->a()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/RepeatPurchase;->b()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->f:Ljava/lang/String;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->e:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->f:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->f:Ljava/lang/String;

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    instance-of p1, p3, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/FeePurchase;

    const-string p2, "-1"

    if-eqz p1, :cond_5

    move-object p1, p3

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/FeePurchase;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/FeePurchase;->a()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->g:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/FeePurchase;->b()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->i:Ljava/lang/String;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->g:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->e:Ljava/lang/String;

    goto :goto_2

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "\u91d1\u989d\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->g:Ljava/lang/String;

    :goto_2
    instance-of p1, p3, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;

    if-eqz p1, :cond_6

    check-cast p3, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;

    invoke-virtual {p3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;->b()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->g:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->i:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->h:Ljava/lang/String;

    :cond_6
    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->l:Z

    return p0
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->j:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 11

    const-string v0, ""

    const-string v1, "&uri=/order-manager/order/v3/queryReceiptStatus"

    const-string v2, "\u67e5\u8be2\u8ba2\u5355\u4fe1\u606f\u5165\u53c2 = "

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v9, v3, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    const/16 v8, 0x30c

    move-object v5, p0

    invoke-static/range {v4 .. v10}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v3

    iget-boolean v3, v3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    return-void

    :cond_0
    iget-object v3, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->b(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "devAppId"

    iget-object v6, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getUid()Ljava/lang/String;

    move-result-object v4

    const-string v6, "openId"

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "orderId"

    iget-object v6, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->h:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    const-string v4, "38464B6C45486561724D415964687A61"

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->a(Ljava/lang/String;)[B

    move-result-object v4

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->a(Ljava/lang/String;[B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/URLBase64;->a([B)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v2, v0

    :goto_0
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    move-result-object v4

    if-eqz v4, :cond_1

    const-string v6, "session"

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->b()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "uid"

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->d()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const-string v4, "p"

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/HyUtils;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "signString"

    invoke-static {v2, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "appkey"

    iget-object v4, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->d:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->d:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&key"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/HmacSHA1Encryption;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const-string v1, "sign"

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/hy/dj/config/URLConfig;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)V

    invoke-static {v0, v3, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->a(Ljava/lang/String;Ljava/util/Map;Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;)V

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->j:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 11

    const-string v0, ""

    const-string v1, "&uri=/order-manager/order/v3/getTransactionData"

    const-string v2, "\u4ea4\u6613\u8ba2\u5355\u4fe1\u606f\u5165\u53c2 = "

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v9, v3, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v9, v5

    sget-object v10, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    const/16 v8, 0x30b

    move-object v5, p0

    invoke-static/range {v4 .. v10}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v3

    iget-boolean v3, v3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    return-void

    :cond_0
    iget-object v3, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->b(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "devAppId"

    iget-object v6, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getUid()Ljava/lang/String;

    move-result-object v4

    const-string v6, "openId"

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "payment"

    invoke-interface {v3, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "orderId"

    iget-object v6, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->h:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "amount"

    iget-object v6, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->g:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "displayName"

    iget-object v6, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->i:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "tradeType"

    const-string v6, "WXMWEB"

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    const-string v4, "38464B6C45486561724D415964687A61"

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->a(Ljava/lang/String;)[B

    move-result-object v4

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->a(Ljava/lang/String;[B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/URLBase64;->a([B)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v2, v0

    :goto_0
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    move-result-object v4

    if-eqz v4, :cond_1

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAccount()Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getSessionId()Ljava/lang/String;

    move-result-object v6

    const-string v7, "session"

    invoke-interface {v3, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "uid"

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->d()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const-string v4, "p"

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/HyUtils;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "signString"

    invoke-static {v2, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "appkey"

    iget-object v4, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->d:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v5, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->d:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&key"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/HmacSHA1Encryption;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const-string v1, "sign"

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/hy/dj/config/URLConfig;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;Ljava/lang/String;)V

    invoke-static {v0, v3, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->a(Ljava/lang/String;Ljava/util/Map;Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;)V

    return-void
.end method

.method public b()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->l:Z

    return-void
.end method
