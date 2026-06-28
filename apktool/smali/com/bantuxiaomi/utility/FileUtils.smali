.class public Lcom/bantuxiaomi/utility/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"


# static fields
.field private static final CHARSET:Ljava/lang/String; = "UTF-8"

.field private static final TAG:Ljava/lang/String; = "BaseLib Fu"

.field private static mContext:Landroid/content/Context;

.field private static volatile sInstance:Lcom/bantuxiaomi/utility/FileUtils;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/bantuxiaomi/utility/FileUtils;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 41
    sget-object v0, Lcom/bantuxiaomi/utility/FileUtils;->sInstance:Lcom/bantuxiaomi/utility/FileUtils;

    if-nez v0, :cond_0

    .line 42
    new-instance v0, Lcom/bantuxiaomi/utility/FileUtils;

    invoke-direct {v0}, Lcom/bantuxiaomi/utility/FileUtils;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/utility/FileUtils;->sInstance:Lcom/bantuxiaomi/utility/FileUtils;

    .line 44
    :cond_0
    sput-object p0, Lcom/bantuxiaomi/utility/FileUtils;->mContext:Landroid/content/Context;

    .line 45
    sget-object v0, Lcom/bantuxiaomi/utility/FileUtils;->sInstance:Lcom/bantuxiaomi/utility/FileUtils;

    return-object v0
.end method


