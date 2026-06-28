.class public Lcom/netease/mobsec/xt/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String;

.field public static final b:Ljava/lang/String;

.field public static final c:Ljava/lang/String;

.field public static final d:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    const-string v1, "\u034f\u0301\u0283\u030e\u035d\u025b"

    invoke-static {v0, v1}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/netease/mobsec/xt/b;->a:Ljava/lang/String;

    const/4 v0, 0x4

    new-array v1, v0, [C

    fill-array-data v1, :array_1

    const-string v2, "\u031e\u0318\u02fe\u02d1\u0283\u035e"

    invoke-static {v1, v2}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/netease/mobsec/xt/b;->b:Ljava/lang/String;

    new-array v1, v0, [C

    fill-array-data v1, :array_2

    const-string v2, "\u02a3\u02b7\u0300\u02c5\u0287\u025e"

    invoke-static {v1, v2}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/netease/mobsec/xt/b;->c:Ljava/lang/String;

    new-array v0, v0, [C

    fill-array-data v0, :array_3

    const-string v1, "\u0312\u0295\u02b3\u026b\u033e\u02c8"

    invoke-static {v0, v1}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/netease/mobsec/xt/b;->d:Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 2
        0x6s
        0x10s
    .end array-data

    :array_1
    .array-data 2
        0x2cs
        0x31s
        0x17s
        0xbes
    .end array-data

    :array_2
    .array-data 2
        0xa1s
        0xfbs
        0x9s
        0x7es
    .end array-data

    :array_3
    .array-data 2
        0xafs
        0xbfs
        0xaes
        0xe5s
    .end array-data
.end method

.method public static a([CLjava/lang/String;)Ljava/lang/String;
    .locals 5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-char v2, p0, v1

    const/16 v3, 0xff

    if-le v2, v3, :cond_0

    rem-int v4, v1, v0

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    and-int/2addr v3, v4

    xor-int/2addr v2, v3

    const v3, 0xffff

    and-int/2addr v2, v3

    int-to-char v2, v2

    aput-char v2, p0, v1

    goto :goto_1

    :cond_0
    shr-int/lit8 v4, v2, 0x1

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v2, v4

    and-int/2addr v2, v3

    add-int/2addr v2, v1

    and-int/2addr v2, v3

    xor-int/2addr v2, v1

    and-int/2addr v2, v3

    add-int/lit16 v2, v2, 0xaa

    and-int/2addr v2, v3

    shr-int/lit8 v4, v2, 0x1

    and-int/2addr v4, v3

    shl-int/lit8 v2, v2, 0x7

    and-int/2addr v2, v3

    xor-int/2addr v2, v4

    and-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x56

    and-int/2addr v2, v3

    shr-int/lit8 v4, v2, 0x3

    and-int/2addr v4, v3

    shl-int/lit8 v2, v2, 0x5

    and-int/2addr v2, v3

    or-int/2addr v2, v4

    and-int/2addr v2, v3

    rem-int v4, v1, v0

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    xor-int/2addr v2, v4

    and-int/2addr v2, v3

    and-int/2addr v2, v3

    int-to-char v2, v2

    aput-char v2, p0, v1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method

.method public static a()Z
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    const/16 v5, 0xf

    new-array v5, v5, [C

    fill-array-data v5, :array_0

    const-string v6, "\u0374\u031f\u0322\u0364\u029c\u033c"

    invoke-static {v5, v6}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    const/16 v3, 0x10

    new-array v4, v3, [C

    fill-array-data v4, :array_1

    const-string v5, "\u0324\u02a3\u02c7\u0262\u02de\u02bf"

    invoke-static {v4, v5}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    new-array v3, v3, [C

    fill-array-data v3, :array_2

    const-string v4, "\u02ec\u02ec\u0345\u034e\u033b\u02fb"

    invoke-static {v3, v4}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const/16 v3, 0xd

    new-array v3, v3, [C

    fill-array-data v3, :array_3

    const-string v4, "\u02db\u02fa\u0291\u0365\u0382\u029e"

    invoke-static {v3, v4}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    :cond_2
    :goto_0
    const/4 v1, 0x1

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v0, v2

    goto :goto_1

    :catch_0
    move-object v0, v2

    goto :goto_2

    :catchall_1
    move-exception v1

    :goto_1
    if-eqz v0, :cond_3

    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_3
    throw v1

    :catch_2
    :goto_2
    if-nez v0, :cond_4

    goto :goto_4

    :cond_4
    move-object v2, v0

    :cond_5
    :goto_3
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :goto_4
    return v1

    nop

    :array_0
    .array-data 2
        0x6ds
        0xefs
        0x6s
        0x5bs
        0x0s
        0x62s
        0xdes
        0x51s
        0xcfs
        0x44s
        0x5as
        0x22s
        0xa6s
        0xcfs
        0x16s
    .end array-data

    nop

    :array_1
    .array-data 2
        0x67s
        0xfbs
        0xdbs
        0xfds
        0x23s
        0x73s
        0x5fs
        0xe3s
        0xbbs
        0x4s
        0xd9s
        0x93s
        0xffs
        0x93s
        0x6as
        0x9bs
    .end array-data

    :array_2
    .array-data 2
        0x7cs
        0x14s
        0x8bs
        0x87s
        0xa7s
        0xebs
        0x64s
        0xcs
        0x8bs
        0x87s
        0x45s
        0x6as
        0xd7s
        0x2cs
        0xb8s
        0x18s
    .end array-data

    :array_3
    .array-data 2
        0xa2s
        0x15s
        0x21s
        0x5bs
        0xabs
        0x5es
        0x4as
        0x8as
        0x61s
        0x4s
        0x22s
        0xf6s
        0x2s
    .end array-data
.end method

.method public static b()Z
    .locals 10

    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-nez v1, :cond_0

    new-array v1, v2, [C

    fill-array-data v1, :array_0

    const-string v4, "\u026f\u0280\u0308\u0370\u0271\u02d8"

    invoke-static {v1, v4}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v3

    :cond_0
    sget-object v0, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    new-array v1, v2, [C

    fill-array-data v1, :array_1

    const-string v4, "\u0369\u02a5\u0320\u0280\u0381\u02d5"

    invoke-static {v1, v4}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v3

    :cond_1
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_3

    aget-object v6, v0, v5

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    new-array v7, v2, [C

    fill-array-data v7, :array_2

    const-string v8, "\u033d\u02e8\u0309\u0296\u0368\u0321"

    invoke-static {v7, v8}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    return v3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const/16 v5, 0x12

    new-array v6, v5, [C

    fill-array-data v6, :array_3

    const-string v7, "\u0373\u0378\u02ee\u0286\u033c\u02b0"

    invoke-static {v6, v7}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v7, v3, [C

    const/16 v8, 0xf2

    aput-char v8, v7, v4

    const-string v8, "\u0315\u02d2\u033e\u0268\u02cb\u02cf"

    invoke-static {v7, v8}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v6, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_4
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    new-array v6, v5, [C

    fill-array-data v6, :array_4

    const-string v7, "\u02d6\u02c0\u02de\u02ca\u02d0\u029c"

    invoke-static {v6, v7}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    new-array v2, v2, [C

    fill-array-data v2, :array_5

    const-string v5, "\u02bc\u02db\u0358\u02e5\u0357\u034f"

    invoke-static {v2, v5}, Lcom/netease/mobsec/xt/b;->a([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_7

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v9, v1

    move-object v1, v0

    move-object v0, v9

    goto :goto_1

    :catch_0
    move-object v0, v1

    goto :goto_2

    :catchall_1
    move-exception v1

    :goto_1
    if-eqz v0, :cond_5

    :try_start_2
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_5
    throw v1

    :catch_2
    :goto_2
    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    move-object v1, v0

    :cond_7
    move v3, v4

    :goto_3
    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    move v4, v3

    :goto_4
    return v4

    :array_0
    .array-data 2
        0xe4s
        0x19s
        0xc9s
    .end array-data

    nop

    :array_1
    .array-data 2
        0x26s
        0xb5s
        0xbcs
    .end array-data

    nop

    :array_2
    .array-data 2
        0xaes
        0x1as
        0xe9s
    .end array-data

    nop

    :array_3
    .array-data 2
        0x8ds
        0x63s
        0xecs
        0xc0s
        0xfes
        0xacs
        0xbds
        0xd4s
        0x77s
        0x7es
        0xa4s
        0x75s
        0xe4s
        0xbcs
        0xads
        0x9es
        0x2es
        0x1cs
    .end array-data

    :array_4
    .array-data 2
        0x98s
        0xf7s
        0x22s
        0x59s
        0x48s
        0x7es
        0x4as
        0xa8s
        0x99s
        0xb9s
        0xe1s
        0x0s
        0xaas
        0x88s
        0x22s
        0x47s
        0x5as
        0xc0s
    .end array-data

    :array_5
    .array-data 2
        0x9cs
        0x80s
        0xd3s
    .end array-data
.end method
