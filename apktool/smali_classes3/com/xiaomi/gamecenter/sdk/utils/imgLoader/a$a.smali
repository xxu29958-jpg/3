.class public final Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a$a;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

.field private final b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

.field private final c:[Z

.field private d:Z

.field private e:Z


# direct methods
.method private constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)I

    move-result p1

    new-array p1, p1, [Z

    :goto_0
    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->c:[Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    return-object p0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->d:Z

    return p1
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;)[Z
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->c:[Z

    return-object p0
.end method


# virtual methods
.method public a(I)Ljava/io/InputStream;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    const-class v8, Ljava/io/InputStream;

    const/4 v5, 0x0

    const/16 v6, 0x809

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/io/InputStream;

    return-object p1

    :cond_0
    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    monitor-enter v1

    :try_start_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v0

    if-ne v0, v3, :cond_2

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-virtual {v4, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(I)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v1

    return-object v0

    :catch_0
    monitor-exit v1

    return-object v2

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public a()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x80d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->d:Z

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v1, p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->c(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->c(Ljava/lang/String;)Z

    goto :goto_0

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v0, p0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Z)V

    :goto_0
    iput-boolean v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->e:Z

    return-void
.end method

.method public a(ILjava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p2, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x80c

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->c(I)Ljava/io/OutputStream;

    move-result-object p1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v0

    :goto_0
    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/f;->a(Ljava/io/Closeable;)V

    throw p1
.end method

.method public b(I)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    const-class v8, Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v6, 0x80a

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a(I)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public b()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x80e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v1, p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Z)V

    return-void
.end method

.method public c(I)Ljava/io/OutputStream;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    const-class v8, Ljava/io/OutputStream;

    const/4 v5, 0x0

    const/16 v6, 0x80b

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/io/OutputStream;

    return-object p1

    :cond_0
    if-ltz p1, :cond_3

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)I

    move-result v0

    if-ge p1, v0, :cond_3

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    monitor-enter v2

    :try_start_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;

    move-result-object v0

    if-ne v0, v3, :cond_2

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->d(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->c:[Z

    aput-boolean v1, v0, p1

    :cond_1
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$b;->b(I)Ljava/io/File;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->f(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    :try_start_4
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a$a;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a$a;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;Ljava/io/OutputStream;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$1;)V

    monitor-exit v2

    return-object p1

    :catch_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->g()Ljava/io/OutputStream;

    move-result-object p1

    monitor-exit v2

    return-object p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " to be greater than 0 and less than the maximum value count of "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->a:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;->e(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x80f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->e:Z

    if-nez v0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/a$a;->b()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method
