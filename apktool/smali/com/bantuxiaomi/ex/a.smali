.class public Lcom/bantuxiaomi/ex/a;
.super Ljava/lang/Object;
.source "ExFileStorage.java"


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib ExFs"

.field private static volatile b:Lcom/bantuxiaomi/ex/a; = null

.field private static final d:Ljava/lang/String; = "UTF-8"

.field private static e:Ljava/lang/String;


# instance fields
.field private c:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 38
    const-string v0, ""

    sput-object v0, Lcom/bantuxiaomi/ex/a;->e:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/ex/a;->c:Landroid/content/Context;

    .line 41
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/ex/a;->c:Landroid/content/Context;

    .line 42
    return-void
.end method

.method private static a(Landroid/content/Context;)Lcom/bantuxiaomi/ex/a;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 45
    sget-object v0, Lcom/bantuxiaomi/ex/a;->b:Lcom/bantuxiaomi/ex/a;

    if-nez v0, :cond_2

    .line 46
    const-class v1, Lcom/bantuxiaomi/ex/a;

    monitor-enter v1

    .line 47
    :try_start_0
    sget-object v0, Lcom/bantuxiaomi/ex/a;->b:Lcom/bantuxiaomi/ex/a;

    if-nez v0, :cond_1

    .line 48
    if-nez p0, :cond_0

    .line 49
    const-string v0, "BaseLib ExFs"

    const-string v2, "Context is null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    monitor-exit v1

    const/4 v0, 0x0

    .line 59
    :goto_0
    return-object v0

    .line 53
    :cond_0
    new-instance v0, Lcom/bantuxiaomi/ex/a;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/ex/a;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/bantuxiaomi/ex/a;->b:Lcom/bantuxiaomi/ex/a;

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/log"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bantuxiaomi/ex/a;->e:Ljava/lang/String;

    .line 46
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :cond_2
    sget-object v0, Lcom/bantuxiaomi/ex/a;->b:Lcom/bantuxiaomi/ex/a;

    goto :goto_0

    .line 46
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private a()Ljava/io/File;
    .locals 6

    .prologue
    .line 81
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v3, Lcom/bantuxiaomi/ex/a;->e:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 82
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 83
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 86
    :cond_0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/bantuxiaomi/ex/a;->c:Landroid/content/Context;

    invoke-static {v3}, Lcom/bantuxiaomi/ex/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 87
    .local v2, "logFile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 88
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    .end local v0    # "dir":Ljava/io/File;
    .end local v2    # "logFile":Ljava/io/File;
    :cond_1
    :goto_0
    return-object v2

    .line 92
    :catch_0
    move-exception v1

    .line 93
    .local v1, "e":Ljava/lang/Exception;
    const-string v3, "BaseLib ExFs"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "=>getLogFile...Exception:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 95
    const/4 v2, 0x0

    goto :goto_0
.end method

