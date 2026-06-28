.class public Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;
.super Ljava/lang/Object;
.source "SdkAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/ISdkAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$AdapterHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "channel.xiaomi"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;
    .locals 1

    .line 66
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$AdapterHolder;->-$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    move-result-object v0

    return-object v0
.end method

.method public static printThrowableInfo(Ljava/lang/Throwable;)V
    .locals 3

    .line 156
    const-string v0, "====printThrowableInfo begin===="

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 158
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 159
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 160
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    const-string p0, "====printThrowableInfo end===="

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public checkUpdate(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public exit(Landroid/app/Activity;)V
    .locals 3

    .line 45
    const-string v0, "exit"

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    new-instance v2, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$1;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$1;-><init>(Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;)V

    invoke-virtual {v0, p1, v2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miAppExit(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnExitListner;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 59
    const-string v0, "exit Exception"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    invoke-static {p1}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 61
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->EXIT:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {p1, v0}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    return-void
.end method

.method public exitFailed(Ljava/lang/String;)V
    .locals 2

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exit failed :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 148
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    const-string v1, ""

    if-nez p1, :cond_0

    move-object p1, v1

    :cond_0
    invoke-interface {v0, p1, v1}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public exitFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 135
    const-string v0, "channel.xiaomi"

    const-string v1, "exit failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    invoke-static {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 137
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 138
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public exitSuccessed()V
    .locals 2

    .line 125
    const-string v0, "channel.xiaomi"

    const-string v1, "exit successed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 127
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onSuccess()V

    :cond_0
    return-void
.end method

.method public getChannelSdkVersion()Ljava/lang/String;
    .locals 1

    .line 81
    const-string v0, "3.4.5"

    return-object v0
.end method

.method public getSdkSubVersion()Ljava/lang/String;
    .locals 1

    .line 76
    const-string v0, "28"

    return-object v0
.end method

.method public init(Landroid/app/Activity;)V
    .locals 2

    .line 25
    const-string v0, "channel.xiaomi"

    :try_start_0
    const-string v1, "init and call UserAgreed1"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->onUserAgreed(Landroid/content/Context;)V

    .line 29
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->initSuccessed()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 31
    const-string v1, "init Exception"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    invoke-static {p1}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 33
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->INIT:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {p1, v0}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    .line 34
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->initFailed(Ljava/lang/Throwable;)V

    return-void
.end method

.method public initFailed(Ljava/lang/String;)V
    .locals 2

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "init failed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 117
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    const-string v1, ""

    if-nez p1, :cond_0

    move-object p1, v1

    :cond_0
    invoke-interface {v0, p1, v1}, Lcom/bantuxiaomi/notifier/InitNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public initFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 104
    const-string v0, "channel.xiaomi"

    const-string v1, "init failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    invoke-static {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 106
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 107
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Lcom/bantuxiaomi/notifier/InitNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public initSuccessed()V
    .locals 2

    .line 94
    const-string v0, "channel.xiaomi"

    const-string v1, "init successed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/InitNotifier;->onSuccess()V

    :cond_0
    return-void
.end method

.method public isShowExitDialog()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