# virtual methods
.method public cleanFileContent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "dirPath"    # Ljava/lang/String;
    .param p2, "fileName"    # Ljava/lang/String;

    .prologue
    .line 227
    sget-object v3, Lcom/bantuxiaomi/utility/FileUtils;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.READ_PHONE_STATE"

    invoke-static {v3, v4}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    .line 229
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 245
    :cond_0
    :goto_0
    return-void

    .line 233
    :cond_1
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    .line 235
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 236
    .local v1, "fstreamWrite":Ljava/io/FileWriter;
    new-instance v2, Ljava/io/BufferedWriter;

    invoke-direct {v2, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 237
    .local v2, "out":Ljava/io/BufferedWriter;
    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 238
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 241
    .end local v0    # "file":Ljava/io/File;
    .end local v1    # "fstreamWrite":Ljava/io/FileWriter;
    .end local v2    # "out":Ljava/io/BufferedWriter;
    :catch_0
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public getFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 5
    .param p1, "dirPath"    # Ljava/lang/String;
    .param p2, "fileName"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 56
    sget-object v3, Lcom/bantuxiaomi/utility/FileUtils;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.READ_PHONE_STATE"

    invoke-static {v3, v4}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_2

    .line 58
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 59
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 60
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 63
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    .local v1, "logFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 65
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 74
    .end local v0    # "dir":Ljava/io/File;
    .end local v1    # "logFile":Ljava/io/File;
    :cond_1
    :goto_0
    return-object v1

    .line 69
    :catch_0
    move-exception v3

    invoke-static {v3}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    move-object v1, v2

    .line 71
    goto :goto_0

    :cond_2
    move-object v1, v2

    .line 74
    goto :goto_0
.end method

.method public getFileContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "dirPath"    # Ljava/lang/String;
    .param p2, "fileName"    # Ljava/lang/String;

    .prologue
    .line 148
    sget-object v7, Lcom/bantuxiaomi/utility/FileUtils;->mContext:Landroid/content/Context;

    const-string v8, "android.permission.READ_PHONE_STATE"

    invoke-static {v7, v8}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_3

    .line 149
    const-string v1, ""

    .line 150
    .local v1, "cacheContent":Ljava/lang/String;
    const-string v2, ""

    .line 151
    .local v2, "encryptContent":Ljava/lang/String;
    invoke-virtual {p0, p1, p2}, Lcom/bantuxiaomi/utility/FileUtils;->getFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 152
    .local v3, "file":Ljava/io/File;
    if-eqz v3, :cond_0

    .line 154
    :try_start_0
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 155
    .local v5, "instream":Ljava/io/InputStream;
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 157
    .local v4, "inputreader":Ljava/io/InputStreamReader;
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 160
    .local v0, "buffreader":Ljava/io/BufferedReader;
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    .local v6, "line":Ljava/lang/String;
    if-nez v6, :cond_1

    .line 163
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 164
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 166
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v7

    if-eqz v7, :cond_2

    .line 167
    const-string v1, ""

    .line 180
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v1    # "cacheContent":Ljava/lang/String;
    .end local v2    # "encryptContent":Ljava/lang/String;
    .end local v3    # "file":Ljava/io/File;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :cond_0
    :goto_1
    return-object v1

    .line 161
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v1    # "cacheContent":Ljava/lang/String;
    .restart local v2    # "encryptContent":Ljava/lang/String;
    .restart local v3    # "file":Ljava/io/File;
    .restart local v4    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v5    # "instream":Ljava/io/InputStream;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_1
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 171
    :cond_2
    invoke-static {}, Lcom/bantuxiaomi/utility/i;->a()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/bantuxiaomi/utility/k;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v1

    goto :goto_1

    .line 174
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :catch_0
    move-exception v7

    invoke-static {v7}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 175
    const-string v1, ""

    goto :goto_1

    .line 180
    .end local v1    # "cacheContent":Ljava/lang/String;
    .end local v2    # "encryptContent":Ljava/lang/String;
    .end local v3    # "file":Ljava/io/File;
    :cond_3
    const-string v1, ""

    goto :goto_1
.end method

.method public getFlagFromInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "dirPath"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "flagPrefix"    # Ljava/lang/String;

    .prologue
    .line 119
    :try_start_0
    const-string v1, ""

    .line 120
    .local v1, "flag":Ljava/lang/String;
    sget-object v2, Lcom/bantuxiaomi/utility/FileUtils;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/bantuxiaomi/utility/FileUtils;->getInstance(Landroid/content/Context;)Lcom/bantuxiaomi/utility/FileUtils;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/bantuxiaomi/utility/FileUtils;->getFileContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 122
    .local v0, "cacheContent":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 123
    const-string v2, "BaseLib Fu"

    const-string v3, "gffi return empty"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .end local v0    # "cacheContent":Ljava/lang/String;
    .end local v1    # "flag":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object v1

    .line 128
    .restart local v0    # "cacheContent":Ljava/lang/String;
    .restart local v1    # "flag":Ljava/lang/String;
    :cond_1
    invoke-virtual {v0, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 129
    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    goto :goto_0

    .line 134
    .end local v0    # "cacheContent":Ljava/lang/String;
    .end local v1    # "flag":Ljava/lang/String;
    :catch_0
    move-exception v2

    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 136
    const-string v1, ""

    goto :goto_0
.end method

.method public saveFlag2Internal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "dirPath"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "flagPrefix"    # Ljava/lang/String;
    .param p4, "falgValue"    # Ljava/lang/String;

    .prologue
    .line 88
    sget-object v3, Lcom/bantuxiaomi/utility/FileUtils;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.READ_PHONE_STATE"

    invoke-static {v3, v4}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    .line 90
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    .local v0, "flag":Ljava/lang/String;
    invoke-virtual {p0, p1, p2}, Lcom/bantuxiaomi/utility/FileUtils;->cleanFileContent(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0, p1, p2}, Lcom/bantuxiaomi/utility/FileUtils;->getFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 96
    .local v1, "flagFile":Ljava/io/File;
    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 99
    .local v2, "fos":Ljava/io/FileOutputStream;
    invoke-static {}, Lcom/bantuxiaomi/utility/i;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 101
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    .end local v0    # "flag":Ljava/lang/String;
    .end local v1    # "flagFile":Ljava/io/File;
    .end local v2    # "fos":Ljava/io/FileOutputStream;
    :cond_0
    :goto_0
    return-void

    .line 103
    :catch_0
    move-exception v3

    invoke-static {v3}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public writeContent2File(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "dirPath"    # Ljava/lang/String;
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "content"    # Ljava/lang/String;

    .prologue
    .line 193
    sget-object v4, Lcom/bantuxiaomi/utility/FileUtils;->mContext:Landroid/content/Context;

    const-string v5, "android.permission.READ_PHONE_STATE"

    invoke-static {v4, v5}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_0

    .line 195
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 218
    :cond_0
    :goto_0
    return-void

    .line 199
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 200
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    .line 201
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 204
    :cond_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 205
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    .line 206
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 209
    :cond_3
    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 210
    .local v2, "fstreamWrite":Ljava/io/FileWriter;
    new-instance v3, Ljava/io/BufferedWriter;

    invoke-direct {v3, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 211
    .local v3, "out":Ljava/io/BufferedWriter;
    invoke-static {}, Lcom/bantuxiaomi/utility/i;->a()Ljava/lang/String;

    move-result-object v4

    invoke-static {p3, v4}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 212
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 214
    .end local v0    # "dir":Ljava/io/File;
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "fstreamWrite":Ljava/io/FileWriter;
    .end local v3    # "out":Ljava/io/BufferedWriter;
    :catch_0
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