.method private a(Ljava/lang/Throwable;)Ljava/lang/Boolean;
    .locals 15
    .param p1, "ex"    # Ljava/lang/Throwable;

    .prologue
    .line 209
    const-string v11, "BaseLib ExFs"

    const-string v12, "isExStoredInLog"

    invoke-static {v11, v12}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 211
    .local v6, "isExStored":Ljava/lang/Boolean;
    invoke-direct {p0}, Lcom/bantuxiaomi/ex/a;->a()Ljava/io/File;

    move-result-object v1

    .line 212
    .local v1, "file":Ljava/io/File;
    if-eqz v1, :cond_1

    .line 214
    :try_start_0
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 215
    .local v5, "instream":Ljava/io/InputStream;
    const-string v11, "BaseLib ExFs"

    const-string v12, "isExStoredInLog...if (instream != null)"

    invoke-static {v11, v12}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 219
    .local v4, "inputreader":Ljava/io/InputStreamReader;
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 220
    .local v0, "buffreader":Ljava/io/BufferedReader;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 223
    .local v2, "fileContent":Ljava/lang/StringBuilder;
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    .local v7, "line":Ljava/lang/String;
    if-nez v7, :cond_2

    .line 269
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 270
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 273
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 274
    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 275
    .local v3, "fstreamWrite":Ljava/io/FileWriter;
    new-instance v9, Ljava/io/BufferedWriter;

    invoke-direct {v9, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 276
    .local v9, "out":Ljava/io/BufferedWriter;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 277
    invoke-virtual {v9}, Ljava/io/BufferedWriter;->close()V

    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v2    # "fileContent":Ljava/lang/StringBuilder;
    .end local v3    # "fstreamWrite":Ljava/io/FileWriter;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v7    # "line":Ljava/lang/String;
    .end local v9    # "out":Ljava/io/BufferedWriter;
    :cond_1
    move-object v11, v6

    .line 288
    :goto_1
    return-object v11

    .line 224
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v2    # "fileContent":Ljava/lang/StringBuilder;
    .restart local v4    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v5    # "instream":Ljava/io/InputStream;
    .restart local v7    # "line":Ljava/lang/String;
    :cond_2
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    const-string v11, "\n"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    const-string v11, "eTrace"

    invoke-virtual {v7, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 229
    const-string v10, ""

    .line 232
    .local v10, "traceInfo":Ljava/lang/String;
    :goto_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_4

    .line 244
    :cond_3
    invoke-static/range {p1 .. p1}, Lcom/bantuxiaomi/ex/ExUtils;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    const-string v12, "\n"

    invoke-virtual {v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    aget-object v13, v11, v13

    const/4 v14, 0x0

    aget-object v14, v12, v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    const/4 v13, 0x1

    aget-object v13, v11, v13

    const/4 v14, 0x1

    aget-object v14, v12, v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    const/4 v13, 0x2

    aget-object v11, v11, v13

    const/4 v13, 0x2

    aget-object v12, v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    :goto_3
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 246
    const-string v11, "BaseLib ExFs"

    .line 247
    const-string v12, "isExStoredInLog..if isExEqualWithLogETrace"

    .line 246
    invoke-static {v11, v12}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    .line 254
    const-string v11, ":"

    invoke-virtual {v7, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v12

    .line 253
    invoke-virtual {v7, v11, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 255
    .local v8, "num":I
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    .line 256
    add-int/lit8 v12, v8, 0x1

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    .line 255
    invoke-virtual {v7, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 259
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    const-string v11, "\n"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    goto/16 :goto_0

    .line 233
    .end local v8    # "num":I
    :cond_4
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    const-string v11, "\n"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    const-string v11, "}"

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    .line 237
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_2

    .line 244
    :cond_5
    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v11

    goto :goto_3

    .line 281
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v2    # "fileContent":Ljava/lang/StringBuilder;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v7    # "line":Ljava/lang/String;
    .end local v10    # "traceInfo":Ljava/lang/String;
    :catch_0
    move-exception v11

    invoke-virtual {v11}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 282
    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    goto/16 :goto_1

    .line 283
    :catch_1
    move-exception v11

    invoke-virtual {v11}, Ljava/io/IOException;->printStackTrace()V

    .line 285
    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    goto/16 :goto_1
.end method

.method private static a(Ljava/lang/Throwable;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 7
    .param p0, "ex"    # Ljava/lang/Throwable;
    .param p1, "traceInfo"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 293
    invoke-static {p0}, Lcom/bantuxiaomi/ex/ExUtils;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 294
    .local v0, "exArray":[Ljava/lang/String;
    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 295
    .local v1, "traceArray":[Ljava/lang/String;
    aget-object v2, v0, v4

    aget-object v3, v1, v4

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 296
    aget-object v2, v0, v5

    aget-object v3, v1, v5

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 297
    aget-object v2, v0, v6

    aget-object v3, v1, v6

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 295
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    :goto_0
    return-object v2

    :cond_0
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_0
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 152
    const-string v8, "BaseLib ExFs"

    const-string v9, "getLogItemValue"

    invoke-static {v8, v9}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-direct {p0}, Lcom/bantuxiaomi/ex/a;->a()Ljava/io/File;

    move-result-object v2

    .line 154
    .local v2, "file":Ljava/io/File;
    if-eqz v2, :cond_1

    .line 156
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 157
    .local v4, "instream":Ljava/io/InputStream;
    new-instance v3, Ljava/io/InputStreamReader;

    .line 158
    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 160
    .local v3, "inputreader":Ljava/io/InputStreamReader;
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 163
    .local v0, "buffreader":Ljava/io/BufferedReader;
    :cond_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    .local v6, "line":Ljava/lang/String;
    if-nez v6, :cond_2

    .line 193
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 194
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 203
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v3    # "inputreader":Ljava/io/InputStreamReader;
    .end local v4    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :cond_1
    :goto_0
    const-string v8, "BaseLib ExFs"

    const-string v9, "getLogItemValue...return empty"

    invoke-static {v8, v9}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    const-string v5, ""

    :goto_1
    return-object v5

    .line 164
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v3    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v4    # "instream":Ljava/io/InputStream;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_2
    :try_start_1
    invoke-virtual {v6, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 166
    const-string v8, "eTrace"

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 168
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 167
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 169
    .local v5, "itemValue":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 170
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 171
    const-string v8, "BaseLib ExFs"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "getLogItemValue..."

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 172
    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 171
    invoke-static {v8, v9}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 197
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v3    # "inputreader":Ljava/io/InputStreamReader;
    .end local v4    # "instream":Ljava/io/InputStream;
    .end local v5    # "itemValue":Ljava/lang/String;
    .end local v6    # "line":Ljava/lang/String;
    :catch_0
    move-exception v8

    invoke-virtual {v8}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_0

    .line 176
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v3    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v4    # "instream":Ljava/io/InputStream;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_3
    :try_start_2
    const-string v1, ""

    .line 179
    .local v1, "eTrace":Ljava/lang/String;
    :goto_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    .local v7, "traceLine":Ljava/lang/String;
    if-eqz v7, :cond_0

    .line 180
    const-string v8, "}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 181
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 182
    goto :goto_2

    .line 183
    :cond_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 184
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 185
    const-string v8, "BaseLib ExFs"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "getLogItemValue..."

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 185
    invoke-static {v8, v9}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    move-object v5, v1

    .line 187
    goto/16 :goto_1

    .line 198
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v1    # "eTrace":Ljava/lang/String;
    .end local v3    # "inputreader":Ljava/io/InputStreamReader;
    .end local v4    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    .end local v7    # "traceLine":Ljava/lang/String;
    :catch_1
    move-exception v8

    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0
.end method

.method private a(Ljava/util/ArrayList;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/bantuxiaomi/entity/a;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 302
    .local p1, "exInfoList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/entity/a;>;"
    invoke-direct {p0}, Lcom/bantuxiaomi/ex/a;->a()Ljava/io/File;

    move-result-object v3

    .line 303
    .local v3, "file":Ljava/io/File;
    if-eqz v3, :cond_10

    .line 305
    :try_start_0
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 306
    .local v5, "instream":Ljava/io/InputStream;
    new-instance v4, Ljava/io/InputStreamReader;

    .line 307
    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 310
    .local v4, "inputreader":Ljava/io/InputStreamReader;
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 311
    .local v0, "buffreader":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 314
    .local v2, "exInfo":Lcom/bantuxiaomi/entity/a;
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    .local v6, "line":Ljava/lang/String;
    if-nez v6, :cond_1

    .line 402
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 403
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 416
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :goto_1
    return-void

    .line 316
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    .restart local v4    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v5    # "instream":Ljava/io/InputStream;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_1
    const-string v8, "="

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 317
    const-string v8, "uid"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 320
    new-instance v2, Lcom/bantuxiaomi/entity/a;

    .end local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    invoke-direct {v2}, Lcom/bantuxiaomi/entity/a;-><init>()V

    .line 321
    .restart local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    .line 322
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 321
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 406
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 407
    .local v1, "e":Ljava/io/FileNotFoundException;
    const-string v8, "BaseLib ExFs"

    const-string v9, "initExInfoListFromLog FileNotFoundException"

    invoke-static {v8, v9}, Lcom/bantuxiaomi/utility/h;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_1

    .line 324
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    .restart local v4    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v5    # "instream":Ljava/io/InputStream;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_2
    :try_start_1
    const-string v8, "user_name"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 326
    if-eqz v2, :cond_0

    .line 329
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 328
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 409
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :catch_1
    move-exception v1

    .line 410
    .local v1, "e":Ljava/io/IOException;
    const-string v8, "BaseLib ExFs"

    const-string v9, "initExInfoListFromLog IOException"

    invoke-static {v8, v9}, Lcom/bantuxiaomi/utility/h;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 331
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    .restart local v4    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v5    # "instream":Ljava/io/InputStream;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_3
    :try_start_2
    const-string v8, "roleName"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 332
    if-eqz v2, :cond_0

    .line 334
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 333
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->c(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 336
    :cond_4
    const-string v8, "eType"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 337
    if-eqz v2, :cond_0

    .line 339
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 338
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->d(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 341
    :cond_5
    const-string v8, "eTrace"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 343
    if-eqz v2, :cond_0

    .line 344
    const-string v7, ""

    .line 345
    .local v7, "traceInfo":Ljava/lang/String;
    :goto_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_7

    .line 355
    :cond_6
    invoke-virtual {v2, v7}, Lcom/bantuxiaomi/entity/a;->e(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 347
    :cond_7
    const-string v8, "}"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 349
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    .line 357
    .end local v7    # "traceInfo":Ljava/lang/String;
    :cond_8
    const-string v8, "eNum"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 358
    if-eqz v2, :cond_0

    .line 360
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 359
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->f(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 362
    :cond_9
    const-string v8, "crashMem"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 363
    if-eqz v2, :cond_0

    .line 365
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 364
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->g(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 367
    :cond_a
    const-string v8, "crashNode"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 368
    if-eqz v2, :cond_0

    .line 370
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 369
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->h(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 372
    :cond_b
    const-string v8, "totalMem"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 373
    if-eqz v2, :cond_0

    .line 375
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 374
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 377
    :cond_c
    const-string v8, "cpuName"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_d

    .line 378
    if-eqz v2, :cond_0

    .line 380
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 379
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->j(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 382
    :cond_d
    const-string v8, "isCrash"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 383
    if-eqz v2, :cond_0

    .line 385
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 384
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->k(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 387
    :cond_e
    const-string v8, "sdMem"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 388
    if-eqz v2, :cond_0

    .line 390
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 389
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->l(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 392
    :cond_f
    const-string v8, "sdAvailableMem"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 393
    if-eqz v2, :cond_0

    .line 395
    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    .line 394
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/bantuxiaomi/entity/a;->m(Ljava/lang/String;)V

    .line 396
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 397
    const/4 v2, 0x0

    goto/16 :goto_0

    .line 414
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v2    # "exInfo":Lcom/bantuxiaomi/entity/a;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :cond_10
    const-string v8, "BaseLib ExFs"

    const-string v9, "initExInfoListFromLog file is null"

    invoke-static {v8, v9}, Lcom/bantuxiaomi/utility/h;->b(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)Z
    .locals 11
    .param p1, "uid"    # Ljava/lang/String;
    .param p2, "userName"    # Ljava/lang/String;
    .param p3, "roleName"    # Ljava/lang/String;
    .param p4, "ex"    # Ljava/lang/Throwable;
    .param p5, "crashNode"    # Ljava/lang/String;

    .prologue
    .line 436
    :try_start_0
    const-string v0, "BaseLib ExFs"

    const-string v1, "saveExLog2Internal"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    invoke-direct {p0, p4}, Lcom/bantuxiaomi/ex/a;->a(Ljava/lang/Throwable;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    .line 440
    const-string v0, "BaseLib ExFs"

    .line 441
    const-string v1, "saveExLog2Internal...if append ex to log file"

    .line 440
    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-direct {p0}, Lcom/bantuxiaomi/ex/a;->a()Ljava/io/File;

    move-result-object v9

    .line 447
    .local v9, "logFile":Ljava/io/File;
    iget-object v0, p0, Lcom/bantuxiaomi/ex/a;->c:Landroid/content/Context;

    .line 448
    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "0"

    .line 449
    :goto_0
    const-string v5, "1"

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v6, p5

    .line 447
    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/ex/ExUtils;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 451
    .local v10, "logString":Ljava/lang/String;
    new-instance v8, Ljava/io/FileOutputStream;

    const/4 v0, 0x1

    invoke-direct {v8, v9, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 452
    .local v8, "fos":Ljava/io/FileOutputStream;
    const-string v0, "UTF-8"

    invoke-virtual {v10, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 453
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 458
    .end local v8    # "fos":Ljava/io/FileOutputStream;
    .end local v9    # "logFile":Ljava/io/File;
    .end local v10    # "logString":Ljava/lang/String;
    :goto_1
    invoke-static {}, Lcom/bantuxiaomi/ex/ExCollector;->a()V

    .line 464
    const/4 v0, 0x1

    :goto_2
    return v0

    .restart local v9    # "logFile":Ljava/io/File;
    :cond_0
    move-object v1, p1

    .line 448
    goto :goto_0

    .line 455
    .end local v9    # "logFile":Ljava/io/File;
    :cond_1
    const-string v0, "BaseLib ExFs"

    const-string v1, "saveExLog2Internal...else ex already exist"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 459
    :catch_0
    move-exception v7

    .line 460
    .local v7, "e":Ljava/lang/Exception;
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 461
    const-string v0, "BaseLib ExFs"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "saveExLog2Internal failed e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    const/4 v0, 0x0

    goto :goto_2
.end method

.method private static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 65
    .line 66
    :try_start_0
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 65
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 70
    .local v0, "imei":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "_qSdk_ex.log"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 74
    .end local v0    # "imei":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 72
    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 74
    const-string v1, ""

    goto :goto_0
.end method

.method private b()V
    .locals 5

    .prologue
    .line 102
    :try_start_0
    const-string v3, "BaseLib ExFs"

    const-string v4, "=>cleanLogFile"

    invoke-static {v3, v4}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/bantuxiaomi/ex/a;->e:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 104
    iget-object v4, p0, Lcom/bantuxiaomi/ex/a;->c:Landroid/content/Context;

    invoke-static {v4}, Lcom/bantuxiaomi/ex/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 103
    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 105
    .local v0, "file":Ljava/io/File;
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 106
    .local v1, "fstreamWrite":Ljava/io/FileWriter;
    new-instance v2, Ljava/io/BufferedWriter;

    invoke-direct {v2, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 107
    .local v2, "out":Ljava/io/BufferedWriter;
    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 108
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    .end local v0    # "file":Ljava/io/File;
    .end local v1    # "fstreamWrite":Ljava/io/FileWriter;
    .end local v2    # "out":Ljava/io/BufferedWriter;
    :goto_0
    return-void

    .line 110
    :catch_0
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method private c()Ljava/lang/String;
    .locals 10

    .prologue
    .line 116
    const-string v7, "BaseLib ExFs"

    const-string v8, "getLogFileContent"

    invoke-static {v7, v8}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    const-string v1, ""

    .line 118
    .local v1, "content":Ljava/lang/String;
    invoke-direct {p0}, Lcom/bantuxiaomi/ex/a;->a()Ljava/io/File;

    move-result-object v3

    .line 119
    .local v3, "file":Ljava/io/File;
    if-eqz v3, :cond_0

    .line 121
    :try_start_0
    const-string v7, "BaseLib ExFs"

    .line 122
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "getLogFileContent...file path:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 121
    invoke-static {v7, v8}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 124
    .local v5, "instream":Ljava/io/InputStream;
    const-string v7, "BaseLib ExFs"

    .line 126
    const-string v8, "getLogFileContent...if (instream != null)"

    .line 125
    invoke-static {v7, v8}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 129
    .local v4, "inputreader":Ljava/io/InputStreamReader;
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 132
    .local v0, "buffreader":Ljava/io/BufferedReader;
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    .local v6, "line":Ljava/lang/String;
    if-nez v6, :cond_1

    .line 135
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 136
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 137
    const-string v7, "BaseLib ExFs"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "getLogFileContent content:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :cond_0
    move-object v2, v1

    .line 147
    .end local v1    # "content":Ljava/lang/String;
    .local v2, "content":Ljava/lang/String;
    :goto_1
    return-object v2

    .line 133
    .end local v2    # "content":Ljava/lang/String;
    .restart local v0    # "buffreader":Ljava/io/BufferedReader;
    .restart local v1    # "content":Ljava/lang/String;
    .restart local v4    # "inputreader":Ljava/io/InputStreamReader;
    .restart local v5    # "instream":Ljava/io/InputStream;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v1

    goto :goto_0

    .line 140
    .end local v0    # "buffreader":Ljava/io/BufferedReader;
    .end local v4    # "inputreader":Ljava/io/InputStreamReader;
    .end local v5    # "instream":Ljava/io/InputStream;
    .end local v6    # "line":Ljava/lang/String;
    :catch_0
    move-exception v7

    invoke-virtual {v7}, Ljava/io/FileNotFoundException;->printStackTrace()V

    move-object v2, v1

    .line 141
    .end local v1    # "content":Ljava/lang/String;
    .restart local v2    # "content":Ljava/lang/String;
    goto :goto_1

    .line 142
    .end local v2    # "content":Ljava/lang/String;
    .restart local v1    # "content":Ljava/lang/String;
    :catch_1
    move-exception v7

    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    move-object v2, v1

    .line 144
    .end local v1    # "content":Ljava/lang/String;
    .restart local v2    # "content":Ljava/lang/String;
    goto :goto_1
.end method
