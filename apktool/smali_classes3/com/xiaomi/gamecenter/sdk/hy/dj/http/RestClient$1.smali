.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->a(Ljava/lang/String;Ljava/util/Map;Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/util/Map;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;

.field final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/util/Map;Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->a:Ljava/util/Map;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x303

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->a:Ljava/util/Map;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v3, v1

    :goto_0
    if-nez v3, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->b()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$1;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->c:Ljava/lang/String;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    invoke-static {v4, v5, v3, v1, v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-result-object v1

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;-><init>()V

    invoke-virtual {v3, v1, v0}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;->a(Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->b()Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;

    invoke-direct {v3, p0, v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
