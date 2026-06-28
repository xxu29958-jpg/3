.class public Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->onUserAgreed(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    const-string v1, "onUserAgreed reqSdkInit error:"

    const-string v2, "onUserAgreed WaliPreference error:"

    const-string v3, "onUserAgreed error:"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    sget-object v7, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v10, v4, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x0

    const/16 v9, 0xdf

    move-object v6, p0

    invoke-static/range {v5 .. v11}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    :try_start_0
    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->a(Landroid/content/Context;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$300(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v0

    new-instance v5, Ljava/io/File;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "xiaomi.cfg"

    invoke-direct {v5, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v5}, Lcom/xiaomi/gamecenter/sdk/utils/j;->a(Landroid/content/Context;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->a()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v0

    iget-object v2, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v5

    const-string v7, "SDK_MI_SP_3.4.7"

    invoke-virtual {v0, v2, v5, v7}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/Client;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v7

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v8

    const-string v9, "mioauthjar"

    const-string v10, "SDK_MI_SP_3.4.7"

    const-string v12, "mioauthjarbase"

    const v11, 0x2e65bc

    invoke-static/range {v7 .. v12}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$400(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a()Lcom/xiaomi/gamecenter/sdk/SDKConnection;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v2

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/b;->a()Lcom/xiaomi/gamecenter/sdk/b;

    move-result-object v7

    const v8, 0x2e65bc

    invoke-virtual {v0, v2, v5, v8, v7}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;ILcom/xiaomi/gamecenter/sdk/SDKConnection$Callback;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a(Landroid/content/Context;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-direct {v0, v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;-><init>(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/a;->a()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/a;

    move-result-object v2

    iget-object v5, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-virtual {v2, v5, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/a;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/GeneralStatInfo;->a(Landroid/content/Context;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-eq v0, v2, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x19

    if-eq v0, v2, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v2, "init hotpatch"

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/xiaomi/gamecenter/sdk/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getConfigFromServer()V

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/Client;->d:Ljava/lang/String;

    sget-object v9, Lcom/xiaomi/gamecenter/sdk/Client;->h:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/Client;->c()Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/basetool/EmptyDeviceId;->a()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lcom/xiaomi/gamecenter/sdk/Client;->g:Ljava/lang/String;

    invoke-direct/range {v7 .. v12}, Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/DeviceInfo;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v2, v5, v4, v4}, Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Lcom/xiaomi/gamecenter/sdk/anti/bean/GameInfo;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v2

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {v0, v2, v4}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$500(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_4
    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$600()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-direct {v1, v2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;-><init>(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->b:Z

    if-eqz v0, :cond_2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;-><init>()V

    const-string v1, "force_service_float"

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    const-string v1, "service_float"

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackClick(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V

    const-string v0, "float"

    const-string v1, "show top"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a()Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13$1;

    invoke-direct {v2, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13$1;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;)V

    invoke-virtual {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$700(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    move-result-object v0

    iget-object v1, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    move-result-object v0

    iget-object v1, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->a()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    move-result-object v0

    iget-object v1, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->a(Landroid/content/Context;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iget-object v1, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->a:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$800(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Z)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    const-string v1, "end onUserAgreed"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-static {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$900(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_5
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_2
    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$1000(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :goto_3
    return-void

    :catchall_2
    move-exception v0

    iget-object v1, v6, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$13;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$1000(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw v0
.end method
