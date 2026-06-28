.class public final Lcom/xiaomi/gamecenter/channel/frs/d;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/io/File;ILjava/lang/String;Z)V
    .locals 2

    :try_start_0
    invoke-static {p2}, Lcom/xiaomi/gamecenter/channel/st/b;->a(Ljava/lang/String;)[B

    move-result-object p1

    array-length p2, p1

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const p1, 0x4d494859    # 2.11060112E8f

    invoke-static {p0, p1, p2, p3}, Lcom/xiaomi/gamecenter/channel/frs/d;->a(Ljava/io/File;ILjava/nio/ByteBuffer;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private static a(Ljava/io/File;ILjava/nio/ByteBuffer;Z)V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0, v0, p3}, Lcom/xiaomi/gamecenter/channel/frs/d;->a(Ljava/io/File;Ljava/util/Map;Z)V

    return-void
.end method

.method public static a(Ljava/io/File;IZ)V
    .locals 1

    new-instance p1, Lcom/xiaomi/gamecenter/channel/frs/f;

    const v0, 0x4d494859    # 2.11060112E8f

    invoke-direct {p1, v0}, Lcom/xiaomi/gamecenter/channel/frs/f;-><init>(I)V

    invoke-static {p0, p1, p2}, Lcom/xiaomi/gamecenter/channel/frs/d;->a(Ljava/io/File;Lcom/xiaomi/gamecenter/channel/frs/g;Z)V

    return-void
.end method

.method private static a(Ljava/io/File;Lcom/xiaomi/gamecenter/channel/frs/g;Z)V
    .locals 16

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    :try_start_2
    invoke-static {v4}, Lcom/xiaomi/gamecenter/channel/frs/a;->a(Ljava/nio/channels/FileChannel;)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Lcom/xiaomi/gamecenter/channel/frs/a;->a(Ljava/nio/channels/FileChannel;J)J

    move-result-wide v7

    invoke-static {v4, v7, v8}, Lcom/xiaomi/gamecenter/channel/frs/a;->b(Ljava/nio/channels/FileChannel;J)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-static {v9}, Lcom/xiaomi/gamecenter/channel/frs/a;->a(Ljava/nio/ByteBuffer;)Ljava/util/Map;

    move-result-object v0

    const v9, 0x42726577

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    if-eqz v12, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    move v12, v13

    :goto_0
    move-object/from16 v14, p1

    invoke-interface {v14, v0}, Lcom/xiaomi/gamecenter/channel/frs/g;->a(Ljava/util/Map;)Lcom/xiaomi/gamecenter/channel/frs/a;

    move-result-object v0

    if-eqz v12, :cond_3

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/channel/frs/a;->a()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move v14, v13

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/xiaomi/gamecenter/channel/frs/b;

    invoke-virtual {v15}, Lcom/xiaomi/gamecenter/channel/frs/b;->c()I

    move-result v15

    add-int/2addr v14, v15

    goto :goto_1

    :cond_1
    add-int/lit8 v14, v14, 0x20

    rem-int/lit16 v12, v14, 0x1000

    if-eqz v12, :cond_3

    rem-int/lit16 v14, v14, 0x1000

    rsub-int v12, v14, 0xff4

    if-gez v12, :cond_2

    rsub-int v12, v14, 0x1ff4

    :cond_2
    invoke-static {v12}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v12

    sget-object v14, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v12, v14}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v12

    new-instance v14, Lcom/xiaomi/gamecenter/channel/frs/b;

    invoke-direct {v14, v9, v12}, Lcom/xiaomi/gamecenter/channel/frs/b;-><init>(ILjava/nio/ByteBuffer;)V

    invoke-virtual {v0, v14}, Lcom/xiaomi/gamecenter/channel/frs/a;->a(Lcom/xiaomi/gamecenter/channel/frs/b;)V

    :cond_3
    const-wide/16 v14, 0x0

    cmp-long v9, v10, v14

    if-eqz v9, :cond_a

    cmp-long v9, v7, v14

    if-eqz v9, :cond_a

    invoke-virtual {v2, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    const/16 v9, 0x400

    if-eqz p2, :cond_6

    new-instance v12, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v3, v14}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    new-array v14, v9, [B

    :goto_2
    invoke-virtual {v2, v14}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v15

    if-lez v15, :cond_4

    invoke-virtual {v3, v14, v13, v15}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :cond_4
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    move-object v3, v1

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v1, v3

    goto :goto_3

    :catchall_1
    move-exception v0

    :goto_3
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    :cond_5
    throw v0

    :cond_6
    invoke-virtual {v4}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v14

    sub-long/2addr v14, v7

    long-to-int v3, v14

    new-array v3, v3, [B

    invoke-virtual {v2, v3}, Ljava/io/RandomAccessFile;->read([B)I

    move-object v12, v1

    :goto_4
    invoke-virtual {v4, v10, v11}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/channel/frs/a;->a(Ljava/io/DataOutput;)J

    move-result-wide v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-eqz p2, :cond_9

    :try_start_6
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v12}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :try_start_7
    new-array v0, v9, [B

    :goto_5
    invoke-virtual {v3, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_7

    invoke-virtual {v2, v0, v13, v1}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_5

    :cond_7
    :try_start_8
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v1, v3

    goto :goto_6

    :catchall_3
    move-exception v0

    :goto_6
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    :cond_8
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    throw v0

    :cond_9
    invoke-virtual {v2, v3}, Ljava/io/RandomAccessFile;->write([B)V

    :goto_7
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->setLength(J)V

    invoke-virtual {v4}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v0

    sub-long/2addr v0, v5

    const-wide/16 v5, 0x6

    sub-long/2addr v0, v5

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    add-long/2addr v14, v7

    const-wide/16 v5, 0x8

    add-long/2addr v14, v5

    sub-long/2addr v7, v10

    sub-long/2addr v14, v7

    long-to-int v1, v14

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :cond_a
    if-eqz v4, :cond_b

    invoke-virtual {v4}, Ljava/nio/channels/FileChannel;->close()V

    :cond_b
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_4
    move-exception v0

    move-object v1, v4

    goto :goto_8

    :catchall_5
    move-exception v0

    goto :goto_8

    :catchall_6
    move-exception v0

    move-object v2, v1

    :goto_8
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V

    :cond_c
    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    :cond_d
    throw v0
.end method

.method private static a(Ljava/io/File;Ljava/util/Map;Z)V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/channel/frs/e;

    invoke-direct {v0, p1}, Lcom/xiaomi/gamecenter/channel/frs/e;-><init>(Ljava/util/Map;)V

    invoke-static {p0, v0, p2}, Lcom/xiaomi/gamecenter/channel/frs/d;->a(Ljava/io/File;Lcom/xiaomi/gamecenter/channel/frs/g;Z)V

    return-void
.end method
