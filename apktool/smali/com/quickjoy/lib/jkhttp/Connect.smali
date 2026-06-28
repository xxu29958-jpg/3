.class public Lcom/quickjoy/lib/jkhttp/Connect;
.super Ljava/lang/Object;
.source "Connect.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quickjoy/lib/jkhttp/Connect$Builder;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Lcom/quickjoy/lib/jkhttp/Parameter;

.field private d:Z

.field private e:I

.field private f:I

.field private g:I

.field private h:Ljava/io/InputStream;

.field private i:[B

.field private j:Lcom/quickjoy/lib/jkhttp/Headers;

.field private k:Lcom/quickjoy/lib/jkhttp/Headers;


# direct methods
.method constructor <init>(Lcom/quickjoy/lib/jkhttp/Connect$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/quickjoy/lib/jkhttp/Connect$Builder;

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->a:Ljava/lang/String;

    .line 42
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->b:Ljava/lang/String;

    .line 43
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    .line 44
    iget v0, p1, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->d:I

    iput v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->e:I

    .line 45
    iget v0, p1, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->e:I

    iput v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->f:I

    .line 46
    iget-boolean v0, p1, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->f:Z

    iput-boolean v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->d:Z

    .line 47
    iget-object v0, p1, Lcom/quickjoy/lib/jkhttp/Connect$Builder;->g:Lcom/quickjoy/lib/jkhttp/Headers;

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 48
    return-void
.end method

.method private a()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 71
    const/4 v7, 0x0

    .line 72
    .local v7, "urlConn":Ljava/net/HttpURLConnection;
    const/4 v6, 0x0

    .line 75
    .local v6, "postStream":Ljava/io/OutputStream;
    :try_start_0
    new-instance v3, Ljava/net/URL;

    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->a:Ljava/lang/String;

    invoke-direct {v3, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 76
    .local v3, "mUrl":Ljava/net/URL;
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v8

    move-object v0, v8

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v7, v0

    .line 79
    iget v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->e:I

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 80
    iget v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->f:I

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 83
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    if-eqz v8, :cond_0

    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v8}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderMaps()Ljava/util/HashMap;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 84
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v8}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderMaps()Ljava/util/HashMap;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_5

    .line 90
    :cond_0
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->b:Ljava/lang/String;

    const-string v9, "POST"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 91
    const-string v8, "POST"

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 92
    const-string v8, "Content-Type"

    .line 93
    const-string v9, "application/x-www-form-urlencoded"

    .line 92
    invoke-virtual {v7, v8, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 95
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 96
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 98
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    if-eqz v8, :cond_1

    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    iget-object v8, v8, Lcom/quickjoy/lib/jkhttp/Parameter;->a:Ljava/util/HashMap;

    if-eqz v8, :cond_1

    .line 99
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    iget-object v8, v8, Lcom/quickjoy/lib/jkhttp/Parameter;->a:Ljava/util/HashMap;

    invoke-virtual {v8}, Ljava/util/HashMap;->size()I

    move-result v8

    if-lez v8, :cond_1

    .line 100
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    invoke-virtual {v8}, Lcom/quickjoy/lib/jkhttp/Parameter;->toString()Ljava/lang/String;

    move-result-object v5

    .line 101
    .local v5, "postParam":Ljava/lang/String;
    const-string v8, "UTF-8"

    invoke-virtual {v5, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 102
    .local v1, "bytes":[B
    const-string v8, "Content-Length"

    .line 103
    array-length v9, v1

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    .line 102
    invoke-virtual {v7, v8, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    .line 106
    invoke-virtual {v6, v1}, Ljava/io/OutputStream;->write([B)V

    .line 107
    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    .line 117
    .end local v1    # "bytes":[B
    .end local v5    # "postParam":Ljava/lang/String;
    :cond_1
    :goto_1
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    iput v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->g:I

    .line 118
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    iput-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    .line 119
    new-instance v8, Lcom/quickjoy/lib/jkhttp/Headers$Builder;

    invoke-direct {v8}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;-><init>()V

    .line 120
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v9

    .line 119
    invoke-virtual {v8, v9}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;->header(Ljava/util/Map;)Lcom/quickjoy/lib/jkhttp/Headers$Builder;

    move-result-object v8

    .line 120
    invoke-virtual {v8}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;->build()Lcom/quickjoy/lib/jkhttp/Headers;

    move-result-object v8

    .line 119
    iput-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->k:Lcom/quickjoy/lib/jkhttp/Headers;

    .line 122
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    if-eqz v8, :cond_2

    .line 123
    const-string v8, "gzip"

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 124
    new-instance v8, Ljava/util/zip/GZIPInputStream;

    iget-object v9, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-direct {v8, v9}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    .line 128
    :cond_2
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-static {v8}, Lcom/quickjoy/lib/jkhttp/InputStreamUtils;->InputStreamToByte(Ljava/io/InputStream;)[B

    move-result-object v8

    .line 127
    iput-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->i:[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    :try_start_1
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 140
    :goto_2
    if-eqz v6, :cond_3

    .line 141
    :try_start_2
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    .line 146
    :cond_3
    :goto_3
    :try_start_3
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    if-eqz v8, :cond_4

    .line 147
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5

    .line 152
    :cond_4
    :goto_4
    return-void

    .line 84
    :cond_5
    :try_start_4
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 86
    .local v4, "name":Ljava/lang/String;
    iget-object v9, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v9, v4}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 85
    invoke-virtual {v7, v4, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_0

    .line 130
    .end local v3    # "mUrl":Ljava/net/URL;
    .end local v4    # "name":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 131
    .local v2, "e":Ljava/lang/Exception;
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 133
    .end local v2    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v8

    .line 135
    :try_start_6
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 140
    :goto_5
    if-eqz v6, :cond_6

    .line 141
    :try_start_7
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    .line 146
    :cond_6
    :goto_6
    :try_start_8
    iget-object v9, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    if-eqz v9, :cond_7

    .line 147
    iget-object v9, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    .line 151
    :cond_7
    :goto_7
    throw v8

    .line 110
    .restart local v3    # "mUrl":Ljava/net/URL;
    :cond_8
    :try_start_9
    iget-object v8, p0, Lcom/quickjoy/lib/jkhttp/Connect;->b:Ljava/lang/String;

    const-string v9, "GET"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 111
    const-string v8, "GET"

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 113
    :cond_9
    new-instance v8, Ljava/lang/IllegalArgumentException;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "unsupported http method:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    iget-object v10, p0, Lcom/quickjoy/lib/jkhttp/Connect;->b:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 113
    invoke-direct {v8, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v8
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .end local v3    # "mUrl":Ljava/net/URL;
    :catch_1
    move-exception v9

    goto :goto_5

    :catch_2
    move-exception v9

    goto :goto_6

    .restart local v3    # "mUrl":Ljava/net/URL;
    :catch_3
    move-exception v8

    goto :goto_2

    :catch_4
    move-exception v8

    goto :goto_3

    :catch_5
    move-exception v8

    goto :goto_4

    .end local v3    # "mUrl":Ljava/net/URL;
    :catch_6
    move-exception v9

    goto :goto_7
.end method


# virtual methods
.method public doConnect()Lcom/quickjoy/lib/jkhttp/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 56
    iget-boolean v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->d:Z

    if-eqz v0, :cond_a

    .line 57
    const/4 v0, 0x1

    :try_start_0
    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    const/4 v1, 0x0

    new-instance v3, Lcom/quickjoy/lib/jkhttp/Connect$1;

    invoke-direct {v3, p0}, Lcom/quickjoy/lib/jkhttp/Connect$1;-><init>(Lcom/quickjoy/lib/jkhttp/Connect;)V

    aput-object v3, v0, v1

    const-string v1, "SSL"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v0, v4}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    new-instance v3, Ljava/net/URL;

    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->a:Ljava/lang/String;

    invoke-direct {v3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    sget-object v1, Lorg/apache/http/conn/ssl/SSLSocketFactory;->STRICT_HOSTNAME_VERIFIER:Lorg/apache/http/conn/ssl/X509HostnameVerifier;

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    new-instance v1, Lcom/quickjoy/lib/jkhttp/Connect$2;

    invoke-direct {v1, p0, v3}, Lcom/quickjoy/lib/jkhttp/Connect$2;-><init>(Lcom/quickjoy/lib/jkhttp/Connect;Ljava/net/URL;)V

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    iget v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->e:I

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    iget v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->f:I

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderMaps()Ljava/util/HashMap;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderMaps()Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5

    :cond_0
    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->b:Ljava/lang/String;

    const-string v3, "POST"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "POST"

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v1, "Content-Type"

    const-string v3, "application/x-www-form-urlencoded"

    invoke-virtual {v0, v1, v3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    iget-object v1, v1, Lcom/quickjoy/lib/jkhttp/Parameter;->a:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->c:Lcom/quickjoy/lib/jkhttp/Parameter;

    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Parameter;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v3, "Content-Length"

    array-length v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v2

    :try_start_2
    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v1

    iput v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->g:I

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    new-instance v1, Lcom/quickjoy/lib/jkhttp/Headers$Builder;

    invoke-direct {v1}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;-><init>()V

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;->header(Ljava/util/Map;)Lcom/quickjoy/lib/jkhttp/Headers$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Headers$Builder;->build()Lcom/quickjoy/lib/jkhttp/Headers;

    move-result-object v1

    iput-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->k:Lcom/quickjoy/lib/jkhttp/Headers;

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    if-eqz v1, :cond_2

    const-string v1, "gzip"

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/util/zip/GZIPInputStream;

    iget-object v3, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-direct {v1, v3}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    :cond_2
    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-static {v1}, Lcom/quickjoy/lib/jkhttp/InputStreamUtils;->InputStreamToByte(Ljava/io/InputStream;)[B

    move-result-object v1

    iput-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->i:[B
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_8
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :goto_2
    if-eqz v2, :cond_3

    :try_start_4
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    :cond_3
    :goto_3
    :try_start_5
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 62
    :cond_4
    :goto_4
    new-instance v0, Lcom/quickjoy/lib/jkhttp/Response$Builder;

    invoke-direct {v0}, Lcom/quickjoy/lib/jkhttp/Response$Builder;-><init>()V

    iget v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->g:I

    invoke-virtual {v0, v1}, Lcom/quickjoy/lib/jkhttp/Response$Builder;->code(I)Lcom/quickjoy/lib/jkhttp/Response$Builder;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->i:[B

    invoke-virtual {v0, v1}, Lcom/quickjoy/lib/jkhttp/Response$Builder;->responseStream([B)Lcom/quickjoy/lib/jkhttp/Response$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->k:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v0, v1}, Lcom/quickjoy/lib/jkhttp/Response$Builder;->header(Lcom/quickjoy/lib/jkhttp/Headers;)Lcom/quickjoy/lib/jkhttp/Response$Builder;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Lcom/quickjoy/lib/jkhttp/Response$Builder;->build()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v0

    .line 62
    return-object v0

    .line 57
    :cond_5
    :try_start_6
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v4, p0, Lcom/quickjoy/lib/jkhttp/Connect;->j:Lcom/quickjoy/lib/jkhttp/Headers;

    invoke-virtual {v4, v1}, Lcom/quickjoy/lib/jkhttp/Headers;->getHeaderValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto/16 :goto_0

    :catch_0
    move-exception v1

    move-object v5, v1

    move-object v1, v2

    move-object v2, v0

    move-object v0, v5

    :goto_5
    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :catchall_0
    move-exception v0

    move-object v5, v1

    move-object v1, v2

    move-object v2, v5

    :goto_6
    :try_start_8
    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    :goto_7
    if-eqz v2, :cond_6

    :try_start_9
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    :cond_6
    :goto_8
    :try_start_a
    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->h:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    :cond_7
    :goto_9
    throw v0

    :cond_8
    :try_start_b
    iget-object v1, p0, Lcom/quickjoy/lib/jkhttp/Connect;->b:Ljava/lang/String;

    const-string v3, "GET"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v1, "GET"

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    goto/16 :goto_1

    :catchall_1
    move-exception v1

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_6

    :cond_9
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "unsupported http method:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/quickjoy/lib/jkhttp/Connect;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 60
    :cond_a
    invoke-direct {p0}, Lcom/quickjoy/lib/jkhttp/Connect;->a()V

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_7

    :catch_2
    move-exception v1

    goto :goto_8

    :catch_3
    move-exception v0

    goto/16 :goto_2

    :catch_4
    move-exception v0

    goto/16 :goto_3

    :catch_5
    move-exception v0

    goto/16 :goto_4

    :catch_6
    move-exception v1

    goto :goto_9

    .line 57
    :catchall_2
    move-exception v0

    move-object v1, v2

    goto :goto_6

    :catch_7
    move-exception v0

    move-object v1, v2

    goto :goto_5

    :catch_8
    move-exception v1

    move-object v5, v1

    move-object v1, v2

    move-object v2, v0

    move-object v0, v5

    goto :goto_5
.end method
