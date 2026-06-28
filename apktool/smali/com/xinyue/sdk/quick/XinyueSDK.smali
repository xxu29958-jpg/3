.class public Lcom/xinyue/sdk/quick/XinyueSDK;
.super Ljava/lang/Object;


# static fields
.field private static final TAG:Ljava/lang/String; = "[xinyue]"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/xinyue/sdk/quick/XinyueHttpListener;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueSDK$4;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/xinyue/sdk/quick/XinyueSDK$4;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xinyue/sdk/quick/XinyueHttpListener;",
            ")V"
        }
    .end annotation

    invoke-static {p2}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2, p3}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method private static Post(Ljava/lang/String;Ljava/util/HashMap;Lorg/json/JSONObject;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONObject;",
            "Lcom/xinyue/sdk/quick/XinyueHttpListener;",
            ")V"
        }
    .end annotation

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2, p3}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method public static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueSDK;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static createUid(Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 4

    const-string v0, "/uuid/uid/create"

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUserV3Path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getUuid()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "uuid"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUUIDHeader()Ljava/util/HashMap;

    move-result-object v2

    invoke-static {v0, v2, v1, p0}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method public static encryptString(Ljava/lang/String;Ljava/security/PublicKey;)Ljava/lang/String;
    .locals 5

    const-string v0, "[xinyue]"

    const-string v1, "encryptString: "

    const-string v2, ""

    :try_start_0
    const-string v3, "RSA/ECB/PKCS1Padding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v3, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    const/4 p1, 0x2

    invoke-static {p0, p1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/security/InvalidKeyException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catch_1
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljavax/crypto/BadPaddingException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catch_2
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catch_3
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljavax/crypto/IllegalBlockSizeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catch_4
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljavax/crypto/NoSuchPaddingException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catch_5
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-object v2
.end method

.method private static getBaseUrl()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mConfig:Lcom/xinyue/sdk/quick/XinyueUserConfig;

    invoke-virtual {v0}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getGeneralParam(Ljava/util/HashMap;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method private static getGeneralParam()Ljava/util/HashMap;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mConfig:Lcom/xinyue/sdk/quick/XinyueUserConfig;

    new-instance v1, Lcom/xinyue/sdk/quick/XinyueSDK$3;

    invoke-direct {v1, v0}, Lcom/xinyue/sdk/quick/XinyueSDK$3;-><init>(Lcom/xinyue/sdk/quick/XinyueUserConfig;)V

    return-object v1
.end method

.method private static getPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "v2"

    invoke-static {p0, p1, v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->getPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getBaseUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/api/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getProductList(Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 3

    const-string v0, "service_pay"

    const-string v1, "/client/products"

    invoke-static {v0, v1}, Lcom/xinyue/sdk/quick/XinyueSDK;->getPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUidHeader()Ljava/util/HashMap;

    move-result-object v2

    invoke-static {v0, v2, v1, p0}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method private static getUUIDHeader()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueSDK$1;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyueSDK$1;-><init>()V

    return-object v0
.end method

.method private static getUidHeader()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueSDK$2;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyueSDK$2;-><init>()V

    return-object v0
.end method

.method public static getUidList(Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 4

    const-string v0, "/uuid/uid/list"

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUserV3Path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getUuid()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "uuid"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUUIDHeader()Ljava/util/HashMap;

    move-result-object v2

    new-instance v3, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda2;-><init>(Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    invoke-static {v0, v2, v1, v3}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method private static getUserV3Path(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "service_user"

    const-string v1, "v3"

    invoke-static {v0, p0, v1}, Lcom/xinyue/sdk/quick/XinyueSDK;->getPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getUidList$1(Lcom/xinyue/sdk/quick/XinyueResponse;Lcom/xinyue/sdk/quick/XinyueHttpListener;Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 2

    const-string v0, "uid"

    iget p0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    const-string v1, ""

    if-nez p0, :cond_1

    :try_start_0
    iget-object p0, p2, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    iget-object p0, p2, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    move-object v1, p0

    goto :goto_0

    :cond_0
    const-string p0, "[xinyue]"

    const-string v0, "\u521b\u5efa\u8d26\u53f7\u9519\u8bef\uff01"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-static {v1, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->uidLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    goto :goto_1

    :cond_2
    invoke-interface {p1, p2}, Lcom/xinyue/sdk/quick/XinyueHttpListener;->OnResponse(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    :goto_1
    return-void
.end method

.method static synthetic lambda$getUidList$2(Lcom/xinyue/sdk/quick/XinyueHttpListener;Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 5

    const-string v0, "uid \u5217\u8868\u56de\u8c03 :"

    invoke-static {v0}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    if-nez v0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    const-string v3, "list"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONArray;

    move v3, v1

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p0}, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda1;-><init>(Lcom/xinyue/sdk/quick/XinyueResponse;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->createUid(Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/xinyue/sdk/quick/XinyueSDK;->uidLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    goto :goto_1

    :cond_2
    invoke-interface {p0, p1}, Lcom/xinyue/sdk/quick/XinyueHttpListener;->OnResponse(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    :goto_1
    return-void
.end method

.method static synthetic lambda$sdkLogin$0(Lcom/xinyue/sdk/quick/XinyueHttpListener;Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 2

    iget v0, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    const-string v1, "uuid"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/xinyue/sdk/quick/XinyueUser;->setUuid(J)V

    iget-object p1, p1, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    const-string v0, "token"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xinyue/sdk/quick/XinyueUser;->setUuidToken(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUidList(Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Lcom/xinyue/sdk/quick/XinyueHttpListener;->OnResponse(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    :goto_0
    return-void
.end method

.method private static md5(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueSDK;->toHexString([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static orderCreate(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 4

    const-string v0, "service_pay"

    const-string v1, "/client/order/create/quick"

    invoke-static {v0, v1}, Lcom/xinyue/sdk/quick/XinyueSDK;->getPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v2, v2, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    const-string v3, "productId"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    const-string v2, "data"

    invoke-virtual {v1, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUidHeader()Ljava/util/HashMap;

    move-result-object p0

    invoke-static {v0, p0, v1, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method public static parsePublicKey(Ljava/lang/String;)Ljava/security/PublicKey;
    .locals 4

    const-string v0, "[xinyue]"

    const-string v1, "parsePublicKey: "

    const-string v2, "-----BEGIN PUBLIC KEY-----"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "-----END PUBLIC KEY-----"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "\\s"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x2

    :try_start_0
    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    new-instance v2, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v2, p0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const-string p0, "RSA"

    invoke-static {p0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catch_1
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catch_2
    move-exception p0

    invoke-static {v1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/security/spec/InvalidKeySpecException;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public static sdkInit(Lcom/xinyue/sdk/quick/XinyueUserConfig;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 5

    const-string v0, "[xinyue]"

    const-string v1, "\u521d\u59cb\u5316 SDK."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "/client/sdk/init"

    invoke-static {v2}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUserV3Path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;

    move-result-object v3

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->XinyueAppId:Ljava/lang/String;

    const-string v4, "appId"

    invoke-virtual {v3, v4, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    invoke-static {v2, p0, v3, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static sdkLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 1

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/xinyue/sdk/quick/XinyueSDK$$ExternalSyntheticLambda0;-><init>(Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    invoke-static {p0, v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->thirdLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method public static sdkPay(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->orderCreate(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method public static thirdLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 4

    const-string v0, "/uuid/login/third"

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUserV3Path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;

    move-result-object v1

    const-string v2, "channel"

    const-string v3, "quick"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "payload"

    invoke-virtual {v1, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    invoke-static {v0, p0, v1, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method

.method private static toHexString([B)Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static uidLogin(Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 3

    const-string v0, "/uuid/uid/login"

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUserV3Path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;

    move-result-object v1

    const-string v2, "uid"

    invoke-virtual {v1, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueSDK;->getUUIDHeader()Ljava/util/HashMap;

    move-result-object p0

    invoke-static {v0, p0, v1, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    return-void
.end method
