.class public final Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;,
        Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;,
        Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$c;
    }
.end annotation


# static fields
.field private static final A:Ljava/io/OutputStream;

.field static final a:Ljava/lang/String; = "journal"

.field static final b:Ljava/lang/String; = "journal.tmp"

.field static final c:Ljava/lang/String; = "journal.bkp"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field static final d:Ljava/lang/String; = "libcore.io.DiskLruCache"

.field static final e:Ljava/lang/String; = "1"

.field static final f:J = -0x1L

.field static final g:Ljava/lang/String; = "[a-z0-9_-]{1,120}"

.field static final h:Ljava/util/regex/Pattern;

.field private static final j:Ljava/lang/String; = "CLEAN"

.field private static final k:Ljava/lang/String; = "DIRTY"

.field private static final l:Ljava/lang/String; = "REMOVE"

.field private static final m:Ljava/lang/String; = "READ"


# instance fields
.field final i:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final n:Ljava/io/File;

.field private final o:Ljava/io/File;

.field private final p:Ljava/io/File;

.field private final q:Ljava/io/File;

.field private final r:I

.field private s:J

.field private final t:I

.field private u:J

.field private v:Ljava/io/Writer;

.field private final w:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;",
            ">;"
        }
    .end annotation
.end field

.field private x:I

.field private y:J

.field private final z:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "[a-z0-9_-]{1,120}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->h:Ljava/util/regex/Pattern;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$2;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$2;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->A:Ljava/io/OutputStream;

    return-void
.end method

.method private constructor <init>(Ljava/io/File;IIJ)V
    .locals 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    new-instance v2, Ljava/util/LinkedHashMap;

    const/high16 v3, 0x3f400000    # 0.75f

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct {v2, v5, v3, v4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->y:J

    new-instance v6, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v11, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v12, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v12}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v7, 0x0

    const/4 v8, 0x1

    const-wide/16 v9, 0x3c

    invoke-direct/range {v6 .. v12}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v6, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->i:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->z:Ljava/util/concurrent/Callable;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->n:Ljava/io/File;

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->r:I

    new-instance v0, Ljava/io/File;

    const-string v1, "journal"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v1, "journal.tmp"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->p:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v1, "journal.bkp"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->q:Ljava/io/File;

    move/from16 p1, p3

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    move-wide/from16 v0, p4

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->s:J

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    return p1
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Ljava/lang/String;J)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    const-class v8, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x804

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    return-object p0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/lang/String;J)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object p0

    return-object p0
.end method

