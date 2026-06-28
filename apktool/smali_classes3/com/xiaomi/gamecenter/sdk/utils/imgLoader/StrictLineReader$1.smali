.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;
.super Ljava/io/ByteArrayOutputStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;I)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;

    invoke-direct {p0, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x84c

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->count:I

    if-lez v1, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->buf:[B

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->count:I

    add-int/lit8 v3, v3, -0x1

    aget-byte v1, v1, v3

    const/16 v3, 0xd

    if-ne v1, v3, :cond_1

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->count:I

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->count:I

    :goto_0
    :try_start_0
    new-instance v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->buf:[B

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v0, v1, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method
