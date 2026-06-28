.class public Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;
.super Ljava/lang/Object;
.source "SdkAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/ISdkAdapter;


# static fields
.field private static c:Z


# instance fields
.field private final a:Ljava/lang/String;

.field private b:Lcom/bantuxiaomi/apiadapter/channel/check/n;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const/4 v0, 0x0

    sput-boolean v0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->c:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, "quicksdk apiadapter.undefined"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->a:Ljava/lang/String;

    .line 15
    return-void
.end method

.method public static setChannelHasExitDialog(Z)V
    .locals 0
    .param p0, "b"    # Z

    .prologue
    .line 96
    sput-boolean p0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->c:Z

    .line 97
    return-void
.end method


# virtual methods
.method public checkUpdate(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 35
    const-string v0, "quicksdk apiadapter.undefined"

    const-string v1, "checkUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    return-void
.end method

.method public exit(Landroid/app/Activity;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 40
    const-string v0, "quicksdk apiadapter.undefined"

    const-string v1, "exit"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->l()V

    .line 42
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->isShowExitDialog()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 43
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;-><init>(Landroid/content/Context;)V

    const-string v1, "QuickSDK\u9000\u51fa"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;

    move-result-object v0

    .line 44
    const-string v1, "\u6a21\u62df\u6e20\u9053\u9000\u51fa\u6846\uff0c\u901a\u8fc7\u60ac\u6d6e\u6846\u4e0a\u7684\u9000\u51fa\u5207\u6362\uff0c\u53ef\u4ee5\u8bbe\u7f6e\u6e20\u9053\u662f\u5426\u6709\u9000\u51fa\u6846\u3002\u5f53\u6e20\u9053\u6709\u9000\u51fa\u6846\u65f6\uff0c\u5e94\u663e\u793aQuickSDK\u7684\u9000\u51fa\u6846\uff1b\u5f53\u6e20\u9053\u6ca1\u6709\u9000\u51fa\u6846\u65f6\uff0c\u5e94\u663e\u793a\u6e38\u620f\u7684\u9000\u51fa\u6846\u3002"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->b(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;

    move-result-object v0

    .line 45
    const-string v1, "\u53d6\u6d88"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$1;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$1;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;

    move-result-object v0

    .line 53
    const-string v1, "\u9000\u51fa"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$2;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$2;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;

    move-result-object v0

    .line 62
    new-instance v1, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$3;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$3;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/n;

    move-result-object v0

    .line 43
    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->b:Lcom/bantuxiaomi/apiadapter/channel/check/n;

    .line 71
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->b:Lcom/bantuxiaomi/apiadapter/channel/check/n;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/n;->show()V

    .line 78
    :cond_0
    :goto_0
    return-void

    .line 73
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c()V

    .line 74
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 75
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onSuccess()V

    goto :goto_0
.end method

.method public getChannelSdkVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 87
    const-string v0, "0.0.2"

    return-object v0
.end method

.method public getSdkSubVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 82
    const-string v0, "0.0.1"

    return-object v0
.end method

.method public init(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 25
    const-string v0, "quicksdk apiadapter.undefined"

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    invoke-static {p1}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a(Landroid/app/Activity;)V

    .line 27
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->g()V

    .line 28
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 29
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/InitNotifier;->onSuccess()V

    .line 31
    :cond_0
    return-void
.end method

.method public isShowExitDialog()Z
    .locals 1

    .prologue
    .line 92
    sget-boolean v0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->c:Z

    return v0
.end method
