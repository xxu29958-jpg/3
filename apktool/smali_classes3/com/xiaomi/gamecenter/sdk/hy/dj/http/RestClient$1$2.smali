.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->a:Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x305

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->a:Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    const-string v1, "request error "

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result v0

    const/16 v3, 0xc8

    if-ne v0, v3, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;

    new-instance v1, Ljava/lang/String;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->a:Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->a()[B

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;->a(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->a:Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->a:Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;->b(Ljava/lang/String;)V

    :goto_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1$2;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient$1;->b:Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RequestListener;->b()V

    return-void
.end method
