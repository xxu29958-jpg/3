.class Lcom/xinyue/sdk/quick/XinyueSDK$4;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xinyue/sdk/quick/XinyueSDK;->Post(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic val$header:Ljava/util/HashMap;

.field public final synthetic val$jsonParam:Ljava/lang/String;

.field public final synthetic val$listener:Lcom/xinyue/sdk/quick/XinyueHttpListener;

.field public final synthetic val$urlString:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V
    .locals 0

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$urlString:Ljava/lang/String;

    iput-object p2, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$jsonParam:Ljava/lang/String;

    iput-object p3, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$header:Ljava/util/HashMap;

    iput-object p4, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$listener:Lcom/xinyue/sdk/quick/XinyueHttpListener;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    const-string v0, "UTF-8"

    const-string v1, ""

    const-string v2, "run: signature = "

    invoke-super {p0}, Ljava/lang/Thread;->run()V

    new-instance v3, Lcom/xinyue/sdk/quick/XinyueResponse;

    invoke-direct {v3}, Lcom/xinyue/sdk/quick/XinyueResponse;-><init>()V

    const-string v4, "post urlString = "

    const-string v5, "[xinyue]"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v4, "post jsonParam = "

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    new-instance v4, Ljava/net/URL;

    iget-object v6, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$urlString:Ljava/lang/String;

    invoke-direct {v4, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    const/16 v7, 0x3a98

    invoke-virtual {v4, v7}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v4, v6}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    invoke-virtual {v4, v6}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v7, "POST"

    invoke-virtual {v4, v7}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v7, "Content-Type"

    const-string v8, "application/json"

    invoke-virtual {v4, v7, v8}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    div-long/2addr v7, v9

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$jsonParam:Ljava/lang/String;

    invoke-static {v10}, Lcom/xinyue/sdk/quick/XinyueSDK;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    const-string v12, "random"

    invoke-virtual {v11, v12, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "timestamp"

    invoke-virtual {v11, v9, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "md5"

    invoke-virtual {v11, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :catch_0
    :try_start_2
    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEArHcSO8LPKwtvok20dHHh\nqsmvTRZASkVSO7drb+Doqd2bAvOI/aRnl2EXB4MmqWPHGDR/9MuckcjrMPBPJxYi\n2QjxQRFv6POyHPSAmW361eBkE08KcIzqanUEvMjusMU7gOl1hKIQ9VmSvpbTddwU\n2Sa8RY2hXBf4lRQRnJ1sh217z2BnmQjALOBHSFMeWkD1sEVmS4x9Z+P9cnK0njQC\nXTALGjYtm+waXR+07in/6/hInL3YX32Ypydc0EX0qbOU91dNZhVc7Lb2JxLtc4ml\nJWZH5KOMoDQe5h2WAc1KBI71A0FjORO1Khjao4zW0HpYEUmXO/87lIm2Hc/6Y+ui\nkwIDAQAB\n-----END PUBLIC KEY-----"

    invoke-static {v8}, Lcom/xinyue/sdk/quick/XinyueSDK;->parsePublicKey(Ljava/lang/String;)Ljava/security/PublicKey;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/xinyue/sdk/quick/XinyueSDK;->encryptString(Ljava/lang/String;Ljava/security/PublicKey;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "X-Signature"

    invoke-virtual {v4, v2, v7}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$header:Ljava/util/HashMap;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v4, v8, v7}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    invoke-direct {v2, v7, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    iget-object v7, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$jsonParam:Ljava/lang/String;

    if-eqz v7, :cond_1

    if-eq v7, v1, :cond_1

    invoke-virtual {v2, v7}, Ljava/io/OutputStreamWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    :cond_1
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->flush()V

    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V

    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v2

    const/16 v7, 0xc8

    if-ne v2, v7, :cond_5

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v7, v4, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    :goto_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    const-string v2, "post body = "

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->jsonString:Ljava/lang/String;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :try_start_3
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "code"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v5, "msg"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v0, :cond_4

    const-string v7, "data"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    iput v0, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    iput-object v5, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    iput-object v2, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;

    goto :goto_4

    :cond_4
    iput v0, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    iput-object v5, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->data:Ljava/util/HashMap;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_1
    :try_start_4
    iput v6, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    const-string v0, "JSON ERROR !"

    goto :goto_3

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "post Error = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v0

    iput v0, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iput-object v0, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    :goto_4
    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$listener:Lcom/xinyue/sdk/quick/XinyueHttpListener;

    invoke-interface {v0, v3}, Lcom/xinyue/sdk/quick/XinyueHttpListener;->OnResponse(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_5

    :catch_2
    move-exception v0

    const/4 v2, -0x1

    iput v2, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    iput-object v1, v3, Lcom/xinyue/sdk/quick/XinyueResponse;->jsonString:Ljava/lang/String;

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyueSDK$4;->val$listener:Lcom/xinyue/sdk/quick/XinyueHttpListener;

    invoke-interface {v0, v3}, Lcom/xinyue/sdk/quick/XinyueHttpListener;->OnResponse(Lcom/xinyue/sdk/quick/XinyueResponse;)V

    :goto_5
    return-void
.end method
