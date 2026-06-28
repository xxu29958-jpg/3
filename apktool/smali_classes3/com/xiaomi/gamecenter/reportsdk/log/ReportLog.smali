.class public Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/reportsdk/log/ILogAppender;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;
    }
.end annotation


# static fields
.field public static final MAX_FILE_SIZE:I = 0x3200000


# instance fields
.field public logfile:Ljava/io/FileWriter;

.field public mFile:Ljava/io/File;

.field public writer:Ljava/io/BufferedWriter;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->mFile:Ljava/io/File;

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->mFile:Ljava/io/File;

    new-instance p1, Ljava/io/FileWriter;

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->mFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-direct {p1, p2, v0}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->logfile:Ljava/io/FileWriter;

    new-instance p1, Ljava/io/BufferedWriter;

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->logfile:Ljava/io/FileWriter;

    const/16 v0, 0x400

    invoke-direct {p1, p2, v0}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->writer:Ljava/io/BufferedWriter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private declared-synchronized appendLog(Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->logfile:Ljava/io/FileWriter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    if-nez p3, :cond_1

    :try_start_1
    const-string p3, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_1
    if-eqz p4, :cond_2

    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\n"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :cond_2
    new-instance p4, Ljava/util/Date;

    invoke-direct {p4}, Ljava/util/Date;-><init>()V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    const-string v1, "%1$tY/%1$tm/%1$td %1$tH:%1$tM [%2$-5s]-[%3$s] %4$s\r\n"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p4, v3, v4

    const/4 p4, 0x1

    aput-object v2, v3, p4

    const/4 p4, 0x2

    aput-object p2, v3, p4

    const/4 p2, 0x3

    aput-object p3, v3, p2

    invoke-static {v0, v1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p3, p2}, Ljava/io/BufferedWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    sget-object p2, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->ERROR:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    if-eq p1, p2, :cond_3

    sget-object p2, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->DEBUG:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    if-ne p1, p2, :cond_4

    :cond_3
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p1}, Ljava/io/BufferedWriter;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_4
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->mFile:Ljava/io/File;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->logfile:Ljava/io/FileWriter;

    if-eqz v1, :cond_0

    :try_start_0
    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    iget-object v1, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->logfile:Ljava/io/FileWriter;

    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->logfile:Ljava/io/FileWriter;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->writer:Ljava/io/BufferedWriter;

    :cond_0
    return-void
.end method

.method public debug(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->DEBUG:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->appendLog(Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->ERROR:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;->appendLog(Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
