.class public Lcom/netease/mobsec/vt/ViewTracker;
.super Ljava/lang/Object;


# static fields
.field public static final ERROR_NOT_MAIN_THREAD:I = -0x2

.field public static final ERROR_NULL_VIEW:I = -0x1

.field public static final ERROR_REPEAT_VIEW:I = -0x3

.field public static final ERROR_VIEW_FULL:I = -0x4

.field public static final SUCCESS:I = 0xc8

.field public static final a:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/netease/mobsec/vt/ViewTracker;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a7c042([CLjava/lang/String;)Ljava/lang/String;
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

    add-int/lit8 v2, v2, 0x4e

    and-int/2addr v2, v3

    shr-int/lit8 v4, v2, 0x1

    and-int/2addr v4, v3

    shl-int/lit8 v2, v2, 0x7

    and-int/2addr v2, v3

    xor-int/2addr v2, v4

    and-int/2addr v2, v3

    add-int/lit16 v2, v2, -0xb2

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

.method public static declared-synchronized getData()Ljava/lang/String;
    .locals 11

    const-class v0, Lcom/netease/mobsec/vt/ViewTracker;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-object v2

    :cond_1
    :try_start_1
    sget-object v1, Lcom/netease/mobsec/vt/ViewTracker;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v1, v4, :cond_2

    monitor-exit v0

    return-object v2

    :cond_2
    :try_start_2
    invoke-static {}, Lcom/netease/mobsec/vt/f;->a()Lcom/netease/mobsec/vt/f;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v1, Lcom/netease/mobsec/vt/f;->a:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->drainTo(Ljava/util/Collection;)I

    move-result v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-lez v1, :cond_3

    goto :goto_1

    :catch_0
    :cond_3
    move-object v5, v2

    :goto_1
    if-eqz v5, :cond_6

    :try_start_4
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :catch_1
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/netease/mobsec/vt/c;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const/4 v8, 0x2

    new-array v8, v8, [C

    fill-array-data v8, :array_0

    const-string v9, "\u037e\u0294\u0334\u02bb\u02de\u0305"

    invoke-static {v8, v9}, Lcom/netease/mobsec/vt/ViewTracker;->a7c042([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-wide v9, v6, Lcom/netease/mobsec/vt/c;->d:J

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-array v8, v4, [C

    const/16 v9, 0xad

    aput-char v9, v8, v3

    const-string v9, "\u037a\u033e\u025a\u0368\u034f\u032d"

    invoke-static {v8, v9}, Lcom/netease/mobsec/vt/ViewTracker;->a7c042([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v6, Lcom/netease/mobsec/vt/c;->a:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-array v8, v4, [C

    const/16 v9, 0xdf

    aput-char v9, v8, v3

    const-string v9, "\u02fc\u0338\u0315\u0290\u0316\u0323"

    invoke-static {v8, v9}, Lcom/netease/mobsec/vt/ViewTracker;->a7c042([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget v9, v6, Lcom/netease/mobsec/vt/c;->b:I

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-array v8, v4, [C

    const/16 v9, 0x77

    aput-char v9, v8, v3

    const-string v9, "\u033e\u0315\u0267\u0337\u02b7\u02ef"

    invoke-static {v8, v9}, Lcom/netease/mobsec/vt/ViewTracker;->a7c042([CLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v6, v6, Lcom/netease/mobsec/vt/c;->c:Ljava/lang/String;

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    :cond_4
    :try_start_6
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-gtz v3, :cond_5

    monitor-exit v0

    return-object v2

    :cond_5
    :try_start_7
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit v0

    return-object v1

    :cond_6
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :array_0
    .array-data 2
        0x6ds
        0x27s
    .end array-data
.end method

.method public static declared-synchronized track(Landroid/view/View;Ljava/lang/String;)I
    .locals 12

    const-class v0, Lcom/netease/mobsec/vt/ViewTracker;

    monitor-enter v0

    if-nez p0, :cond_0

    monitor-exit v0

    const/4 p0, -0x1

    return p0

    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-nez v1, :cond_2

    monitor-exit v0

    const/4 p0, -0x2

    return p0

    :cond_2
    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getAccessibilityDelegate()Landroid/view/View$AccessibilityDelegate;

    move-result-object v1

    goto/16 :goto_3

    :cond_3
    sget-boolean v1, Lcom/netease/mobsec/vt/b;->b:Z

    const/4 v2, 0x0

    if-nez v1, :cond_7

    sget-object v1, Lcom/netease/mobsec/vt/b;->a:Ljava/lang/reflect/Field;

    if-nez v1, :cond_6

    const-class v1, Landroid/view/View;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v5, 0x16

    :try_start_2
    new-array v6, v5, [C

    fill-array-data v6, :array_0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    const-string v7, "\u0313\u02e4\u0279\u036a\u0350\u02c4"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move v8, v3

    :goto_1
    if-ge v8, v5, :cond_5

    :try_start_4
    aget-char v9, v6, v8

    const/16 v10, 0xff

    if-le v9, v10, :cond_4

    rem-int/lit8 v11, v8, 0x6

    invoke-virtual {v7, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    and-int/2addr v10, v11

    xor-int/2addr v9, v10

    const v10, 0xffff

    and-int/2addr v9, v10

    int-to-char v9, v9

    aput-char v9, v6, v8

    goto :goto_2

    :cond_4
    shr-int/lit8 v11, v9, 0x1

    shl-int/lit8 v9, v9, 0x7

    or-int/2addr v9, v11

    and-int/2addr v9, v10

    add-int/2addr v9, v8

    and-int/2addr v9, v10

    xor-int/2addr v9, v8

    and-int/2addr v9, v10

    add-int/lit16 v9, v9, 0xc7

    and-int/2addr v9, v10

    shr-int/lit8 v11, v9, 0x1

    and-int/2addr v11, v10

    shl-int/lit8 v9, v9, 0x7

    and-int/2addr v9, v10

    xor-int/2addr v9, v11

    and-int/2addr v9, v10

    add-int/lit8 v9, v9, -0x39

    and-int/2addr v9, v10

    shr-int/lit8 v11, v9, 0x3

    and-int/2addr v11, v10

    shl-int/lit8 v9, v9, 0x5

    and-int/2addr v9, v10

    or-int/2addr v9, v11

    and-int/2addr v9, v10

    rem-int/lit8 v11, v8, 0x6

    invoke-virtual {v7, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    xor-int/2addr v9, v11

    and-int/2addr v9, v10

    and-int/2addr v9, v10

    int-to-char v9, v9

    aput-char v9, v6, v8

    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_5
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/netease/mobsec/vt/b;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    :cond_6
    sget-object v1, Lcom/netease/mobsec/vt/b;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    instance-of v5, v1, Landroid/view/View$AccessibilityDelegate;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v5, :cond_7

    :try_start_6
    check-cast v1, Landroid/view/View$AccessibilityDelegate;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_3

    :catchall_0
    :try_start_7
    sput-boolean v4, Lcom/netease/mobsec/vt/b;->b:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :cond_7
    move-object v1, v2

    :goto_3
    if-eqz v1, :cond_8

    move v3, v4

    :cond_8
    if-eqz v3, :cond_9

    monitor-exit v0

    const/4 p0, -0x3

    return p0

    :cond_9
    :try_start_8
    sget-object v1, Lcom/netease/mobsec/vt/ViewTracker;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    const/16 v3, 0x14

    if-le v2, v3, :cond_a

    monitor-exit v0

    const/4 p0, -0x4

    return p0

    :cond_a
    :try_start_9
    new-instance v2, Lcom/netease/mobsec/vt/a;

    invoke-direct {v2, p1}, Lcom/netease/mobsec/vt/a;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    monitor-exit v0

    const/16 p0, 0xc8

    return p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0

    nop

    :array_0
    .array-data 2
        0x23s
        0x6s
        0x8es
        0x78s
        0xeds
        0x3cs
        0x63s
        0xf8s
        0x96s
        0x93s
        0xbas
        0x5s
        0x42s
        0x3s
        0xcas
        0x9s
        0xdas
        0x87s
        0x9ds
        0xfbs
        0xa8s
        0xe8s
    .end array-data
.end method
