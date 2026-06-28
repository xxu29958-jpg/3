.class public final Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field a:Ljava/lang/String;

.field b:[B

.field c:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

.field d:Ljava/lang/String;

.field e:Z

.field private f:I

.field private g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;[BLcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;Ljava/lang/String;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x4e20

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->f:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->g:Ljava/util/Map;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->c:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    if-eqz p2, :cond_2

    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const-string p4, "application/x-www-form-urlencoded"

    :cond_1
    array-length p1, p2

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->b:[B

    array-length p3, p1

    const/4 v0, 0x0

    invoke-static {p2, v0, p1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->c:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->GET:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    if-ne p1, p2, :cond_2

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->c:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    :cond_2
    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->d:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->e:Z

    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;
    .locals 9

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p4}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x5

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object p2, v2, v5

    const/4 v6, 0x3

    aput-object p3, v2, v6

    const/4 v7, 0x4

    aput-object v0, v2, v7

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v1, v1, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v1, v3

    const-class v3, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    aput-object v3, v1, v0

    const-class v0, [B

    aput-object v0, v1, v5

    aput-object v8, v1, v6

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v1, v7

    const-class v8, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x438

    move-object v7, v1

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    return-object p0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    if-ne p1, v0, :cond_1

    if-nez p2, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    if-ne p1, v0, :cond_2

    if-nez p3, :cond_2

    const-string p3, "application/x-www-form-urlencoded"

    :cond_2
    move-object v4, p3

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-object v1, p0

    move-object v3, p1

    move-object v2, p2

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;-><init>(Ljava/lang/String;[BLcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;Ljava/lang/String;Z)V

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->f:I

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x439

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->g:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method

.method public b()[B
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->b:[B

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->d:Ljava/lang/String;

    return-object v0
.end method

.method public d()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->f:I

    return v0
.end method

.method public e()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->g:Ljava/util/Map;

    return-object v0
.end method
