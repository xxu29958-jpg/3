.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;
.super Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 21

    const-string v7, "Version"

    const-string v8, "TradeTime"

    const-string v9, "OrderId"

    const-string v10, "Sign"

    const-string v11, "MerchantId"

    const-string v12, "MerchOrderId"

    const-string v13, "Amount"

    const-string v14, "referer"

    const-string v15, "mwebUrl"

    const-string v0, "errcode"

    const-string v1, "errorMsg"

    const-string v2, "UTF-8"

    const-string v3, "data"

    const-string v4, "&uri=/order-manager/order/v3/getTransactionData"

    const/4 v5, 0x1

    move-object v6, v0

    new-array v0, v5, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object p1, v0, v16

    move-object/from16 v17, v2

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v5, [Ljava/lang/Class;

    const-class v18, Ljava/lang/String;

    aput-object v18, v5, v16

    move-object/from16 v16, v6

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    move-object/from16 v18, v3

    const/4 v3, 0x0

    move-object/from16 v19, v4

    const/16 v4, 0x30d

    move-object/from16 v20, v17

    move-object/from16 v17, v9

    move-object/from16 v9, v20

    move-object/from16 v20, v7

    move-object/from16 v7, v19

    move-object/from16 v19, v11

    move-object/from16 v11, v16

    move-object/from16 v16, v8

    move-object/from16 v8, v18

    move-object/from16 v18, v10

    move-object v10, v1

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v0, 0xbf7

    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/URLBase64;->a(Ljava/lang/String;)[B

    move-result-object v2

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v2, "getPayInfo"

    invoke-static {v2, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "sign"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v6, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v6, v10, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v6, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v8, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/HyUtils;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "&key"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/xiaomi/gamecenter/sdk/utils/HmacSHA1Encryption;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, "200"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v6, "4012"

    if-nez v3, :cond_2

    :try_start_1
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    :cond_2
    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/URLBase64;->a(Ljava/lang/String;)[B

    move-result-object v3

    const-string v4, "38464B6C45486561724D415964687A61"

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->a(Ljava/lang/String;)[B

    move-result-object v4

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->c([B[B)[B

    move-result-object v3

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v2

    const/16 v3, 0xc3

    invoke-virtual {v2, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    if-eqz v2, :cond_9

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    const/16 v3, 0xfac

    invoke-interface {v2, v3, v5, v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    const-string v2, "getPayInfo onSuccess"

    invoke-static {v2, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "schemeUrl"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "codeUrl"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "PAYECO"

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->a:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_4

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v12, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v9, v19

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v9, v18

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v9, v17

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v9, v16

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v9, v20

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    iget-object v9, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->a:Ljava/lang/String;

    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v9, v7, v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_0
    :cond_4
    :try_start_3
    invoke-static {v15, v5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v14, v6}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->a:Ljava/lang/String;

    invoke-interface {v2, v4, v3, v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->a:Ljava/lang/String;

    invoke-interface {v2, v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->a:Ljava/lang/String;

    invoke-interface {v2, v3, v4, v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    const-string v3, "4013"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v2

    const/16 v3, 0xc4

    invoke-virtual {v2, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    if-eqz v2, :cond_9

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    const-string v3, ""

    const/16 v4, 0xfad

    invoke-interface {v2, v4, v5, v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_8
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :catch_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(I)V

    :cond_9
    :goto_0
    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Ljava/lang/String;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x30e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object p1

    const/16 v0, 0xbf4

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a()V

    return-void
.end method
