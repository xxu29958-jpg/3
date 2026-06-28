.class public final Lcom/xiaomi/gamecenter/channel/st/qw/c;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/c;
    .locals 1

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    const-string v0, "Not an APK file: ZIP End of Central Directory record not found"

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/xiaomi/gamecenter/channel/st/qw/d; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {v1}, Lcom/xiaomi/gamecenter/channel/st/qw/c;->b(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/d;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Lcom/xiaomi/gamecenter/channel/st/qw/d; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v1

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_5
    .catch Lcom/xiaomi/gamecenter/channel/st/qw/d; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    return v0
.end method

.method private static b(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/d;
    .locals 18

    move-object/from16 v0, p0

    :try_start_0
    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-static {v0, v9, v10}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/io/RandomAccessFile;J)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v11, v9, v10}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;J)J

    move-result-wide v7

    invoke-static {v0, v7, v8}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/io/RandomAccessFile;J)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v1}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    add-int/lit8 v0, v0, -0x18

    const/16 v2, 0x8

    invoke-static {v1, v2, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;II)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    const v4, -0xfac9740

    if-eqz v3, :cond_4

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-lt v3, v2, :cond_3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v12
    :try_end_0
    .catch Lcom/xiaomi/gamecenter/channel/st/qw/b; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v14, 0x4

    cmp-long v3, v12, v14

    const-string v14, " size out of range: "

    const-string v15, "APK Signing Block entry #"

    if-ltz v3, :cond_2

    const-wide/32 v16, 0x7fffffff

    cmp-long v3, v12, v16

    if-gtz v3, :cond_2

    long-to-int v3, v12

    :try_start_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v12

    add-int/2addr v12, v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v13

    if-gt v3, v13, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v13

    if-ne v13, v4, :cond_0

    add-int/lit8 v3, v3, -0x4

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v4

    new-instance v3, Lcom/xiaomi/gamecenter/channel/st/d;

    invoke-direct/range {v3 .. v11}, Lcom/xiaomi/gamecenter/channel/st/d;-><init>(Ljava/nio/ByteBuffer;JJJLjava/nio/ByteBuffer;)V

    return-object v3

    :cond_0
    invoke-virtual {v0, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_1
    new-instance v2, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", available: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_2
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Insufficient data to read size of APK Signing Block entry #"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No block with ID "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " in APK Signing Block."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    const-string v1, "ZIP64 APK not supported"

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    const-string v1, "Not an APK file: ZIP End of Central Directory record not found"

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Lcom/xiaomi/gamecenter/channel/st/qw/b; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
