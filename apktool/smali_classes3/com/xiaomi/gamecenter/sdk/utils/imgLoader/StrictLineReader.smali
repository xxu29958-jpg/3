.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final a:B = 0xdt

.field private static final b:B = 0xat

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private final c:Ljava/io/InputStream;

.field private final d:Ljava/nio/charset/Charset;

.field private e:[B

.field private f:I

.field private g:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;ILjava/nio/charset/Charset;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_2

    if-eqz p3, :cond_2

    if-ltz p2, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v0}, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->c:Ljava/io/InputStream;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->d:Ljava/nio/charset/Charset;

    new-array p1, p2, [B

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unsupported encoding"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "capacity <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    const/4 p1, 0x0

    throw p1
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    .locals 1

    const/16 v0, 0x2000

    invoke-direct {p0, p1, v0, p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;-><init>(Ljava/io/InputStream;ILjava/nio/charset/Charset;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;)Ljava/nio/charset/Charset;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->d:Ljava/nio/charset/Charset;

    return-object p0
.end method

.method private c()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x84b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->c:Ljava/io/InputStream;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    array-length v4, v3

    invoke-virtual {v1, v3, v0, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    return-void

    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x84a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->c:Ljava/io/InputStream;

    monitor-enter v1

    :try_start_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    if-eqz v0, :cond_8

    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    if-lt v0, v3, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->c()V

    :cond_1
    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    :goto_0
    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    const/16 v4, 0xa

    if-eq v0, v3, :cond_4

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    aget-byte v5, v3, v0

    if-ne v5, v4, :cond_3

    iget v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    if-eq v0, v4, :cond_2

    add-int/lit8 v4, v0, -0x1

    aget-byte v3, v3, v4

    const/16 v5, 0xd

    if-ne v3, v5, :cond_2

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    new-instance v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    iget v6, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    sub-int/2addr v4, v6

    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->d:Ljava/nio/charset/Charset;

    invoke-virtual {v7}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v5, v6, v4, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    monitor-exit v1

    return-object v3

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    sub-int/2addr v3, v5

    add-int/lit8 v3, v3, 0x50

    invoke-direct {v0, p0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader$1;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;I)V

    :cond_5
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    iget v6, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    sub-int/2addr v6, v5

    invoke-virtual {v0, v3, v5, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/4 v3, -0x1

    iput v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->c()V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    :goto_2
    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    if-eq v3, v5, :cond_5

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    aget-byte v6, v5, v3

    if-ne v6, v4, :cond_7

    iget v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    if-eq v3, v4, :cond_6

    sub-int v6, v3, v4

    invoke-virtual {v0, v5, v4, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    :cond_6
    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->f:I

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v0

    monitor-exit v1

    return-object v0

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v3, "LineReader is closed"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public b()Z
    .locals 2

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->g:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public close()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x849

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->c:Ljava/io/InputStream;

    monitor-enter v1

    :try_start_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->e:[B

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->c:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
