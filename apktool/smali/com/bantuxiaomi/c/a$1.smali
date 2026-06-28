.class final Lcom/bantuxiaomi/c/a$1;
.super Ljava/lang/Thread;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/c/a;->a(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/c/a;

.field private final synthetic b:Ljava/lang/String;

.field private final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/c/a;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    iput-object p2, p0, Lcom/bantuxiaomi/c/a$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/bantuxiaomi/c/a$1;->c:Ljava/lang/String;

    .line 49
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    .prologue
    const/4 v13, 0x0

    .line 53
    :try_start_0
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    const/4 v10, 0x1

    invoke-static {v9, v10}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;Z)V

    .line 54
    new-instance v9, Ljava/net/URL;

    iget-object v10, p0, Lcom/bantuxiaomi/c/a$1;->b:Ljava/lang/String;

    invoke-direct {v9, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 55
    invoke-virtual {v9}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 56
    .local v2, "conn":Ljava/net/HttpURLConnection;
    const-string v9, "Accept-Encoding"

    const-string v10, "identity"

    invoke-virtual {v2, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->connect()V

    .line 58
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v7

    .line 59
    .local v7, "length":I
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    div-int/lit16 v10, v7, 0x400

    div-int/lit16 v10, v10, 0x400

    invoke-static {v9, v10}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;I)V

    .line 60
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v10}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v10

    const/4 v11, 0x2

    invoke-virtual {v10, v11}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 61
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    .line 62
    .local v6, "is":Ljava/io/InputStream;
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, ".apk"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/bantuxiaomi/c/a;->a:Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/io/File;

    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->b(Lcom/bantuxiaomi/c/a;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    iget-object v10, v10, Lcom/bantuxiaomi/c/a;->a:Ljava/lang/String;

    invoke-direct {v0, v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    .local v0, "apkFile":Ljava/io/File;
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 65
    .local v5, "fos":Ljava/io/FileOutputStream;
    const/4 v3, 0x0

    .line 66
    .local v3, "count":I
    const/16 v9, 0x200

    new-array v1, v9, [B

    .line 68
    .local v1, "buf":[B
    :cond_0
    invoke-virtual {v6, v1}, Ljava/io/InputStream;->read([B)I

    move-result v8

    .line 69
    .local v8, "numread":I
    add-int/2addr v3, v8

    .line 70
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    div-int/lit16 v10, v3, 0x400

    div-int/lit16 v10, v10, 0x400

    invoke-static {v9, v10}, Lcom/bantuxiaomi/c/a;->b(Lcom/bantuxiaomi/c/a;I)V

    .line 71
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v10}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v10

    const/4 v11, 0x3

    invoke-virtual {v10, v11}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 72
    if-gtz v8, :cond_2

    .line 73
    new-instance v9, Ljava/io/File;

    iget-object v10, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v10}, Lcom/bantuxiaomi/c/a;->b(Lcom/bantuxiaomi/c/a;)Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lcom/bantuxiaomi/c/a$1;->c:Ljava/lang/String;

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 74
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v9

    const/4 v10, 0x5

    invoke-virtual {v9, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 79
    :goto_0
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->c(Lcom/bantuxiaomi/c/a;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 80
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->d(Lcom/bantuxiaomi/c/a;)V

    .line 81
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->e(Lcom/bantuxiaomi/c/a;)V

    .line 82
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v9

    const/4 v10, 0x6

    invoke-virtual {v9, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 84
    :cond_1
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 85
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    const-string v9, "BaseLib U"

    const-string v10, "download finish"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9, v13}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;Z)V

    .line 96
    .end local v0    # "apkFile":Ljava/io/File;
    .end local v1    # "buf":[B
    .end local v2    # "conn":Ljava/net/HttpURLConnection;
    .end local v3    # "count":I
    .end local v5    # "fos":Ljava/io/FileOutputStream;
    .end local v6    # "is":Ljava/io/InputStream;
    .end local v7    # "length":I
    .end local v8    # "numread":I
    :goto_1
    return-void

    .line 77
    .restart local v0    # "apkFile":Ljava/io/File;
    .restart local v1    # "buf":[B
    .restart local v2    # "conn":Ljava/net/HttpURLConnection;
    .restart local v3    # "count":I
    .restart local v5    # "fos":Ljava/io/FileOutputStream;
    .restart local v6    # "is":Ljava/io/InputStream;
    .restart local v7    # "length":I
    .restart local v8    # "numread":I
    :cond_2
    const/4 v9, 0x0

    :try_start_1
    invoke-virtual {v5, v1, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V

    .line 78
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->c(Lcom/bantuxiaomi/c/a;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v9

    if-eqz v9, :cond_0

    goto :goto_0

    .line 86
    .end local v0    # "apkFile":Ljava/io/File;
    .end local v1    # "buf":[B
    .end local v2    # "conn":Ljava/net/HttpURLConnection;
    .end local v3    # "count":I
    .end local v5    # "fos":Ljava/io/FileOutputStream;
    .end local v6    # "is":Ljava/io/InputStream;
    .end local v7    # "length":I
    .end local v8    # "numread":I
    :catch_0
    move-exception v4

    .line 87
    .local v4, "ex":Ljava/lang/Exception;
    :try_start_2
    const-string v9, "BaseLib U"

    const-string v10, "beginDownload ex"

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-static {v4}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 89
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v9

    iget-object v10, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v10}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;

    move-result-object v10

    const/4 v11, 0x4

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 90
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9}, Lcom/bantuxiaomi/c/a;->d(Lcom/bantuxiaomi/c/a;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 92
    const-string v9, "BaseLib U"

    const-string v10, "download finish"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget-object v9, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v9, v13}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;Z)V

    goto :goto_1

    .line 91
    .end local v4    # "ex":Ljava/lang/Exception;
    :catchall_0
    move-exception v9

    .line 92
    const-string v10, "BaseLib U"

    const-string v11, "download finish"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget-object v10, p0, Lcom/bantuxiaomi/c/a$1;->a:Lcom/bantuxiaomi/c/a;

    invoke-static {v10, v13}, Lcom/bantuxiaomi/c/a;->a(Lcom/bantuxiaomi/c/a;Z)V

    .line 94
    throw v9
.end method
