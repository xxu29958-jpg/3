.class final Lcom/quickjoy/lib/jkhttp/Connect$1;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quickjoy/lib/jkhttp/Connect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/quickjoy/lib/jkhttp/Connect;


# direct methods
.method constructor <init>(Lcom/quickjoy/lib/jkhttp/Connect;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$1;->a:Lcom/quickjoy/lib/jkhttp/Connect;

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .locals 0
    .param p1, "chain"    # [Ljava/security/cert/X509Certificate;
    .param p2, "authType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .prologue
    .line 168
    return-void
.end method

.method public final checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .locals 3
    .param p1, "chain"    # [Ljava/security/cert/X509Certificate;
    .param p2, "authType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .prologue
    .line 175
    if-nez p1, :cond_0

    .line 176
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 177
    const-string v2, "check Server X509Certificates is null."

    .line 176
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 179
    :cond_0
    array-length v1, p1

    if-gtz v1, :cond_1

    .line 180
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 181
    const-string v2, "check Server X509Certificates is empty."

    .line 180
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 183
    :cond_1
    array-length v2, p1

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v2, :cond_2

    .line 204
    return-void

    .line 183
    :cond_2
    aget-object v0, p1, v1

    .line 186
    .local v0, "cert":Ljava/security/cert/X509Certificate;
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->checkValidity()V

    .line 183
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public final getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .locals 1

    .prologue
    .line 208
    const/4 v0, 0x0

    return-object v0
.end method
