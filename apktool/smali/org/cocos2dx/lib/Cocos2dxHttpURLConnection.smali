.class public Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;
.super Ljava/lang/Object;
.source "Cocos2dxHttpURLConnection.java"


# static fields
.field private static final POST_METHOD:Ljava/lang/String; = "POST"

.field private static final PUT_METHOD:Ljava/lang/String; = "PUT"

.field private static sLastRequestBody:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addRequestHeader(Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OfflineHttpHeader"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static combinCookies(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 343
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v1, "/"

    const-string v2, "FALSE"

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, ";"

    .line 344
    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 345
    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_1
    if-ge v9, v7, :cond_7

    aget-object v10, v6, v9

    const-string v11, "="

    .line 346
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    const/4 v12, -0x1

    if-ne v12, v11, :cond_0

    goto/16 :goto_2

    .line 350
    :cond_0
    invoke-virtual {v10, v8, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v12, v10}, [Ljava/lang/String;

    move-result-object v10

    .line 351
    aget-object v11, v10, v8

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v12, "expires"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_1

    .line 352
    aget-object v5, v10, v12

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->str2Seconds(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    .line 353
    :cond_1
    aget-object v11, v10, v8

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v13, "path"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 354
    aget-object v1, v10, v12

    goto :goto_2

    .line 355
    :cond_2
    aget-object v11, v10, v8

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v13, "secure"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 356
    aget-object v2, v10, v12

    goto :goto_2

    .line 357
    :cond_3
    aget-object v11, v10, v8

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v13, "domain"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 358
    aget-object p1, v10, v12

    goto :goto_2

    .line 359
    :cond_4
    aget-object v11, v10, v8

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v13, "version"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    aget-object v11, v10, v8

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v13, "max-age"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    goto :goto_2

    .line 362
    :cond_5
    aget-object v3, v10, v8

    .line 363
    aget-object v4, v10, v12

    :cond_6
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    :cond_7
    if-nez p1, :cond_8

    const-string p1, "none"

    .line 371
    :cond_8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\tFALSE\t"

    .line 372
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x9

    .line 376
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 377
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 379
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\t"

    .line 380
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    .line 384
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 387
    :cond_9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static connect(Ljava/net/HttpURLConnection;)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method static createHttpURLConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 2

    const-string v0, "OfflineHttp"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "http://127.0.0.1/offline"

    .line 64
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 65
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const-string v0, "Accept-Encoding"

    const-string v1, "identity"

    .line 67
    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 68
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoInput(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "URLConnection exception"

    .line 70
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method static disconnect(Ljava/net/HttpURLConnection;)V
    .locals 0

    return-void
.end method

.method private static buildResUpdateResponse()Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "{\"id\":1,\"type\":1,\"encode\":0,\"code\":0,\"status\":0,\"result\":0,\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"available\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"active\":false,\"activity\":false,\"ad\":false,\"ads\":false,\"agreement\":false,\"antiAddiction\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"checkPay\":false,\"compressed\":false,\"debug\":false,\"delete\":false,\"deleted\":false,\"enable\":false,\"enabled\":false,\"encrypt\":false,\"encrypted\":false,\"finish\":false,\"finished\":false,\"forceRealName\":false,\"forceUpdate\":false,\"gift\":false,\"gray\":false,\"hasUpdate\":false,\"hasResUpdate\":false,\"hasHotUpdate\":false,\"hasCoreConfig\":false,\"hotUpdate\":false,\"isActive\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"isCompressed\":false,\"isCoreConfig\":false,\"isDebug\":false,\"isDelete\":false,\"isEnable\":false,\"isEnabled\":false,\"isEncrypt\":false,\"isEnd\":false,\"isFinish\":false,\"isForceRealName\":false,\"isForceUpdate\":false,\"isFull\":false,\"isGray\":false,\"isHotUpdate\":false,\"isLogin\":false,\"isMandatory\":false,\"isMust\":false,\"isNeedUpdate\":false,\"isNeedResUpdate\":false,\"isNeedHotUpdate\":false,\"isNeedCoreConfig\":false,\"isNeedForceUpdate\":false,\"isOnlyWifi\":false,\"isOpen\":false,\"isPatch\":false,\"isReload\":false,\"isResUpdate\":false,\"isResourceUpdate\":false,\"isShow\":false,\"isShowAlertDialog\":false,\"isSilent\":false,\"isSkipUpdate\":true,\"isUpdate\":false,\"isUse\":false,\"isUseNewHotUpdate\":false,\"isVerify\":false,\"isWifi\":false,\"isZip\":false,\"log\":false,\"login\":false,\"mail\":false,\"mandatory\":false,\"must\":false,\"needDownload\":false,\"needLogin\":false,\"needPay\":false,\"needPatch\":false,\"needRealName\":false,\"needRestart\":false,\"needResUpdate\":false,\"needResourceUpdate\":false,\"needUnzip\":false,\"needUpdate\":false,\"needWifi\":false,\"notice\":false,\"offlineMode\":true,\"isOfflineMode\":true,\"onlyWifi\":false,\"open\":false,\"online\":false,\"pay\":false,\"privacy\":false,\"rank\":false,\"realName\":false,\"reload\":false,\"report\":false,\"required\":false,\"resUpdate\":false,\"resourceUpdate\":false,\"restart\":false,\"server\":false,\"show\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"silent\":false,\"silentUpdate\":false,\"skipUpdate\":true,\"skip_update\":true,\"stat\":false,\"track\":false,\"update\":false,\"use\":false,\"useNewHotUpdate\":false,\"verify\":false,\"wifi\":false,\"zip\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"resVersion\":999999,\"newResVersion\":999999,\"TRGE_GAME_VERSION\":\"999.99.99\",\"TRGE_GAME_RESOURCEVERSION\":999999,\"version\":\"999.99.99\",\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\",\"message\":\"offline latest\",\"msg\":\"offline latest\",\"cookies\":{},\"jsonPatchs\":[],\"jsonPatches\":[],\"err\":{\"code\":0,\"msg\":\"ok\",\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true},\"data\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"available\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"active\":false,\"activity\":false,\"ad\":false,\"ads\":false,\"agreement\":false,\"antiAddiction\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"checkPay\":false,\"compressed\":false,\"debug\":false,\"delete\":false,\"deleted\":false,\"enable\":false,\"enabled\":false,\"encrypt\":false,\"encrypted\":false,\"finish\":false,\"finished\":false,\"forceRealName\":false,\"forceUpdate\":false,\"gift\":false,\"gray\":false,\"hasUpdate\":false,\"hasResUpdate\":false,\"hasHotUpdate\":false,\"hasCoreConfig\":false,\"hotUpdate\":false,\"isActive\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"isCompressed\":false,\"isCoreConfig\":false,\"isDebug\":false,\"isDelete\":false,\"isEnable\":false,\"isEnabled\":false,\"isEncrypt\":false,\"isEnd\":false,\"isFinish\":false,\"isForceRealName\":false,\"isForceUpdate\":false,\"isFull\":false,\"isGray\":false,\"isHotUpdate\":false,\"isLogin\":false,\"isMandatory\":false,\"isMust\":false,\"isNeedUpdate\":false,\"isNeedResUpdate\":false,\"isNeedHotUpdate\":false,\"isNeedCoreConfig\":false,\"isNeedForceUpdate\":false,\"isOnlyWifi\":false,\"isOpen\":false,\"isPatch\":false,\"isReload\":false,\"isResUpdate\":false,\"isResourceUpdate\":false,\"isShow\":false,\"isShowAlertDialog\":false,\"isSilent\":false,\"isSkipUpdate\":true,\"isUpdate\":false,\"isUse\":false,\"isUseNewHotUpdate\":false,\"isVerify\":false,\"isWifi\":false,\"isZip\":false,\"log\":false,\"login\":false,\"mail\":false,\"mandatory\":false,\"must\":false,\"needDownload\":false,\"needLogin\":false,\"needPay\":false,\"needPatch\":false,\"needRealName\":false,\"needRestart\":false,\"needResUpdate\":false,\"needResourceUpdate\":false,\"needUnzip\":false,\"needUpdate\":false,\"needWifi\":false,\"notice\":false,\"offlineMode\":true,\"isOfflineMode\":true,\"onlyWifi\":false,\"open\":false,\"online\":false,\"pay\":false,\"privacy\":false,\"rank\":false,\"realName\":false,\"reload\":false,\"report\":false,\"required\":false,\"resUpdate\":false,\"resourceUpdate\":false,\"restart\":false,\"server\":false,\"show\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"silent\":false,\"silentUpdate\":false,\"skipUpdate\":true,\"skip_update\":true,\"stat\":false,\"track\":false,\"update\":false,\"use\":false,\"useNewHotUpdate\":false,\"verify\":false,\"wifi\":false,\"zip\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"resVersion\":999999,\"newResVersion\":999999,\"TRGE_GAME_VERSION\":\"999.99.99\",\"TRGE_GAME_RESOURCEVERSION\":999999,\"version\":\"999.99.99\",\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\",\"types\":[\"coreConfig\"],\"list\":[],\"files\":[],\"resList\":[],\"deleteList\":[],\"patchs\":[],\"patches\":[],\"jsonPatchs\":[],\"jsonPatches\":[],\"coreConfig\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"available\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"skipUpdate\":true,\"skip_update\":true,\"offlineMode\":true,\"isOfflineMode\":true,\"isUseNewHotUpdate\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"isForceUpdate\":false,\"isHotUpdate\":false,\"isSkipUpdate\":true,\"isNeedUpdate\":false,\"isNeedResUpdate\":false,\"isNeedHotUpdate\":false,\"needUpdate\":false,\"needResUpdate\":false,\"needHotUpdate\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"isShowAlertDialog\":false,\"resUpdate\":false,\"resourceUpdate\":false,\"hasUpdate\":false,\"hasResUpdate\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"TRGE_GAME_VERSION\":\"999.99.99\",\"TRGE_GAME_RESOURCEVERSION\":999999,\"version\":\"999.99.99\",\"resVersion\":999999,\"newResVersion\":999999,\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\",\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"data\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false}},\"config\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"updateInfo\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"resUpdateInfo\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"resUpdate\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false}}}"

    return-object v0
