.class final Lcom/quickjoy/lib/jkhttp/Connect$2;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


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

.field private final synthetic b:Ljava/net/URL;


# direct methods
.method constructor <init>(Lcom/quickjoy/lib/jkhttp/Connect;Ljava/net/URL;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/quickjoy/lib/jkhttp/Connect$2;->a:Lcom/quickjoy/lib/jkhttp/Connect;

    iput-object p2, p0, Lcom/quickjoy/lib/jkhttp/Connect$2;->b:Ljava/net/URL;

    .line 220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 3
    .param p1, "hostname"    # Ljava/lang/String;
    .param p2, "session"    # Ljavax/net/ssl/SSLSession;

    .prologue
    .line 224
    invoke-static {}, Ljavax/net/ssl/HttpsURLConnection;->getDefaultHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v0

    .line 225
    .local v0, "hv":Ljavax/net/ssl/HostnameVerifier;
    iget-object v2, p0, Lcom/quickjoy/lib/jkhttp/Connect$2;->b:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p2}, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 227
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 228
    .local v1, "result":Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    return v2
.end method
