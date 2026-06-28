.class public Lcom/xiaomi/gamecenter/channel/st/d;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/nio/ByteBuffer;

.field private final b:J

.field private final c:J

.field private final d:J

.field private final e:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;JJJLjava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/channel/st/d;->a:Ljava/nio/ByteBuffer;

    iput-wide p2, p0, Lcom/xiaomi/gamecenter/channel/st/d;->b:J

    iput-wide p4, p0, Lcom/xiaomi/gamecenter/channel/st/d;->c:J

    iput-wide p6, p0, Lcom/xiaomi/gamecenter/channel/st/d;->d:J

    iput-object p8, p0, Lcom/xiaomi/gamecenter/channel/st/d;->e:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 26

    move-object/from16 v0, p0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    :cond_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v2, v1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/xiaomi/gamecenter/channel/st/qw/c;->a(Ljava/io/RandomAccessFile;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v2, v6, v7}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/io/RandomAccessFile;J)Z

    move-result v8

    if-nez v8, :cond_10

    invoke-static {v5}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->a(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    cmp-long v10, v8, v6

    if-gtz v10, :cond_f

    invoke-static {v5}, Lcom/xiaomi/gamecenter/channel/st/qw/e;->b(Ljava/nio/ByteBuffer;)J

    move-result-wide v10

    add-long/2addr v10, v8

    cmp-long v5, v10, v6

    if-nez v5, :cond_e

    const-wide/16 v10, 0x20

    cmp-long v5, v8, v10

    if-ltz v5, :cond_d

    const/16 v5, 0x18

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    sget-object v11, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v11

    int-to-long v11, v11

    sub-long v11, v8, v11

    invoke-virtual {v2, v11, v12}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v12

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v13

    invoke-virtual {v2, v11, v12, v13}, Ljava/io/RandomAccessFile;->readFully([BII)V

    const/16 v11, 0x8

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v11

    const-wide v13, 0x20676953204b5041L

    cmp-long v11, v11, v13

    if-nez v11, :cond_c

    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v12

    const-wide v14, 0x3234206b636f6c42L    # 7.465385175170059E-67

    cmp-long v12, v12, v14

    if-nez v12, :cond_c

    const/4 v12, 0x0

    invoke-virtual {v10, v12}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v13

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v10

    move-wide v15, v6

    move v7, v5

    int-to-long v5, v10

    cmp-long v5, v13, v5

    if-ltz v5, :cond_b

    const-wide/32 v5, 0x7ffffff7

    cmp-long v5, v13, v5

    if-gtz v5, :cond_b

    const-wide/16 v5, 0x8

    add-long/2addr v5, v13

    long-to-int v5, v5

    move-object v6, v3

    move-object v10, v4

    int-to-long v3, v5

    sub-long v3, v8, v3

    move-object/from16 v18, v6

    move/from16 v17, v7

    const-wide/16 v6, 0x0

    cmp-long v19, v3, v6

    if-ltz v19, :cond_a

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    move/from16 v19, v11

    sget-object v11, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v6

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    invoke-virtual {v2, v11, v6, v7}, Ljava/io/RandomAccessFile;->readFully([BII)V

    invoke-virtual {v5, v12}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v6

    cmp-long v11, v6, v13

    if-nez v11, :cond_9

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v3

    sub-long v6, v15, v8

    long-to-int v4, v6

    invoke-static {v2, v8, v9, v4}, Lcom/xiaomi/gamecenter/channel/st/d;->a(Ljava/io/RandomAccessFile;JI)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v4

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    long-to-int v5, v5

    const-wide/16 v6, 0x0

    invoke-static {v2, v6, v7, v5}, Lcom/xiaomi/gamecenter/channel/st/d;->a(Ljava/io/RandomAccessFile;JI)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/xiaomi/gamecenter/channel/st/c;

    move-result-object v2

    new-instance v5, Lcom/xiaomi/gamecenter/channel/st/b;

    invoke-direct {v5}, Lcom/xiaomi/gamecenter/channel/st/b;-><init>()V

    iput-object v2, v5, Lcom/xiaomi/gamecenter/channel/st/b;->a:Lcom/xiaomi/gamecenter/channel/st/c;

    iput-object v3, v5, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    iput-object v4, v5, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    iput-object v1, v5, Lcom/xiaomi/gamecenter/channel/st/b;->d:Lcom/xiaomi/gamecenter/channel/st/c;

    iget-object v1, v5, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/channel/st/d;->a(Ljava/nio/ByteBuffer;)Ljava/util/Map;

    move-result-object v1

    const v2, -0xfac9740

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const v2, 0x4d494859    # 2.11060112E8f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return-object v18

    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/channel/st/d;->a(Ljava/util/Map;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    iget-object v3, v5, Lcom/xiaomi/gamecenter/channel/st/b;->a:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    iget-object v4, v5, Lcom/xiaomi/gamecenter/channel/st/b;->b:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/channel/st/c;->a()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    int-to-long v6, v4

    iget-object v4, v5, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    iget-object v4, v5, Lcom/xiaomi/gamecenter/channel/st/b;->d:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    long-to-int v4, v13

    add-int/lit8 v4, v4, 0x10

    new-instance v11, Ljava/io/RandomAccessFile;

    invoke-direct {v11, v0, v10}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v13

    invoke-static/range {p1 .. p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v10

    move v15, v12

    move/from16 v16, v15

    move/from16 v18, v16

    move/from16 v19, v18

    move/from16 v20, v19

    move/from16 v21, v20

    move-wide/from16 v22, v13

    :goto_0
    int-to-long v12, v15

    cmp-long v14, v12, v22

    if-gez v14, :cond_7

    if-eqz v16, :cond_2

    if-nez v18, :cond_2

    invoke-virtual {v10, v2}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v11, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    add-long/2addr v12, v6

    long-to-int v15, v12

    const/16 v18, 0x1

    :cond_2
    if-eqz v20, :cond_3

    if-nez v19, :cond_3

    iget-object v12, v5, Lcom/xiaomi/gamecenter/channel/st/b;->c:Lcom/xiaomi/gamecenter/channel/st/c;

    invoke-virtual {v12}, Lcom/xiaomi/gamecenter/channel/st/c;->b()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    const/16 p0, 0x1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v14

    move-object/from16 v24, v1

    move-object/from16 v25, v2

    int-to-long v1, v14

    sub-long v1, v6, v1

    sub-long/2addr v12, v1

    long-to-int v1, v12

    int-to-byte v2, v1

    shr-int/lit8 v12, v1, 0x8

    int-to-byte v12, v12

    shr-int/lit8 v13, v1, 0x10

    int-to-byte v13, v13

    ushr-int/lit8 v1, v1, 0x18

    int-to-byte v1, v1

    const/4 v14, 0x4

    move/from16 v19, v1

    new-array v1, v14, [B

    aput-byte v2, v1, v21

    aput-byte v12, v1, p0

    const/4 v2, 0x2

    aput-byte v13, v1, v2

    const/4 v2, 0x3

    aput-byte v19, v1, v2

    invoke-virtual {v10, v1}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v11, v14}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    add-int/lit8 v15, v15, 0x4

    move/from16 v19, p0

    goto :goto_1

    :cond_3
    move-object/from16 v24, v1

    move-object/from16 v25, v2

    const/16 p0, 0x1

    :goto_1
    if-nez v16, :cond_4

    add-int/lit16 v1, v15, 0x2000

    if-le v1, v3, :cond_4

    sub-int v1, v3, v15

    move/from16 v16, p0

    :goto_2
    move/from16 v2, v21

    goto :goto_3

    :cond_4
    if-nez v20, :cond_5

    add-int/lit16 v1, v15, 0x2000

    if-le v1, v4, :cond_5

    sub-int v1, v4, v15

    move/from16 v20, p0

    goto :goto_2

    :cond_5
    int-to-long v1, v15

    sub-long v13, v22, v1

    const-wide/16 v1, 0x2000

    cmp-long v12, v13, v1

    if-lez v12, :cond_6

    move-wide v13, v1

    :cond_6
    long-to-int v1, v13

    goto :goto_2

    :goto_3
    invoke-virtual {v11, v0, v2, v1}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v1

    const/4 v12, -0x1

    if-eq v1, v12, :cond_7

    add-int/2addr v15, v1

    invoke-virtual {v10, v0, v2, v1}, Ljava/security/MessageDigest;->update([BII)V

    move/from16 v21, v2

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    goto/16 :goto_0

    :cond_7
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V

    invoke-virtual {v10}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/st/st/a;->a([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_8
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    const-string v1, "No APK V3 Signature Scheme block in APK Signing Block"

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "APK Signing Block sizes in header and footer do not match: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " vs "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "APK Signing Block offset out of range: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "APK Signing Block size out of range: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    const-string v1, "No APK Signing Block before ZIP Central Directory"

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "APK too small for APK Signing Block. ZIP Central Directory offset: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    const-string v1, "ZIP Central Directory is not immediately followed by End of Central Directory"

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    move-wide v15, v6

    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ZIP Central Directory offset out of range: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ". ZIP End of Central Directory offset: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide v2, v15

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    const-string v1, "ZIP64 APK not supported"

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0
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

.method private static a(Ljava/util/Map;)Ljava/nio/ByteBuffer;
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

.method private static a(Ljava/nio/ByteBuffer;)Ljava/util/Map;
    .locals 10

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v1, :cond_5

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
    new-instance v0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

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

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Insufficient data to read size of APK Signing Block entry #"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    new-instance p0, Lcom/xiaomi/gamecenter/channel/st/qw/d;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "not have Id-Value Pair in APK Signing Block entry #"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/channel/st/qw/d;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "ByteBuffer byte order must be little endian"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