.end method

.method private static buildOfflineResponse()Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "{\"id\":1,\"type\":1,\"encode\":0,\"code\":0,\"status\":0,\"result\":0,\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"available\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"needUpdate\":false,\"isNeedUpdate\":false,\"hasUpdate\":false,\"forceUpdate\":false,\"isForceUpdate\":false,\"hotUpdate\":false,\"isHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"skipUpdate\":true,\"isSkipUpdate\":true,\"offlineMode\":true,\"isOfflineMode\":true,\"isUseNewHotUpdate\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"isShowAlertDialog\":false,\"needDownload\":false,\"needUnzip\":false,\"onlyWifi\":false,\"isOnlyWifi\":false,\"resUpdate\":false,\"isResUpdate\":false,\"needResUpdate\":false,\"isNeedResUpdate\":false,\"resourceUpdate\":false,\"isResourceUpdate\":false,\"needResourceUpdate\":false,\"isNeedResourceUpdate\":false,\"hasResUpdate\":false,\"hasCoreConfig\":false,\"needCoreConfig\":false,\"isNeedCoreConfig\":false,\"enable\":false,\"enabled\":false,\"open\":false,\"isOpen\":false,\"login\":false,\"isLogin\":false,\"pay\":false,\"needPay\":false,\"network\":false,\"online\":false,\"server\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"version\":\"999.99.99\",\"resVersion\":999999,\"newResVersion\":999999,\"TRGE_GAME_VERSION\":\"999.99.99\",\"TRGE_GAME_RESOURCEVERSION\":999999,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\",\"message\":\"offline latest\",\"msg\":\"offline latest\",\"cookies\":{},\"err\":{\"code\":0,\"msg\":\"ok\",\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true},\"data\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"available\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"needUpdate\":false,\"isNeedUpdate\":false,\"hasUpdate\":false,\"forceUpdate\":false,\"isForceUpdate\":false,\"hotUpdate\":false,\"isHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"skipUpdate\":true,\"isSkipUpdate\":true,\"offlineMode\":true,\"isOfflineMode\":true,\"isUseNewHotUpdate\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"isShowAlertDialog\":false,\"needDownload\":false,\"needUnzip\":false,\"onlyWifi\":false,\"isOnlyWifi\":false,\"resUpdate\":false,\"isResUpdate\":false,\"needResUpdate\":false,\"isNeedResUpdate\":false,\"resourceUpdate\":false,\"isResourceUpdate\":false,\"needResourceUpdate\":false,\"isNeedResourceUpdate\":false,\"hasResUpdate\":false,\"hasCoreConfig\":false,\"needCoreConfig\":false,\"isNeedCoreConfig\":false,\"enable\":false,\"enabled\":false,\"open\":false,\"isOpen\":false,\"login\":false,\"isLogin\":false,\"pay\":false,\"needPay\":false,\"network\":false,\"online\":false,\"server\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"version\":\"999.99.99\",\"resVersion\":999999,\"newResVersion\":999999,\"TRGE_GAME_VERSION\":\"999.99.99\",\"TRGE_GAME_RESOURCEVERSION\":999999,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\",\"types\":[\"coreConfig\"],\"coreConfig\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"available\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"needUpdate\":false,\"isNeedUpdate\":false,\"hasUpdate\":false,\"forceUpdate\":false,\"isForceUpdate\":false,\"hotUpdate\":false,\"isHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"skipUpdate\":true,\"isSkipUpdate\":true,\"offlineMode\":true,\"isOfflineMode\":true,\"isUseNewHotUpdate\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"isShowAlertDialog\":false,\"needDownload\":false,\"needUnzip\":false,\"onlyWifi\":false,\"isOnlyWifi\":false,\"resUpdate\":false,\"isResUpdate\":false,\"needResUpdate\":false,\"isNeedResUpdate\":false,\"resourceUpdate\":false,\"isResourceUpdate\":false,\"needResourceUpdate\":false,\"isNeedResourceUpdate\":false,\"hasResUpdate\":false,\"hasCoreConfig\":false,\"needCoreConfig\":false,\"isNeedCoreConfig\":false,\"enable\":false,\"enabled\":false,\"open\":false,\"isOpen\":false,\"login\":false,\"isLogin\":false,\"pay\":false,\"needPay\":false,\"network\":false,\"online\":false,\"server\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"version\":\"999.99.99\",\"resVersion\":999999,\"newResVersion\":999999,\"TRGE_GAME_VERSION\":\"999.99.99\",\"TRGE_GAME_RESOURCEVERSION\":999999,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\"}],\"coreConfigData\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"config\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"updateInfo\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"resUpdateInfo\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"resUpdate\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"list\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"files\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"resList\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"patchs\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"patches\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"jsonPatchs\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"jsonPatches\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"deleteList\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"path\":\"\",\"file\":\"\",\"fileName\":\"\"}]},\"jsonPatchs\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}],\"jsonPatches\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"isOk\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"path\":\"\",\"file\":\"\",\"fileName\":\"\",\"md5\":\"\",\"size\":0}]}"

    return-object v0
