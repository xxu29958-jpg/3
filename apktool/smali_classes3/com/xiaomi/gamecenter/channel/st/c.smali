.class public Lcom/xiaomi/gamecenter/channel/st/c;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/lang/Object;

.field private final b:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/channel/st/c;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/channel/st/c;->b:Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/xiaomi/gamecenter/channel/st/c;
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-direct {v0, p0, p1}, Lcom/xiaomi/gamecenter/channel/st/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 25

    move-object/from16 v0, p0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    :cond_0
    invoke-static {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->b(Ljava/io/File;)Lcom/xiaomi/gamecenter/channel/st/b;

    move-result-object v1

    iget-object v2, v1, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/nio/ByteBuffer;)Ljava/util/Map;

    move-result-object v2

    const v4, 0x7109871a

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const v4, 0x4d494859    # 2.11060112E8f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    return-object v3

    :cond_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/util/Map;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    iget-object v4, v1, Lcom/xiaomi/gamecenter/channel/st/b;->a:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    iget-object v5, v1, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    int-to-long v5, v5

    iget-object v7, v1, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v7}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iget-object v9, v1, Lcom/xiaomi/gamecenter/channel/st/b;->d:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v9}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    long-to-int v9, v9

    add-int/lit8 v9, v9, 0x10

    new-instance v10, Ljava/io/RandomAccessFile;

    const-string v11, "r"

    invoke-direct {v10, v0, v11}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v11

    invoke-static/range {p1 .. p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v13

    move-wide/from16 v20, v5

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_0
    int-to-long v5, v15

    cmp-long v22, v5, v11

    if-gez v22, :cond_7

    const/16 v22, 0x1

    if-eqz v16, :cond_2

    if-nez v17, :cond_2

    invoke-virtual {v13, v3}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v10, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    add-long v5, v5, v20

    long-to-int v15, v5

    move/from16 v17, v22

    :cond_2
    if-eqz v19, :cond_3

    if-nez v18, :cond_3

    iget-object v5, v1, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/16 p0, 0x0

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v14

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    int-to-long v1, v14

    sub-long v1, v20, v1

    sub-long/2addr v5, v1

    long-to-int v1, v5

    int-to-byte v2, v1

    shr-int/lit8 v5, v1, 0x8

    int-to-byte v5, v5

    shr-int/lit8 v6, v1, 0x10

    int-to-byte v6, v6

    ushr-int/lit8 v1, v1, 0x18

    int-to-byte v1, v1

    const/4 v14, 0x4

    move/from16 v18, v1

    new-array v1, v14, [B

    aput-byte v2, v1, p0

    aput-byte v5, v1, v22

    const/4 v2, 0x2

    aput-byte v6, v1, v2

    const/4 v2, 0x3

    aput-byte v18, v1, v2

    invoke-virtual {v13, v1}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v10, v14}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    add-int/lit8 v15, v15, 0x4

    move/from16 v18, v22

    goto :goto_1

    :cond_3
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    const/16 p0, 0x0

    :goto_1
    if-nez v16, :cond_4

    add-int/lit16 v1, v15, 0x2000

    if-le v1, v4, :cond_4

    sub-int v1, v4, v15

    move/from16 v2, p0

    move/from16 v16, v22

    goto :goto_2

    :cond_4
    if-nez v19, :cond_5

    add-int/lit16 v1, v15, 0x2000

    if-le v1, v9, :cond_5

    sub-int v1, v9, v15

    move/from16 v2, p0

    move/from16 v19, v22

    goto :goto_2

    :cond_5
    int-to-long v1, v15

    sub-long v1, v11, v1

    const-wide/16 v5, 0x2000

    cmp-long v14, v1, v5

    if-lez v14, :cond_6

    move-wide v1, v5

    :cond_6
    long-to-int v1, v1

    move/from16 v2, p0

    :goto_2
    invoke-virtual {v10, v0, v2, v1}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v1

    const/4 v5, -0x1

    if-eq v1, v5, :cond_7

    add-int/2addr v15, v1

    invoke-virtual {v13, v0, v2, v1}, Ljava/security/MessageDigest;->update([BII)V

    move-object/from16 v1, v23

    move-object/from16 v2, v24

    goto/16 :goto_0

    :cond_7
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->close()V

    invoke-virtual {v13}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/st/st/a;->a([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_8
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    const-string v1, "No APK V2 Signature Scheme block in APK Signing Block"

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static a(Ljava/io/File;)Ljava/nio/ByteBuffer;
    .locals 4

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/io/RandomAccessFile;J)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {v1, v2, v3}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;J)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/io/RandomAccessFile;J)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    return-object p0

    :cond_1
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    const-string v0, "ZIP64 APK not supported"

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Ljava/io/RandomAccessFile;JI)Ljava/nio/ByteBuffer;
    .locals 1

    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p3, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p2

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Ljava/io/RandomAccessFile;->readFully([BII)V

    return-object p3
.end method

.method public static a(Ljava/util/Map;)Ljava/nio/ByteBuffer;
    .locals 7

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x18

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/lit8 v3, v3, 0xc

    int-to-long v3, v3

    add-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x8

    add-long/2addr v3, v1

    long-to-int v0, v3

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    add-int/lit8 v5, v5, 0x4

    int-to-long v5, v5

    invoke-virtual {v0, v5, v6}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v5

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    invoke-virtual {v0, v3, v5, v4}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    const-wide v1, 0x20676953204b5041L

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    const-wide v1, 0x3234206b636f6c42L    # 7.465385175170059E-67

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    if-gtz p0, :cond_2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object v0

    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "generateNewApkV2SchemeBlock error"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "getNewApkV2SchemeBlock , id value pair is empty"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Ljava/nio/ByteBuffer;)Ljava/util/Map;
    .locals 10

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    add-int/lit8 v0, v0, -0x18

    const/16 v1, 0x8

    invoke-static {p0, v1, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;II)Ljava/nio/ByteBuffer;

    move-result-object p0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-lt v3, v1, :cond_2

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v3

    const-wide/16 v5, 0x4

    cmp-long v5, v3, v5

    const-string v6, " size out of range: "

    const-string v7, "APK Signing Block entry #"

    if-ltz v5, :cond_1

    const-wide/32 v8, 0x7fffffff

    cmp-long v5, v3, v8

    if-gtz v5, :cond_1

    long-to-int v3, v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    if-gt v3, v5, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    add-int/lit8 v3, v3, -0x4

    invoke-static {p0, v3}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", available: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Insufficient data to read size of APK Signing Block entry #"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "not have Id-Value Pair in APK Signing Block entry #"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Ljava/io/File;Z)Z
    .locals 0

    :try_start_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/nio/ByteBuffer;)Ljava/util/Map;

    move-result-object p0

    const p1, 0x7109871a

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/xiaomi/gamecenter/channel/st/qw/b; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :catch_1
    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static b(Ljava/io/File;)Lcom/xiaomi/gamecenter/channel/st/b;
    .locals 6

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/io/RandomAccessFile;J)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {v1, v2, v3}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/nio/ByteBuffer;J)J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Lcom/xiaomi/gamecenter/channel/st/qw/a;->a(Ljava/io/RandomAccessFile;J)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v1

    sub-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v0, v4, v5, v2}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/io/RandomAccessFile;JI)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v2

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    long-to-int v3, v3

    const-wide/16 v4, 0x0

    invoke-static {v0, v4, v5, v3}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/io/RandomAccessFile;JI)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v0

    new-instance v3, Lcom/xiaomi/gamecenter/channel/st/b;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/channel/st/b;-><init>()V

    iput-object v0, v3, Lcom/xiaomi/gamecenter/channel/st/b;->a:Lcom/xiaomi/gamecenter/channel/st/c;

    iput-object v1, v3, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    iput-object v2, v3, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    iput-object p0, v3, Lcom/xiaomi/gamecenter/channel/st/b;->d:Lcom/xiaomi/gamecenter/channel/st/c;

    return-object v3

    :cond_0
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/b;

    const-string v0, "ZIP64 APK not supported"

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/b;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/channel/st/c;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public b()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/channel/st/c;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    check-cast p1, Lcom/xiaomi/gamecenter/channel/st/c;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/channel/st/c;->a:Ljava/lang/Object;

    if-nez v2, :cond_3

    iget-object v2, p1, Lcom/xiaomi/gamecenter/channel/st/c;->a:Ljava/lang/Object;

    if-eqz v2, :cond_4

    return v1

    :cond_3
    iget-object v3, p1, Lcom/xiaomi/gamecenter/channel/st/c;->a:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    iget-object v2, p0, Lcom/xiaomi/gamecenter/channel/st/c;->b:Ljava/lang/Object;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/channel/st/c;->b:Ljava/lang/Object;

    if-nez v2, :cond_5

    if-eqz p1, :cond_6

    return v1

    :cond_5
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/xiaomi/gamecenter/channel/st/c;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/xiaomi/gamecenter/channel/st/c;->b:Ljava/lang/Object;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "first = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/channel/st/c;->a:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " , second = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/channel/st/c;->b:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
