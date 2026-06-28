.class public final Lcom/xiaomi/gamecenter/channel/frs/c;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/io/File;Ljava/io/File;I)V
    .locals 7

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->b(Ljava/io/File;)Lcom/xiaomi/gamecenter/channel/st/b;

    move-result-object p0

    const v0, 0x7109871a

    if-eq p2, v0, :cond_2

    iget-object v1, p0, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/nio/ByteBuffer;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/util/Map;)Ljava/nio/ByteBuffer;

    move-result-object p2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/channel/st/b;->a:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/channel/st/b;->d:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iget-object p0, p0, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    sub-int/2addr p0, v5

    int-to-long v5, p0

    sub-long/2addr v3, v5

    invoke-static {v2, v3, v4}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/nio/ByteBuffer;J)V

    new-instance p0, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {p0, p1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr p1, v3

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr p1, v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr p1, v3

    int-to-long v3, p1

    const-wide/16 v5, 0x0

    invoke-virtual {p0, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v5

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p0, p1, v5, v0}, Ljava/io/RandomAccessFile;->write([BII)V

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    add-int/2addr v0, v5

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    invoke-virtual {p0, p1, v0, p2}, Ljava/io/RandomAccessFile;->write([BII)V

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Ljava/io/RandomAccessFile;->write([BII)V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Ljava/io/RandomAccessFile;->write([BII)V

    invoke-virtual {p0, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V

    return-void

    :cond_0
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No Block Id "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " in APK Signing Block"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    const-string p1, "No APK V2 Signature Scheme block in APK Signing Block"

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "deleteIdValueByteBufferMap , idValue cant be signature scheme idValue  is empty"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