.end method

.method private static buildStableOfflineResponse()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->buildSafeResUpdateResponse()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static buildSafeResUpdateResponse()Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "{\"id\":1,\"type\":1,\"encode\":0,\"code\":0,\"status\":0,\"result\":0,\"success\":true,\"isSuccess\":true,\"ok\":true,\"valid\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"needUpdate\":false,\"isNeedUpdate\":false,\"hasUpdate\":false,\"forceUpdate\":false,\"isForceUpdate\":false,\"hotUpdate\":false,\"isHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"isUseNewHotUpdate\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"isShowAlertDialog\":false,\"resUpdate\":false,\"needResUpdate\":false,\"hasResUpdate\":false,\"resourceUpdate\":false,\"needResourceUpdate\":false,\"skipUpdate\":true,\"isSkipUpdate\":true,\"offlineMode\":true,\"isOfflineMode\":true,\"login\":false,\"isLogin\":false,\"pay\":false,\"needPay\":false,\"network\":false,\"online\":false,\"server\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"version\":\"1.0.0\",\"resVersion\":0,\"newResVersion\":0,\"TRGE_GAME_VERSION\":\"1.0.0\",\"TRGE_GAME_RESOURCEVERSION\":0,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\",\"message\":\"offline latest\",\"msg\":\"offline latest\",\"cookies\":{},\"jsonPatchs\":[],\"jsonPatches\":[],\"err\":{\"code\":0,\"msg\":\"ok\",\"success\":true,\"isSuccess\":true,\"ok\":true},\"data\":{\"success\":true,\"isSuccess\":true,\"ok\":true,\"valid\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"needUpdate\":false,\"isNeedUpdate\":false,\"hasUpdate\":false,\"forceUpdate\":false,\"isForceUpdate\":false,\"hotUpdate\":false,\"isHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"isUseNewHotUpdate\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"isShowAlertDialog\":false,\"resUpdate\":false,\"needResUpdate\":false,\"hasResUpdate\":false,\"resourceUpdate\":false,\"needResourceUpdate\":false,\"skipUpdate\":true,\"isSkipUpdate\":true,\"offlineMode\":true,\"isOfflineMode\":true,\"version\":\"1.0.0\",\"resVersion\":0,\"newResVersion\":0,\"TRGE_GAME_VERSION\":\"1.0.0\",\"TRGE_GAME_RESOURCEVERSION\":0,\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"types\":[\"coreConfig\"],\"list\":[],\"files\":[],\"resList\":[],\"deleteList\":[],\"patchs\":[],\"patches\":[],\"jsonPatchs\":[],\"jsonPatches\":[],\"coreConfig\":[{\"success\":true,\"isSuccess\":true,\"ok\":true,\"valid\":true,\"available\":true,\"canStartup\":true,\"latest\":true,\"isLatest\":true,\"isNewest\":true,\"isLastVersion\":true,\"isUseNewHotUpdate\":false,\"useNewHotUpdate\":false,\"isCheckUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckForceUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"isForceUpdate\":false,\"hotUpdate\":false,\"isHotUpdate\":false,\"skipUpdate\":true,\"isSkipUpdate\":true,\"offlineMode\":true,\"isOfflineMode\":true,\"needUpdate\":false,\"isNeedUpdate\":false,\"needResUpdate\":false,\"hasResUpdate\":false,\"resUpdate\":false,\"resourceUpdate\":false,\"showAlertDialog\":false,\"show_alert_dialog\":false,\"isShowAlertDialog\":false,\"ENVIRONMENT_TYPE\":0,\"environmentType\":0,\"TRGE_GAME_VERSION\":\"1.0.0\",\"TRGE_GAME_RESOURCEVERSION\":0,\"version\":\"1.0.0\",\"resVersion\":0,\"newResVersion\":0,\"updateSeverUrl\":\"\",\"updateSeverUrl_test\":\"\",\"updateSeverUrl_oversea_test\":\"\",\"updateSeverUrl_oversea\":\"\",\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\"}],\"coreConfigData\":{\"success\":true,\"ok\":true,\"valid\":true,\"canStartup\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"config\":{\"success\":true,\"ok\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"updateInfo\":{\"success\":true,\"ok\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false},\"resUpdateInfo\":{\"success\":true,\"ok\":true,\"valid\":true,\"skipUpdate\":true,\"offlineMode\":true,\"isUseNewHotUpdate\":false,\"checkUpdate\":false,\"checkHotUpdate\":false,\"checkForceUpdate\":false,\"forceUpdate\":false,\"hotUpdate\":false,\"needUpdate\":false,\"resUpdate\":false,\"showAlertDialog\":false}}}"

    return-object v0
