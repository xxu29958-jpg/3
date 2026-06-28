.class public Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static a:Z = true

.field public static b:Z

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private final c:Ljava/lang/String;

.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/String;

.field private final f:Ljava/lang/Thread;

.field private final g:Ljava/lang/Throwable;

.field private h:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->h:Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "crashLog"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->f:Ljava/lang/Thread;

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->g:Ljava/lang/Throwable;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->e:Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->d:Ljava/lang/String;

    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x374

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const-string v0, "com.xiaomi.gamecenter.sdk"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public run()V
    .locals 12

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x373

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    sget-boolean v1, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->a:Z

    if-eqz v1, :cond_6

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->h:Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->d:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&&"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Thread: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->f:Ljava/lang/Thread;

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->g:Ljava/lang/Throwable;

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, ""

    if-nez v4, :cond_3

    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->a(Ljava/lang/String;)Z

    move-result v4

    const-string v6, "\n"

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v6, v1

    if-lez v6, :cond_1

    aget-object v5, v1, v0

    :cond_1
    array-length v6, v1

    :goto_0
    if-ge v0, v6, :cond_2

    aget-object v7, v1, v0

    iget-object v8, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->h:Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v4

    :cond_3
    move-object v3, v5

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->c:Ljava/lang/String;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->h:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v1, v4, v5}, Lcom/xiaomi/gamecenter/sdk/utils/IOData;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->c:Ljava/lang/String;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/IOData;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-boolean v1, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->b:Z

    if-eqz v1, :cond_6

    if-eqz v0, :cond_4

    const-string v0, "SDK"

    goto :goto_1

    :cond_4
    const-string v0, "Game"

    :goto_1
    move-object v11, v0

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v1, 0x32ce

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->gameSdkVer(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0, v11}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->d()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GameVersion:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->d()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-string v4, "MIO_MI_SP"

    const-string v5, "crash"

    invoke-static/range {v3 .. v11}, Lcom/xiaomi/gamecenter/sdk/log/RuntimeLoggerUploader;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/UploadJsonLogEntity;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/log/e;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/log/e;-><init>()V

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/log/e;->a()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v0, 0xbb8

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/b;->a()Lcom/xiaomi/gamecenter/sdk/log/b;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/b;->a(Lcom/xiaomi/gamecenter/sdk/log/e;I)Lcom/xiaomi/gamecenter/sdk/log/c;

    move-result-object v0

    const-string v1, "GameCrashLog"

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/log/c;->a()Lcom/xiaomi/gamecenter/sdk/log/NetworkSuccessStatus;

    move-result-object v0

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/NetworkSuccessStatus;->OK:Lcom/xiaomi/gamecenter/sdk/log/NetworkSuccessStatus;

    if-ne v0, v3, :cond_5

    new-instance v0, Ljava/io/File;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/log/CrashUploader;->c:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const-string v0, "upload succeed"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    const-string v0, "upload failed"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-void
.end method
