.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;
.super Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 13

    const-string v0, "errcode"

    const-string v1, "errorMsg"

    const-string v2, "UTF-8"

    const-string v3, "data"

    const-string v4, "&uri=/order-manager/order/v3/queryReceiptStatus"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object p1, v6, v7

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v11, v5, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v11, v7

    sget-object v12, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x0

    const/16 v10, 0x30f

    move-object v7, p0

    invoke-static/range {v6 .. v12}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v5

    iget-boolean v5, v5, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    iget-object v5, v7, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Z

    move-result v5

    if-eqz v5, :cond_1

    :goto_0
    return-void

    :cond_1
    const/16 v5, 0xbf8

    :try_start_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/URLBase64;->a(Ljava/lang/String;)[B

    move-result-object p1

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string p1, "queryOrder"

    invoke-static {p1, v6}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v6, "sign"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v10, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v10, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v10, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v3, v8}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v10}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/HyUtils;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v7, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->b(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&key"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/HmacSHA1Encryption;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "200"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/URLBase64;->a(Ljava/lang/String;)[B

    move-result-object p1

    const-string v0, "38464B6C45486561724D415964687A61"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->a(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->c([B[B)[B

    move-result-object p1

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string p1, "queryOrder onSuccess"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "status"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v7, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object p1, v7, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object p1

    invoke-interface {p1, v5}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object p1, v7, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object p1

    invoke-interface {p1, v5}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a(I)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Ljava/lang/String;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x310

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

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

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol$2;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;->c(Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/PayProtocol;)Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/protocol/a;->a()V

    return-void
.end method