.method private declared-synchronized a(Ljava/lang/String;J)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "DIRTY "

    monitor-enter p0

    :try_start_0
    new-instance v1, Ljava/lang/Long;

    invoke-direct {v1, p2, p3}, Ljava/lang/Long;-><init>(J)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v5, 0x1

    aput-object v1, v3, v5

    move v1, v5

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v8, v4

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v8, v1

    const-class v9, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x0

    const/16 v7, 0x7f5

    move-object v4, p0

    :try_start_1
    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object p1

    :cond_0
    :try_start_2
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->l()V

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->e(Ljava/lang/String;)V

    iget-object v1, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    const-wide/16 v2, -0x1

    cmp-long v2, p2, v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    if-eqz v1, :cond_1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)J

    move-result-wide v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long p2, v5, p2

    if-eqz p2, :cond_2

    :cond_1
    monitor-exit p0

    return-object v3

    :cond_2
    if-nez v1, :cond_3

    :try_start_3
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-direct {v1, p0, p1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;)V

    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {p2, p1, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p2, :cond_4

    monitor-exit p0

    return-object v3

    :cond_4
    :goto_0
    :try_start_4
    new-instance p2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    invoke-direct {p2, p0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;)V

    invoke-static {v1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    iget-object p3, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit p0

    return-object p2

    :catchall_0
    move-exception v0

    move-object v4, p0

    goto :goto_2

    :goto_1
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    :catchall_1
    move-exception v0

    :goto_2
    move-object p1, v0

    goto :goto_1
.end method

.method public static a(Ljava/io/File;IIJ)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v3, p2

    move-wide/from16 v4, p3

    new-instance v0, Ljava/lang/Integer;

    move/from16 v2, p1

    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v7, Ljava/lang/Long;

    invoke-direct {v7, v4, v5}, Ljava/lang/Long;-><init>(J)V

    const/4 v8, 0x4

    new-array v9, v8, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v1, v9, v10

    const/4 v11, 0x1

    aput-object v0, v9, v11

    const/4 v0, 0x2

    aput-object v6, v9, v0

    const/4 v6, 0x3

    aput-object v7, v9, v6

    move v7, v11

    sget-object v11, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v14, v8, [Ljava/lang/Class;

    const-class v8, Ljava/io/File;

    aput-object v8, v14, v10

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v14, v7

    aput-object v8, v14, v0

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v14, v6

    const-class v15, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    move v0, v10

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x7ec

    invoke-static/range {v9 .. v15}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v6

    iget-boolean v7, v6, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v7, :cond_0

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    return-object v0

    :cond_0
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_5

    if-lez v3, :cond_4

    new-instance v6, Ljava/io/File;

    const-string v7, "journal.bkp"

    invoke-direct {v6, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    new-instance v7, Ljava/io/File;

    const-string v8, "journal"

    invoke-direct {v7, v1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_1
    invoke-static {v6, v7, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;Ljava/io/File;Z)V

    :cond_2
    :goto_0
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    move-wide v5, v4

    move v4, v3

    move v3, v2

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;-><init>(Ljava/io/File;IIJ)V

    move-object/from16 v16, v2

    move-object v2, v1

    move-object/from16 v1, v16

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    :try_start_0
    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->h()V

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->i()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v0

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DiskLruCache "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " is corrupt: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", removing"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->f()V

    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    move/from16 v2, p1

    move/from16 v3, p2

    move-wide/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;-><init>(Ljava/io/File;IIJ)V

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->j()V

    return-object v0

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "valueCount <= 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "maxSize <= 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)Ljava/io/Writer;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    return-object p0
.end method

.method static synthetic a(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/io/InputStream;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x805

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->b(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private declared-synchronized a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 v10, 0x1

    aput-object v0, v2, v10

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    aput-object v0, v7, v9

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v10

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v5, 0x0

    const/16 v6, 0x7f7

    move-object v3, p0

    :try_start_1
    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_2
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v1

    if-ne v1, p1, :cond_b

    if-eqz p2, :cond_3

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Z

    move-result v1

    if-nez v1, :cond_3

    move v1, v9

    :goto_0
    iget v2, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    if-ge v1, v2, :cond_3

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)[Z

    move-result-object v2

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_2

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :try_start_3
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b()V

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Newly created entry didn\'t create value for index "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    iget p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    if-ge v9, p1, :cond_6

    invoke-virtual {v0, v9}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(I)Ljava/io/File;

    move-result-object p1

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0, v9}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)[J

    move-result-object p1

    aget-wide v4, p1, v9

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)[J

    move-result-object p1

    aput-wide v1, p1, v9

    iget-wide v6, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    sub-long/2addr v6, v4

    add-long/2addr v6, v1

    iput-wide v6, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    goto :goto_2

    :cond_4
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;)V

    :cond_5
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_6
    iget p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    add-int/2addr p1, v10

    iput p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    const/4 p1, 0x0

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Z

    move-result p1

    or-int/2addr p1, p2

    const/16 v1, 0xa

    if-eqz p1, :cond_7

    invoke-static {v0, v10}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Z)Z

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CLEAN "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    if-eqz p2, :cond_8

    iget-wide p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->y:J

    const-wide/16 v1, 0x1

    add-long/2addr v1, p1

    iput-wide v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->y:J

    invoke-static {v0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;J)J

    goto :goto_3

    :cond_7
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "REMOVE "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_8
    :goto_3
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    iget-wide p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    iget-wide v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->s:J

    cmp-long p1, p1, v0

    if-gtz p1, :cond_9

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->k()Z

    move-result p1

    if-eqz p1, :cond_a

    :cond_9
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->i:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->z:Ljava/util/concurrent/Callable;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_a
    monitor-exit p0

    return-void

    :cond_b
    :try_start_4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception v0

    move-object v3, p0

    goto :goto_5

    :goto_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1

    :catchall_1
    move-exception v0

    :goto_5
    move-object p1, v0

    goto :goto_4
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    aput-object v1, v7, v3

    const-class v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x806

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Z)V

    return-void
.end method

.method private static a(Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/io/File;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x7f1

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    :cond_2
    :goto_0
    return-void
.end method

.method private static a(Ljava/io/File;Ljava/io/File;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Ljava/io/File;

    aput-object v1, v7, v3

    aput-object v1, v7, v0

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x7f2

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;)V

    :cond_1
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2

    :goto_0
    return-void

    :cond_2
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
.end method

.method private static b(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/io/InputStream;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x800

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->b:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x801

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->m()V

    return-void
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)Z
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x802

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->k()Z

    move-result p0

    return p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x803

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->j()V

    return-void
.end method

.method private d(Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7ee

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v1, 0x20

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const-string v4, "unexpected journal line: "

    const/4 v5, -0x1

    if-eq v3, v5, :cond_7

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {p1, v1, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-ne v1, v5, :cond_1

    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    if-ne v3, v7, :cond_2

    const-string v7, "REMOVE"

    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v6}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    invoke-virtual {p1, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_2
    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    const/4 v8, 0x0

    if-nez v7, :cond_3

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-direct {v7, p0, v6, v8}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;)V

    iget-object v9, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v9, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    const/4 v6, 0x5

    if-eq v1, v5, :cond_4

    if-ne v3, v6, :cond_4

    const-string v9, "CLEAN"

    invoke-virtual {p1, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Z)Z

    invoke-static {v7, v8}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    invoke-static {v7, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;[Ljava/lang/String;)V

    return-void

    :cond_4
    if-ne v1, v5, :cond_5

    if-ne v3, v6, :cond_5

    const-string v0, "DIRTY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    invoke-direct {p1, p0, v7, v8}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;)V

    invoke-static {v7, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    return-void

    :cond_5
    if-ne v1, v5, :cond_6

    const/4 v0, 0x4

    if-ne v3, v0, :cond_6

    const-string v0, "READ"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    :goto_0
    return-void

    :cond_6
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)I
    .locals 0

    iget p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    return p0
.end method

.method private e(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7ff

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->h:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "keys must match regex [a-z0-9_-]{1,120}: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic f(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->n:Ljava/io/File;

    return-object p0
.end method

.method static synthetic g()Ljava/io/OutputStream;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->A:Ljava/io/OutputStream;

    return-object v0
.end method

.method private h()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ", "

    const-string v1, "unexpected journal header: ["

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x7ed

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v3

    iget-boolean v3, v3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    return-void

    :cond_0
    new-instance v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;

    new-instance v5, Ljava/io/FileInputStream;

    iget-object v6, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a:Ljava/nio/charset/Charset;

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    :try_start_0
    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a()Ljava/lang/String;

    move-result-object v9

    const-string v10, "libcore.io.DiskLruCache"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const-string v10, "1"

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    iget v10, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->r:I

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget v7, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, ""

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v7, :cond_2

    :goto_0
    :try_start_1
    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->d(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :try_start_2
    iget-object v0, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    sub-int/2addr v2, v0

    iput v2, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/StrictLineReader;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->j()V

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v5, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    const/4 v6, 0x1

    invoke-direct {v2, v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a(Ljava/io/Closeable;)V

    return-void

    :cond_2
    :try_start_3
    new-instance v2, Ljava/io/IOException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a(Ljava/io/Closeable;)V

    throw v0
.end method

.method private i()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7ef

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_3

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->p:Ljava/io/File;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v4

    if-nez v4, :cond_2

    move v4, v0

    :goto_1
    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    if-ge v4, v5, :cond_1

    iget-wide v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)[J

    move-result-object v7

    aget-wide v8, v7, v4

    add-long/2addr v5, v8

    iput-wide v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move v4, v0

    :goto_2
    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    if-ge v4, v5, :cond_3

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(I)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;)V

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(I)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_4
    :goto_3
    return-void
.end method

.method private declared-synchronized j()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x0

    const/16 v5, 0x7f0

    move-object v2, p0

    :try_start_1
    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    :cond_1
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/OutputStreamWriter;

    new-instance v4, Ljava/io/FileOutputStream;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->p:Ljava/io/File;

    invoke-direct {v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    const-string v3, "libcore.io.DiskLruCache"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "1"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->r:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v5

    const/16 v6, 0xa

    if-eqz v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DIRTY "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CLEAN "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_3
    :try_start_4
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->q:Ljava/io/File;

    invoke-static {v1, v4, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;Ljava/io/File;Z)V

    :cond_4
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->p:Ljava/io/File;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    invoke-static {v1, v4, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/File;Ljava/io/File;Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->q:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    new-instance v4, Ljava/io/FileOutputStream;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->o:Ljava/io/File;

    invoke-direct {v4, v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a:Ljava/nio/charset/Charset;

    invoke-direct {v1, v4, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    throw v0

    :catchall_1
    move-exception v0

    move-object v2, p0

    :goto_2
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0

    :catchall_2
    move-exception v0

    goto :goto_2
.end method

.method private k()Z
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7f8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    const/16 v3, 0x7d0

    if-lt v1, v3, :cond_1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    if-lt v1, v3, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private l()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7fa

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "cache is closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private m()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7fd

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    iget-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->s:J

    cmp-long v0, v0, v3

    if-lez v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->c(Ljava/lang/String;)Z

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public declared-synchronized a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$c;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v8, 0x1

    :try_start_0
    new-array v0, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v0, v9

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v8, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v5, v9

    const-class v6, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$c;

    const/4 v3, 0x0

    const/16 v4, 0x7f3

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->l()V

    invoke-direct/range {p0 .. p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    monitor-exit p0

    return-object v2

    :cond_1
    :try_start_2
    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v3, :cond_2

    monitor-exit p0

    return-object v2

    :cond_2
    :try_start_3
    iget v3, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    new-array v5, v3, [Ljava/io/InputStream;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move v3, v9

    :goto_0
    :try_start_4
    iget v4, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    if-ge v3, v4, :cond_3

    new-instance v4, Ljava/io/FileInputStream;

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(I)Ljava/io/File;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    aput-object v4, v5, v3
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :try_start_5
    iget v2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    add-int/2addr v2, v8

    iput v2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "READ "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->k()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->i:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object v3, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->z:Ljava/util/concurrent/Callable;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    :cond_4
    move-object v2, v0

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$c;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)J

    move-result-wide v3

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)[J

    move-result-object v6

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v7}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$c;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Ljava/lang/String;J[Ljava/io/InputStream;[JLcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object v0

    :catch_0
    :goto_1
    :try_start_6
    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    if-ge v9, v0, :cond_5

    aget-object v0, v5, v9

    if-eqz v0, :cond_5

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a(Ljava/io/Closeable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_5
    monitor-exit p0

    return-object v2

    :goto_2
    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_2
.end method

.method public a()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->n:Ljava/io/File;

    return-object v0
.end method

.method public declared-synchronized a(J)V
    .locals 9

    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p1, p2}, Ljava/lang/Long;-><init>(J)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v5, 0x0

    const/16 v6, 0x7f6

    move-object v3, p0

    :try_start_1
    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_2
    iput-wide p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->s:J

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->i:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->z:Ljava/util/concurrent/Callable;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object v3, p0

    :goto_0
    move-object p1, v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    :catchall_1
    move-exception v0

    goto :goto_0
.end method

.method public declared-synchronized b()J
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->s:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public b(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    const/4 v4, 0x0

    const/16 v5, 0x7f4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    return-object p1

    :cond_0
    const-wide/16 v0, -0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/lang/String;J)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized c()J
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized c(Ljava/lang/String;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    const/16 v5, 0x7f9

    move-object v2, p0

    :try_start_1
    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return p1

    :cond_0
    :try_start_2
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->l()V

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->e(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    if-eqz v1, :cond_6

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v3

    if-eqz v3, :cond_1

    goto/16 :goto_2

    :cond_1
    :goto_0
    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->t:I

    if-ge v8, v3, :cond_4

    invoke-virtual {v1, v8}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(I)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failed to delete "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)[J

    move-result-object v5

    aget-wide v6, v5, v8

    sub-long/2addr v3, v6

    iput-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->u:J

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)[J

    move-result-object v3

    const-wide/16 v4, 0x0

    aput-wide v4, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_4
    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    add-int/2addr v1, v0

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->x:I

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "REMOVE "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->k()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->i:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->z:Ljava/util/concurrent/Callable;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_5
    monitor-exit p0

    return v0

    :cond_6
    :goto_2
    monitor-exit p0

    return v8

    :catchall_0
    move-exception v0

    move-object v2, p0

    goto :goto_4

    :goto_3
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    :catchall_1
    move-exception v0

    :goto_4
    move-object p1, v0

    goto :goto_3
.end method

.method public declared-synchronized close()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    const/16 v5, 0x7fc

    move-object v2, p0

    :try_start_1
    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_3
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b()V

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->m()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object v2, p0

    :goto_1
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_1
.end method

.method public declared-synchronized d()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized e()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    const/16 v5, 0x7fb

    move-object v2, p0

    :try_start_1
    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_2
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->l()V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->m()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->v:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object v2, p0

    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_0
.end method

.method public f()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x7fe

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->close()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->n:Ljava/io/File;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a(Ljava/io/File;)V

    return-void
.end method
