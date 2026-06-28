.class public Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;
.super Ljava/lang/Thread;


# static fields
.field private static final ROBUST_PATCH_CACHE_DIR:Ljava/lang/String; = "patch_cache"


# instance fields
.field protected context:Landroid/content/Context;

.field protected patchManipulate:Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;

.field protected robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->patchManipulate:Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    return-void
.end method

.method private static getPatchCacheDirPath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "patch_cache"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    :cond_0
    return-object p0
.end method


# virtual methods
.method protected applyPatchList(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " patchManipulate list size is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "robust"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->isAppliedSuccess()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "p.isAppliedSuccess() skip "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getLocalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->patchManipulate:Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;

    invoke-virtual {v2, v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;->ensurePatchExist(Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->context:Landroid/content/Context;

    invoke-virtual {p0, v3, v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->patch(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v3

    iget-object v4, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    const-string v5, "class:PatchExecutor method:applyPatchList line:69"

    invoke-interface {v4, v3, v5}, Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;->exceptionNotify(Ljava/lang/Throwable;Ljava/lang/String;)V

    move v3, v2

    :goto_2
    if-eqz v3, :cond_3

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->setAppliedSuccess(Z)V

    :cond_3
    iget-object v4, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    invoke-interface {v4, v2, v0}, Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;->onPatchApplied(ZLcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "patch LocalPath:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getLocalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",apply result "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    :goto_3
    return-void
.end method

.method protected fetchPatchList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->patchManipulate:Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;->fetchPatchList(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected patch(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)Z
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "patch failed! "

    const-string v3, "robust"

    const-string v4, "patch patch_info_name:"

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->patchManipulate:Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;

    move-object/from16 v6, p2

    invoke-virtual {v5, v0, v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;->verifyPatch(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)Z

    move-result v5

    const-string v7, ",md5 = "

    const/4 v8, 0x0

    if-nez v5, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "verifyPatch failure, patch info:id = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getMd5()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "class:PatchExecutor method:patch line:107"

    :goto_0
    invoke-interface {v0, v2, v3}, Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;->logNotify(Ljava/lang/String;Ljava/lang/String;)V

    return v8

    :cond_0
    const/4 v5, 0x0

    :try_start_0
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v11, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "patch_dex.dex"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v10, Ljava/io/File;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getTempPath()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1a

    if-lt v11, v12, :cond_1

    invoke-static {v10, v5}, Lcom/xiaomi/gamecenter/sdk/robust/utils/RsaDecryptUtils;->decryptPatchFile(Ljava/io/File;Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/onetrack/util/d$$ExternalSyntheticApiModelOutline0;->m()V

    const-class v9, Lcom/xiaomi/gamecenter/sdk/robust/PatchesInfo;

    invoke-virtual {v9}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/xiaomi/onetrack/util/d$$ExternalSyntheticApiModelOutline0;->m(Ljava/nio/ByteBuffer;Ljava/lang/ClassLoader;)Ldalvik/system/InMemoryDexClassLoader;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-static {v10, v9}, Lcom/xiaomi/gamecenter/sdk/robust/utils/RsaDecryptUtils;->decryptPatchFile(Ljava/io/File;Ljava/io/File;)Ljava/nio/ByteBuffer;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getMd5()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->getPatchCacheDirPath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-instance v10, Ldalvik/system/DexClassLoader;

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-class v11, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;

    invoke-virtual {v11}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v11

    invoke-direct {v10, v9, v0, v5, v11}, Ldalvik/system/DexClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v10

    :goto_1
    move-object v9, v0

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move-object v9, v5

    :goto_2
    if-nez v9, :cond_2

    return v8

    :cond_2
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getPatchesInfoImplClassFullName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getPatchesInfoImplClassFullName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchesInfo;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    const-string v4, "patch failed 188 "

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v5

    :goto_3
    if-nez v0, :cond_3

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "patchesInfo is null, patch info:id = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getMd5()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "class:PatchExecutor method:patch line:114"

    goto/16 :goto_0

    :cond_3
    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchesInfo;->getPatchedClassesInfo()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_4

    goto/16 :goto_b

    :cond_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v11, v8

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;

    iget-object v12, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;->patchedClassName:Ljava/lang/String;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;->patchClassName:Ljava/lang/String;

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_9

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_5

    goto/16 :goto_9

    :cond_5
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "current path:"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_2
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    invoke-virtual {v13}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    move/from16 v16, v8

    :try_start_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    :try_start_5
    const-string v5, "oldClass :"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "     fields "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v15

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    array-length v5, v15

    move/from16 v8, v16

    :goto_5
    if-ge v8, v5, :cond_7

    aget-object v17, v15, v8

    invoke-virtual/range {v17 .. v17}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v4

    const-class v18, Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    move/from16 v19, v5

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual/range {v17 .. v17}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    move-object/from16 v4, v17

    goto :goto_6

    :cond_6
    add-int/lit8 v8, v8, 0x1

    move/from16 v5, v19

    goto :goto_5

    :cond_7
    const/4 v4, 0x0

    :goto_6
    if-nez v4, :cond_8

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "changeQuickRedirectField  is null, patch info:id = "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getMd5()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v8, "class:PatchExecutor method:patch line:147"

    invoke-interface {v4, v5, v8}, Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;->logNotify(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " something wrong !! can  not find:ChangeQuickRedirect in"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v8, 0x0

    goto/16 :goto_a

    :cond_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " find:ChangeQuickRedirect "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :try_start_6
    invoke-virtual {v9, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x1

    invoke-virtual {v4, v8}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    const/4 v8, 0x0

    :try_start_7
    invoke-virtual {v4, v8, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "changeQuickRedirectField set success "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_a

    :catchall_2
    move-exception v0

    goto :goto_7

    :catchall_3
    move-exception v0

    const/4 v8, 0x0

    :goto_7
    :try_start_8
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    const-string v5, "class:PatchExecutor method:patch line:163"

    invoke-interface {v4, v0, v5}, Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;->exceptionNotify(Ljava/lang/Throwable;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto :goto_a

    :catchall_4
    const/4 v8, 0x0

    goto :goto_8

    :catchall_5
    move/from16 v16, v8

    :catchall_6
    move-object v8, v5

    :catchall_7
    :goto_8
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    :catch_0
    move/from16 v16, v8

    move-object v8, v5

    move-object v5, v8

    move/from16 v8, v16

    const/4 v11, 0x1

    goto/16 :goto_4

    :cond_9
    :goto_9
    move/from16 v16, v8

    move-object v8, v5

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "patchedClasses or patchClassName is empty, patch info:id = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;->getMd5()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "class:PatchExecutor method:patch line:131"

    invoke-interface {v0, v4, v5}, Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;->logNotify(Ljava/lang/String;Ljava/lang/String;)V

    :goto_a
    move-object v5, v8

    move/from16 v8, v16

    goto/16 :goto_4

    :cond_a
    move/from16 v16, v8

    const-string v0, "patch finished "

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v11, :cond_b

    return v16

    :cond_b
    const/4 v8, 0x1

    return v8

    :cond_c
    :goto_b
    const/4 v8, 0x1

    return v8
.end method

.method public run()V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->fetchPatchList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->applyPatchList(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "robust"

    const-string v2, "PatchExecutor run"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchExecutor;->robustCallBack:Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;

    const-string v2, "class:PatchExecutor,method:run,line:36"

    invoke-interface {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;->exceptionNotify(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method
