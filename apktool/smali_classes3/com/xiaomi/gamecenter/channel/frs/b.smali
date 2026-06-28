.class public Lcom/xiaomi/gamecenter/channel/frs/b;
.super Ljava/lang/Object;


# instance fields
.field private final a:I

.field private final b:Ljava/nio/ByteBuffer;

.field private final c:I


# direct methods
.method constructor <init>(ILjava/nio/ByteBuffer;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->a:I

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p1, v0, :cond_0

    iput-object p2, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    add-int/lit8 p1, p1, 0xc

    iput p1, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->c:I

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "ByteBuffer byte order must be little endian"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static a(Ljava/io/File;Z)V
    .locals 1

    const p1, 0x4d494859    # 2.11060112E8f

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/xiaomi/gamecenter/channel/frs/d;->a(Ljava/io/File;IZ)V

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->a:I

    return v0
.end method

.method public b()[B
    .locals 4

    iget-object v0, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    iget-object v2, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v3, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    add-int/2addr v1, v3

    invoke-static {v0, v2, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/channel/frs/b;->c:I

    return v0
.end method