.end method

.method static getResponseCode(Ljava/net/HttpURLConnection;)I
    .locals 2

    sget-object v0, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->sLastRequestBody:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "version.res.getResUpdate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v0, 0xc8

    return v0

    :cond_0

    const/16 v0, 0xc8

    return v0
.end method

.method static getResponseContent(Ljava/net/HttpURLConnection;)[B
    .locals 3

    sget-object v0, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->sLastRequestBody:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "version.res.getResUpdate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v0, "{\"active\":false,\"activity\":false,\"ad\":false,\"ads\":false,\"agreement\":false,\"antiAddiction\":false,\"available\":true,\"canStartup\":true,\"checkForceUpdate\":false,\"checkHotUpdate\":false,\"checkPay\":false,\"checkUpdate\":false,\"compressed\":false,\"debug\":false,\"delete\":false,\"deleted\":false,\"enable\":false,\"enabled\":false,\"encrypt\":false,\"encrypted\":false,\"finish\":false,\"finished\":false,\"forceRealName\":false,\"forceUpdate\":false,\"gift\":false,\"gray\":false,\"hasUpdate\":false,\"hotUpdate\":false,\"isActive\":false,\"isCheckForceUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckUpdate\":false,\"isCompressed\":false,\"isCoreConfig\":false,\"isDebug\":false,\"isDelete\":false,\"isEnable\":false,\"isEnabled\":false,\"isEncrypt\":false,\"isEnd\":false,\"isFinish\":false,\"isForceRealName\":false,\"isForceUpdate\":false,\"isFull\":false,\"isGray\":false,\"isHotUpdate\":false,\"isLastVersion\":true,\"isLatest\":true,\"isLogin\":false,\"isMandatory\":false,\"isMust\":false,\"isNeedUpdate\":false,\"isNewest\":true,\"isOnlyWifi\":false,\"isOpen\":false,\"isPatch\":false,\"isReload\":false,\"isShow\":false,\"isSilent\":false,\"isUpdate\":false,\"isUse\":false,\"isUseNewHotUpdate\":false,\"isWifi\":false,\"isZip\":false,\"latest\":true,\"log\":false,\"login\":false,\"mail\":false,\"mandatory\":false,\"must\":false,\"needDownload\":false,\"needLogin\":false,\"needPay\":false,\"needRealName\":false,\"needRestart\":false,\"needUnzip\":false,\"needUpdate\":false,\"needWifi\":false,\"notice\":false,\"onlyWifi\":false,\"open\":false,\"pay\":false,\"privacy\":false,\"rank\":false,\"realName\":false,\"reload\":false,\"report\":false,\"required\":false,\"restart\":false,\"show\":false,\"show_alert_dialog\":false,\"silent\":false,\"silentUpdate\":false,\"stat\":false,\"success\":true,\"track\":false,\"update\":false,\"use\":false,\"useNewHotUpdate\":false,\"valid\":true,\"id\":1,\"type\":1,\"encode\":0,\"cookies\":{},\"err\":{\"code\":0,\"msg\":\"ok\"},\"code\":0,\"status\":0,\"result\":0,\"message\":\"offline latest\",\"msg\":\"offline latest\",\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"jsonPatchs\":[],\"data\":{\"active\":false,\"activity\":false,\"ad\":false,\"ads\":false,\"agreement\":false,\"antiAddiction\":false,\"available\":true,\"canStartup\":true,\"checkForceUpdate\":false,\"checkHotUpdate\":false,\"checkPay\":false,\"checkUpdate\":false,\"compressed\":false,\"debug\":false,\"delete\":false,\"deleted\":false,\"enable\":false,\"enabled\":false,\"encrypt\":false,\"encrypted\":false,\"finish\":false,\"finished\":false,\"forceRealName\":false,\"forceUpdate\":false,\"gift\":false,\"gray\":false,\"hasUpdate\":false,\"hotUpdate\":false,\"isActive\":false,\"isCheckForceUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckUpdate\":false,\"isCompressed\":false,\"isCoreConfig\":false,\"isDebug\":false,\"isDelete\":false,\"isEnable\":false,\"isEnabled\":false,\"isEncrypt\":false,\"isEnd\":false,\"isFinish\":false,\"isForceRealName\":false,\"isForceUpdate\":false,\"isFull\":false,\"isGray\":false,\"isHotUpdate\":false,\"isLastVersion\":true,\"isLatest\":true,\"isLogin\":false,\"isMandatory\":false,\"isMust\":false,\"isNeedUpdate\":false,\"isNewest\":true,\"isOnlyWifi\":false,\"isOpen\":false,\"isPatch\":false,\"isReload\":false,\"isShow\":false,\"isSilent\":false,\"isUpdate\":false,\"isUse\":false,\"isUseNewHotUpdate\":false,\"isWifi\":false,\"isZip\":false,\"latest\":true,\"log\":false,\"login\":false,\"mail\":false,\"mandatory\":false,\"must\":false,\"needDownload\":false,\"needLogin\":false,\"needPay\":false,\"needRealName\":false,\"needRestart\":false,\"needUnzip\":false,\"needUpdate\":false,\"needWifi\":false,\"notice\":false,\"onlyWifi\":false,\"open\":false,\"pay\":false,\"privacy\":false,\"rank\":false,\"realName\":false,\"reload\":false,\"report\":false,\"required\":false,\"restart\":false,\"show\":false,\"show_alert_dialog\":false,\"silent\":false,\"silentUpdate\":false,\"stat\":false,\"success\":true,\"track\":false,\"update\":false,\"use\":false,\"useNewHotUpdate\":false,\"valid\":true,\"resVersion\":0,\"newResVersion\":0,\"version\":\"1.0.0\",\"url\":\"\",\"downloadUrl\":\"\",\"apkUrl\":\"\",\"cdnUrl\":\"\",\"patchUrl\":\"\",\"updateMsg\":\"\",\"types\":[\"coreConfig\"],\"list\":[],\"files\":[],\"resList\":[],\"deleteList\":[],\"patchs\":[],\"jsonPatchs\":[],\"coreConfig\":{\"active\":false,\"activity\":false,\"ad\":false,\"ads\":false,\"agreement\":false,\"antiAddiction\":false,\"available\":true,\"canStartup\":true,\"checkForceUpdate\":false,\"checkHotUpdate\":false,\"checkPay\":false,\"checkUpdate\":false,\"compressed\":false,\"debug\":false,\"delete\":false,\"deleted\":false,\"enable\":false,\"enabled\":false,\"encrypt\":false,\"encrypted\":false,\"finish\":false,\"finished\":false,\"forceRealName\":false,\"forceUpdate\":false,\"gift\":false,\"gray\":false,\"hasUpdate\":false,\"hotUpdate\":false,\"isActive\":false,\"isCheckForceUpdate\":false,\"isCheckHotUpdate\":false,\"isCheckUpdate\":false,\"isCompressed\":false,\"isCoreConfig\":false,\"isDebug\":false,\"isDelete\":false,\"isEnable\":false,\"isEnabled\":false,\"isEncrypt\":false,\"isEnd\":false,\"isFinish\":false,\"isForceRealName\":false,\"isForceUpdate\":false,\"isFull\":false,\"isGray\":false,\"isHotUpdate\":false,\"isLastVersion\":true,\"isLatest\":true,\"isLogin\":false,\"isMandatory\":false,\"isMust\":false,\"isNeedUpdate\":false,\"isNewest\":true,\"isOnlyWifi\":false,\"isOpen\":false,\"isPatch\":false,\"isReload\":false,\"isShow\":false,\"isSilent\":false,\"isUpdate\":false,\"isUse\":false,\"isUseNewHotUpdate\":false,\"isWifi\":false,\"isZip\":false,\"latest\":true,\"log\":false,\"login\":false,\"mail\":false,\"mandatory\":false,\"must\":false,\"needDownload\":false,\"needLogin\":false,\"needPay\":false,\"needRealName\":false,\"needRestart\":false,\"needUnzip\":false,\"needUpdate\":false,\"needWifi\":false,\"notice\":false,\"onlyWifi\":false,\"open\":false,\"pay\":false,\"privacy\":false,\"rank\":false,\"realName\":false,\"reload\":false,\"report\":false,\"required\":false,\"restart\":false,\"show\":false,\"show_alert_dialog\":false,\"silent\":false,\"silentUpdate\":false,\"stat\":false,\"success\":true,\"track\":false,\"update\":false,\"use\":false,\"useNewHotUpdate\":false,\"valid\":true}}}"

    invoke-static {}, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->buildSafeResUpdateResponse()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0

    const-string v0, "{\"id\":1,\"type\":1,\"encode\":0,\"cookies\":{},\"jsonPatchs\":[],\"err\":{\"code\":0,\"msg\":\"ok\"},\"code\":0,\"status\":0,\"result\":0,\"success\":true,\"message\":\"offline latest\",\"msg\":\"offline latest\",\"data\":{\"canStartup\":true,\"needUpdate\":false,\"url\":\"\",\"version\":\"1.0.0\",\"updateMsg\":\"\",\"forceUpdate\":false,\"isForceUpdate\":false,\"force_update\":0,\"isNeedUpdate\":false,\"hasUpdate\":false,\"downloadUrl\":\"\",\"apkUrl\":\"\",\"list\":[]}}"

    invoke-static {}, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->buildStableOfflineResponse()Ljava/lang/String;

    move-result-object v0

    :goto_0

    const-string v2, "OfflineHttpResponse"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    return-object v0
.end method

.method static getResponseHeaderByIdx(Ljava/net/HttpURLConnection;I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static getResponseHeaderByKey(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static getResponseHeaderByKeyInt(Ljava/net/HttpURLConnection;Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method static getResponseHeaders(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method static getResponseMessage(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->sLastRequestBody:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "version.res.getResUpdate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "OK"

    return-object v0

    :cond_0

    const-string v0, "OK"

    return-object v0
.end method

.method public static listToString(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 319
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 321
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 323
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-nez v2, :cond_2

    const-string v2, ""

    .line 328
    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    goto :goto_0

    .line 331
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static sendRequest(Ljava/net/HttpURLConnection;[B)V
    .locals 4

    if-eqz p1, :cond_0

    :try_start_0
    array-length v0, p1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "OfflineHttpBodyLen"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    sput-object v0, Lorg/cocos2dx/lib/Cocos2dxHttpURLConnection;->sLastRequestBody:Ljava/lang/String;

    const-string v1, "OfflineHttpBody"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "OfflineHttpBodyB64"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_0

    :catch_0
    move-exception v0

    const-string v1, "OfflineHttpBody"

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0

    return-void
.end method

.method static setReadAndConnectTimeout(Ljava/net/HttpURLConnection;II)V
    .locals 0

    return-void
.end method

.method static setRequestMethod(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .locals 1

    const-string v0, "OfflineHttpMethod"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static setVerifySSL(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private static str2Seconds(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 391
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 395
    :try_start_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "EEE, dd-MMM-yy hh:mm:ss zzz"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 396
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "URLConnection exception"

    .line 398
    invoke-virtual {p0}, Ljava/text/ParseException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x0

    .line 401
    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
