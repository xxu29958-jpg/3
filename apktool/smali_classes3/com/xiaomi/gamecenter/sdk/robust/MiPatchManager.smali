.class public Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;
.super Ljava/lang/Object;


# static fields
.field public static final TAG:Ljava/lang/String; = "MiPatchManager"


# instance fields
.field private callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

.field private context:Landroid/content/Context;

.field private patchDexOutFolder:Ljava/io/File;

.field private final patchExecutor:Ljava/util/concurrent/ExecutorService;

.field private patchFolder:Ljava/io/File;

.field private patchSourceFolder:Ljava/io/File;

.field private provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

.field private final threadNum:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public static synthetic $r8$lambda$cfPtcRdT38oGLMohgRYqMU09jPs(Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchLocal()V

    return-void
.end method

.method public constructor <init>()V
    .locals 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->threadNum:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v7}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    new-instance v8, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager$1;

    invoke-direct {v8, p0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager$1;-><init>(Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;)V

    const/4 v2, 0x0

    const v3, 0x7fffffff

    const-wide/16 v4, 0x3c

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000(Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->threadNum:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method private deleteAllTemFiles(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchSourceFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_2
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchDexOutFolder(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_3
    :goto_0
    return-void
.end method

.method private getFolder(Ljava/lang/String;)Ljava/io/File;
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method private getPatchDexOutFolder(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchDexOutFolder:Ljava/io/File;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method private getPatchFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchFolder:Ljava/io/File;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private getPatchInfo(Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;
    .locals 2

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;-><init>()V

    const-string v1, "fixPackageUrl"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->fixPackageUrl:Ljava/lang/String;

    const-string v1, "md5"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "patchClassFullName"

    if-eqz p2, :cond_0

    :try_start_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".PatchesInfoImpl"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    iput-object p2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchClassFullName:Ljava/lang/String;

    const-string p2, "targetVersion"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->targetVersion:Ljava/lang/String;

    const-string p2, "strategyId"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getPatchSourceFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchSourceFolder:Ljava/io/File;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private loadPatch(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;Ljava/io/File;)Ljava/lang/ClassLoader;
    .locals 4

    const-string v0, "decrypt patch file to "

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadPatch start "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_0

    const-string p1, "loadPatch with InMemoryDexClassLoader"

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    invoke-static {p2, v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/RsaDecryptUtils;->decryptPatchFile(Ljava/io/File;Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {}, Lcom/xiaomi/onetrack/util/d$$ExternalSyntheticApiModelOutline0;->m()V

    const-class p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchesInfo;

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/xiaomi/onetrack/util/d$$ExternalSyntheticApiModelOutline0;->m(Ljava/nio/ByteBuffer;Ljava/lang/ClassLoader;)Ldalvik/system/InMemoryDexClassLoader;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    invoke-static {p2, v2}, Lcom/xiaomi/gamecenter/sdk/robust/utils/RsaDecryptUtils;->decryptPatchFile(Ljava/io/File;Ljava/io/File;)Ljava/nio/ByteBuffer;

    :cond_1
    const-string p2, "loadPatch with DexClassLoader"

    invoke-virtual {p0, p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    new-instance p2, Ldalvik/system/DexClassLoader;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchDexOutFolder(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-class v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-direct {p2, v0, p1, v1, v2}, Ldalvik/system/DexClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p2

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "load patch file failed "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    return-object v1
.end method

.method private onPatchFileLoadFail(Ljava/lang/String;I)V
    .locals 2

    const-string v0, "classLoader is null, return"

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchFileEnd(ZLjava/lang/String;)V

    :cond_0
    const/16 p1, 0x76

    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-void
.end method

.method private onPatchFileStart(I)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchFileStart()V

    :cond_0
    const/16 v0, 0x73

    invoke-direct {p0, v0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-void
.end method

.method private onPatchLocalStart()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onMiPatchLocalStart()V

    :cond_0
    const/16 v0, 0x67

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-void
.end method

.method private onPatchRemoteEnd(Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;)V
    .locals 3

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    iget-boolean v1, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    iget-object v2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onMiPatchRemoteEnd(ZLjava/lang/String;)V

    :cond_0
    iget-boolean v0, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x6b

    goto :goto_0

    :cond_1
    const/16 v0, 0x6c

    :goto_0
    iget p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->patchId:I

    invoke-direct {p0, v0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-void
.end method

.method private onPatchRemoteStart()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onMiPatchRemoteStart()V

    :cond_0
    const/16 v0, 0x6a

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-void
.end method

.method private onPatchStart()V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onMiPatchStart()V

    :cond_0
    const/16 v0, 0x65

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-void
.end method

.method private onnPatchEnd(ZLjava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onMiPatchEnd(ZLjava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    const/16 p1, 0x66

    goto :goto_0

    :cond_1
    const/16 p1, 0x79

    :goto_0
    invoke-direct {p0, p1, p3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-void
.end method

.method private patch2Json(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/lang/String;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "fixPackageUrl"

    iget-object v2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->fixPackageUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "md5"

    iget-object v2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "patchClassFullName"

    iget-object v2, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchClassFullName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "targetVersion"

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->targetVersion:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private patchFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "patch failed! "

    const-string v0, "patchesInfo:"

    const-string v4, "patchesInfoClass:"

    const-string v5, "patch patch_info_name:"

    if-nez v2, :cond_0

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;-><init>()V

    return-object v0

    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "patchFile start : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;

    invoke-direct {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;-><init>()V

    iget v7, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {v1, v7}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->onPatchFileStart(I)V

    invoke-direct/range {p0 .. p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchSourceFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchUtils;->file2MD5(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    iget-object v10, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-static {v8, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-direct {v1, v2, v7}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->loadPatch(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;Ljava/io/File;)Ljava/lang/ClassLoader;

    move-result-object v7

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "patch source not match, file md5 is :"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    const-string v0, "md5 not match"

    iput-object v0, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    iget-boolean v3, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    iget-object v4, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    invoke-interface {v0, v3, v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchFileEnd(ZLjava/lang/String;)V

    const/16 v0, 0x75

    iget v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-object v6

    :cond_2
    const/4 v7, 0x0

    :goto_0
    if-nez v7, :cond_3

    const-string v0, "load dex failed"

    iput-object v0, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->onPatchFileLoadFail(Ljava/lang/String;I)V

    return-object v6

    :cond_3
    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->getPatchClassFullName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->getPatchClassFullName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/xiaomi/gamecenter/sdk/robust/PatchesInfo;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v4}, Lcom/xiaomi/gamecenter/sdk/robust/PatchesInfo;->getPatchedClassesInfo()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    invoke-interface {v4}, Lcom/xiaomi/gamecenter/sdk/robust/PatchesInfo;->getPatchedClassesInfo()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_9

    :cond_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;

    iget-object v8, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;->patchedClassName:Ljava/lang/String;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;->patchClassName:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_9

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto/16 :goto_7

    :cond_5
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "current path:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    :try_start_1
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-virtual {v10}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "oldClass :"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v14, "     fields "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v14, v12

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    array-length v13, v12

    const/4 v14, 0x0

    :goto_2
    if-ge v14, v13, :cond_7

    aget-object v15, v12, v14

    invoke-virtual {v15}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v9

    const-class v16, Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v15}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    :cond_7
    const/4 v15, 0x0

    :goto_3
    if-nez v15, :cond_8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " something wrong !! can  not find:ChangeQuickRedirect in"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " find:ChangeQuickRedirect "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v7, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x1

    invoke-virtual {v15, v8}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v8, 0x0

    :try_start_4
    invoke-virtual {v15, v8, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "changeQuickRedirectField set success "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    const/4 v8, 0x0

    :goto_4
    :try_start_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_5
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    goto/16 :goto_1

    :catchall_2
    move-exception v0

    const/4 v8, 0x0

    goto :goto_6

    :catch_0
    move-exception v0

    const/4 v8, 0x0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "patch failed "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    :goto_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_9
    :goto_7
    const/4 v8, 0x0

    const-string v0, "patchedClasses or patchClassName is empty"

    :goto_8
    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_a
    const-string v0, "patch finished "

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    const/4 v8, 0x1

    iput-boolean v8, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    const-string v0, "patch finished"

    iput-object v0, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    iget-object v3, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    invoke-interface {v0, v8, v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchFileEnd(ZLjava/lang/String;)V

    const/16 v0, 0x74

    iget v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-object v6

    :cond_b
    :goto_9
    const-string v0, "patchedClasses is null"

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iput-object v0, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    iget-boolean v3, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    iget-object v4, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    invoke-interface {v0, v3, v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchFileEnd(ZLjava/lang/String;)V

    const/16 v0, 0x78

    iget v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-object v6

    :catchall_4
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "patch failed 188 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    const-string v0, "load class failed"

    iput-object v0, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    iget-boolean v3, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    iget-object v4, v6, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    invoke-interface {v0, v3, v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchFileEnd(ZLjava/lang/String;)V

    const/16 v0, 0x77

    iget v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    return-object v6
.end method

.method private patchLocal()V
    .locals 7

    const-string v0, "start patch local"

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->onPatchStart()V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "patch_info_cache_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getAppId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/SharedPreferenceUtils;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, 0x0

    const-string v4, ""

    const/4 v5, -0x1

    if-nez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "cached patch info : "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->onPatchLocalStart()V

    invoke-direct {p0, v0, v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchInfo(Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->targetVersion:Ljava/lang/String;

    iget-object v6, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v6}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getVersionCode()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "patch.targetVersion : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->targetVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " continue "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget v5, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->patchId:I

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    iget-boolean v6, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    invoke-interface {v2, v6, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onMiPatchLocalEnd(ZLjava/lang/String;)V

    if-eqz v3, :cond_0

    const/16 v1, 0x68

    goto :goto_0

    :cond_0
    const/16 v1, 0x69

    :goto_0
    iget v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {p0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    goto :goto_1

    :cond_1
    const-string v1, "version not matched : delete local cache"

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->context:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getAppId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/robust/utils/SharedPreferenceUtils;->remove(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->deleteAllTemFiles(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)V

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->onPatchRemoteStart()V

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchRemote(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->onPatchRemoteEnd(Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;)V

    if-nez v3, :cond_4

    iget-boolean v3, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    iget-object v4, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    iget v5, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->patchId:I

    :cond_4
    invoke-direct {p0, v3, v4, v5}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->onnPatchEnd(ZLjava/lang/String;I)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method private patchRemote(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;
    .locals 12

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;-><init>()V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->isTestEnvironment()Z

    move-result v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchUtils;->getServerUrl(Z)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    instance-of v3, v2, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;->needChangeHttpHost()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "before url domain mapping url : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;->getUrlWithDomainMapping(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "after url domain mapping url : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    invoke-interface {v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchRequestStart()V

    const/16 v2, 0x6d

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;

    invoke-direct {v2, v1}, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "start patch remote : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-static {v1, v4}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchUtils;->getRequestParams(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v4, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    invoke-virtual {v2, v1, v4}, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->addParamterMap(Ljava/util/HashMap;Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->execute()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->mResponseCode:I

    const/16 v6, 0xc8

    const/4 v7, 0x1

    if-ne v5, v6, :cond_1

    move v5, v7

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, ""

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, v2, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->mResponseCode:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v5, v8}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchRequestEnd(ZLjava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "patch remote url : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->mUrlString:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "patch remote responseCode : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->mResponseCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "patch remote response : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iget v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->mResponseCode:I

    if-ne v2, v6, :cond_8

    invoke-direct {p0, v1, v7}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchInfo(Ljava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;

    move-result-object v1

    if-nez v1, :cond_2

    const-string p1, "patch parse error"

    iput-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    const/16 p1, 0x190

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(I)V

    :goto_1
    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    return-object v0

    :cond_2
    iget v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    iput v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->patchId:I

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->isValidate()Z

    move-result v2

    const-string v4, "patch_info_cache_"

    if-nez v2, :cond_3

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->setDisablePatch(Z)V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->context:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getAppId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/robust/utils/SharedPreferenceUtils;->remove(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->deleteAllTemFiles(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)V

    const-string p1, "patch info is not validate"

    :goto_2
    iput-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->msg:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const/16 v2, 0x6e

    iget v5, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {p0, v2, v5}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->setDisablePatch(Z)V

    if-eqz p1, :cond_4

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    iget-object v5, p1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-static {v2, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchSourceFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    iput-boolean v7, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    const-string p1, "patch file already exists"

    goto :goto_2

    :cond_4
    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getPatchSourceFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/io/File;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "start download patch from : "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->fixPackageUrl:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    invoke-interface {v5}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchDownloadStart()V

    const/16 v5, 0x70

    iget v8, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {p0, v5, v8}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->fixPackageUrl:Ljava/lang/String;

    invoke-direct {v5, v8}, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->requestFile(Ljava/io/File;)I

    move-result v8

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "downloadConnection responseCode : "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v5, Lcom/xiaomi/gamecenter/sdk/robust/network/Connection;->mResponseCode:I

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    if-ne v8, v6, :cond_7

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    invoke-interface {v2, v7, v9}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchDownloadEnd(ZLjava/lang/String;)V

    const/16 v2, 0x71

    iget v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {p0, v2, v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->targetVersion:Ljava/lang/String;

    iget-object v3, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getVersionCode()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "patch.targetVersion : "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->targetVersion:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " && provider.getVersionCode() : "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getVersionCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    const-string p1, "patch version not matched"

    goto/16 :goto_2

    :cond_5
    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchFile(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;

    move-result-object v0

    iget-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/PatchResult;->result:Z

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->context:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-interface {v4}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;->getAppId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patch2Json(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3, v1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/SharedPreferenceUtils;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_6

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->deleteAllTemFiles(Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;)V

    :cond_6
    return-object v0

    :cond_7
    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v3, v2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->onPatchDownloadEnd(ZLjava/lang/String;)V

    const/16 p1, 0x72

    iget v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchId:I

    invoke-direct {p0, p1, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    const-string p1, "download patch failed"

    goto/16 :goto_2

    :cond_8
    const/16 p1, 0x6f

    invoke-direct {p0, p1, v3}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->reportByWorkThread(II)V

    const-string p1, "request patch info failed"

    goto/16 :goto_2
.end method

.method private reportByWorkThread(I)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils;->reportByWorkThread(ILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    return-void
.end method

.method private reportByWorkThread(II)V
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-static {p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchReportUtils;->reportByWorkThread(IILcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;)V

    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;)V
    .locals 1

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    if-nez p3, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/robust/utils/PatchUtils;->getCurrentProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "start patch : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->provider:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;

    instance-of p3, p2, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;

    if-eqz p3, :cond_1

    check-cast p2, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProviderV2;->canReadOaid()Z

    move-result p2

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    :goto_0
    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/robust/report/OneTrackImpl;->init(Landroid/content/Context;Z)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "MiPatchManager"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "download"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getFolder(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchSourceFolder:Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "patch"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getFolder(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchFolder:Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "patch_out"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->getFolder(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchDexOutFolder:Ljava/io/File;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->patchExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager$$ExternalSyntheticLambda2;-><init>(Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    return-void

    :cond_3
    :goto_1
    const-string p1, "init params should not be null"

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method public log(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->callback:Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;

    if-eqz v0, :cond_0

    const-string v1, "MiPatchManager"

    invoke-interface {v0, v1, p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
