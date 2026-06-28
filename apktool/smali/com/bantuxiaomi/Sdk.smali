.class public Lcom/bantuxiaomi/Sdk;
.super Ljava/lang/Object;
.source "Sdk.java"


# static fields
.field private static final c:Ljava/lang/String; = "BaseLib.Sdk"

.field private static d:Lcom/bantuxiaomi/Sdk;

.field private static e:Lcom/bantuxiaomi/b/a;


# instance fields
.field public a:Z

.field public b:Z

.field private f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

.field private g:Landroid/app/Activity;

.field private h:Landroid/content/Context;

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:Z

.field private m:Z

.field private n:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 34
    sput-object v0, Lcom/bantuxiaomi/Sdk;->d:Lcom/bantuxiaomi/Sdk;

    .line 36
    sput-object v0, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object v1, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 42
    iput-object v1, p0, Lcom/bantuxiaomi/Sdk;->h:Landroid/content/Context;

    .line 45
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->i:Z

    .line 46
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->a:Z

    .line 47
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->b:Z

    .line 48
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->j:Z

    .line 49
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->k:Z

    .line 50
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->l:Z

    .line 51
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->m:Z

    .line 52
    iput-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->n:Z

    .line 58
    invoke-static {}, Lcom/bantuxiaomi/utility/a;->a()Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 59
    return-void
.end method

.method private a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "productCode"    # Ljava/lang/String;
    .param p3, "productKey"    # Ljava/lang/String;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 110
    iput-object p1, p0, Lcom/bantuxiaomi/Sdk;->g:Landroid/app/Activity;

    .line 114
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v3

    .line 115
    sget-object v4, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-array v5, v1, [Ljava/lang/Object;

    aput-object p1, v5, v2

    invoke-virtual {v3, v4, v5}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 121
    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v3

    .line 123
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    .line 122
    :goto_0
    invoke-virtual {v3, v1}, Lcom/bantuxiaomi/Platform;->setIsLandScape(Z)Lcom/bantuxiaomi/Platform;

    .line 125
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/bantuxiaomi/utility/AppConfig;->setProductCode(Ljava/lang/String;)V

    .line 126
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/bantuxiaomi/utility/AppConfig;->setProductKey(Ljava/lang/String;)V

    .line 128
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    .line 129
    iget-object v2, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v2}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtSdk()Lcom/bantuxiaomi/apiadapter/ISdkAdapter;

    move-result-object v2

    invoke-interface {v2}, Lcom/bantuxiaomi/apiadapter/ISdkAdapter;->getSdkSubVersion()Ljava/lang/String;

    move-result-object v2

    .line 128
    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/utility/AppConfig;->setSdkSubVersion(Ljava/lang/String;)V

    .line 130
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    .line 131
    iget-object v2, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v2}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtSdk()Lcom/bantuxiaomi/apiadapter/ISdkAdapter;

    move-result-object v2

    invoke-interface {v2}, Lcom/bantuxiaomi/apiadapter/ISdkAdapter;->getChannelSdkVersion()Ljava/lang/String;

    move-result-object v2

    .line 130
    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/utility/AppConfig;->setChannelSdkVersion(Ljava/lang/String;)V

    .line 132
    iget-boolean v1, p0, Lcom/bantuxiaomi/Sdk;->i:Z

    if-eqz v1, :cond_0

    .line 133
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bantuxiaomi/Sdk;->i:Z

    .line 138
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/net/Connect;->a()V

    .line 143
    invoke-static {}, Lcom/bantuxiaomi/ex/ExCollector;->a()V

    .line 145
    iget-object v1, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v1}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtSdk()Lcom/bantuxiaomi/apiadapter/ISdkAdapter;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/Sdk;->g:Landroid/app/Activity;

    invoke-interface {v1, v2}, Lcom/bantuxiaomi/apiadapter/ISdkAdapter;->init(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 151
    :goto_1
    return-void

    :cond_1
    move v1, v2

    .line 123
    goto :goto_0

    .line 146
    :catch_0
    move-exception v0

    .line 147
    .local v0, "ex":Ljava/lang/Exception;
    const-string v1, "BaseLib.Sdk"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "=>init Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 149
    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->INIT:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v0, v1}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_1
.end method

.method public static getInstance()Lcom/bantuxiaomi/Sdk;
    .locals 1

    .prologue
    .line 67
    sget-object v0, Lcom/bantuxiaomi/Sdk;->d:Lcom/bantuxiaomi/Sdk;

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Lcom/bantuxiaomi/Sdk;

    invoke-direct {v0}, Lcom/bantuxiaomi/Sdk;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/Sdk;->d:Lcom/bantuxiaomi/Sdk;

    .line 70
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/Sdk;->d:Lcom/bantuxiaomi/Sdk;

    return-object v0
.end method


# virtual methods
.method public exit(Landroid/app/Activity;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 175
    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v1

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 176
    aput-object p1, v3, v4

    .line 175
    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 178
    invoke-static {}, Lcom/bantuxiaomi/utility/g;->c()Lcom/bantuxiaomi/utility/g;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/g;->a()V

    .line 188
    iget-boolean v1, p0, Lcom/bantuxiaomi/Sdk;->j:Z

    if-eqz v1, :cond_0

    .line 189
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bantuxiaomi/Sdk;->j:Z

    .line 193
    :cond_0
    iget-object v1, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v1}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtSdk()Lcom/bantuxiaomi/apiadapter/ISdkAdapter;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bantuxiaomi/apiadapter/ISdkAdapter;->exit(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 198
    :goto_0
    return-void

    .line 194
    :catch_0
    move-exception v0

    .line 195
    .local v0, "ex":Ljava/lang/Exception;
    const-string v1, "BaseLib.Sdk"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exit Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 1

    .prologue
    .line 372
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->g:Landroid/app/Activity;

    return-object v0
.end method

.method public getClassLoader()Ljava/lang/ClassLoader;
    .locals 1

    .prologue
    .line 362
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0
.end method

.method public getResources()Landroid/content/res/Resources;
    .locals 1

    .prologue
    .line 368
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    return-object v0
.end method

.method public init(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 80
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/AppConfig;->getProductKey()Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-direct {p0, p1, v0, v1}, Lcom/bantuxiaomi/Sdk;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    return-void
.end method

.method public init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "productCode"    # Ljava/lang/String;
    .param p3, "productKey"    # Ljava/lang/String;

    .prologue
    .line 95
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 96
    .end local p2    # "productCode":Ljava/lang/String;
    :cond_0
    :goto_0
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 95
    .end local p3    # "productKey":Ljava/lang/String;
    :cond_1
    :goto_1
    invoke-direct {p0, p1, p2, p3}, Lcom/bantuxiaomi/Sdk;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    return-void

    .line 95
    .restart local p2    # "productCode":Ljava/lang/String;
    .restart local p3    # "productKey":Ljava/lang/String;
    :cond_2
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 96
    .end local p2    # "productCode":Ljava/lang/String;
    :cond_3
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductKey()Ljava/lang/String;

    move-result-object p3

    goto :goto_1
.end method

.method public isSDKShowExitDialog()Z
    .locals 1

    .prologue
    .line 164
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtSdk()Lcom/bantuxiaomi/apiadapter/ISdkAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/ISdkAdapter;->isShowExitDialog()Z

    move-result v0

    return v0
.end method

.method public onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "requestCode"    # I
    .param p3, "resultCode"    # I
    .param p4, "data"    # Landroid/content/Intent;

    .prologue
    .line 330
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V

    .line 332
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_ACTIVITY_RESULT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 333
    aput-object p1, v2, v3

    .line 332
    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 334
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 352
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 353
    return-void
.end method

.method public onCreate(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 205
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onCreate(Landroid/app/Activity;)V

    .line 206
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_CREATE:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 208
    return-void
.end method

.method public onDestroy(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 285
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onDestroy(Landroid/app/Activity;)V

    .line 287
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_DESTROY:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 288
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 341
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onNewIntent(Landroid/content/Intent;)V

    .line 342
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_NEW_INTENT:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, ""

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 343
    return-void
.end method

.method public onPause(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 216
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onPause(Landroid/app/Activity;)V

    .line 217
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_PAUSE:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 218
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .prologue
    .line 347
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 348
    return-void
.end method

.method public onRestart(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v3, 0x0

    .line 252
    iget-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->k:Z

    if-eqz v0, :cond_0

    .line 253
    iput-boolean v3, p0, Lcom/bantuxiaomi/Sdk;->k:Z

    .line 256
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/Payment;->a:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->m:Z

    if-eqz v0, :cond_1

    .line 257
    iput-boolean v3, p0, Lcom/bantuxiaomi/Sdk;->m:Z

    .line 260
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iput-boolean v3, v0, Lcom/bantuxiaomi/Payment;->a:Z

    .line 261
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onRestart(Landroid/app/Activity;)V

    .line 262
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_RESTART:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 263
    return-void
.end method

.method public onResume(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 225
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onResume(Landroid/app/Activity;)V

    .line 226
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_RESUME:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 227
    return-void
.end method

.method public onStart(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 270
    iput-object p1, p0, Lcom/bantuxiaomi/Sdk;->g:Landroid/app/Activity;

    .line 271
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onStart(Landroid/app/Activity;)V

    .line 272
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_START:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 273
    return-void
.end method

.method public onStop(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v3, 0x0

    .line 234
    iget-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->l:Z

    if-eqz v0, :cond_0

    .line 235
    iput-boolean v3, p0, Lcom/bantuxiaomi/Sdk;->l:Z

    .line 238
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/Payment;->getInstance()Lcom/bantuxiaomi/Payment;

    move-result-object v0

    iget-boolean v0, v0, Lcom/bantuxiaomi/Payment;->a:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bantuxiaomi/Sdk;->n:Z

    if-eqz v0, :cond_1

    .line 239
    iput-boolean v3, p0, Lcom/bantuxiaomi/Sdk;->n:Z

    .line 242
    :cond_1
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onStop(Landroid/app/Activity;)V

    .line 243
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ON_STOP:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 244
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    .param p1, "hasFocus"    # Z

    .prologue
    .line 357
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onWindowFocusChanged(Z)V

    .line 358
    return-void
.end method

.method public registerGlobalReceiver(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 296
    if-eqz p1, :cond_0

    sget-object v1, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;

    if-nez v1, :cond_0

    .line 297
    iput-object p1, p0, Lcom/bantuxiaomi/Sdk;->h:Landroid/content/Context;

    .line 298
    new-instance v1, Lcom/bantuxiaomi/b/a;

    invoke-direct {v1}, Lcom/bantuxiaomi/b/a;-><init>()V

    sput-object v1, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;

    .line 299
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 300
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 301
    sget-object v1, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 303
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method public showPrivace(Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;

    .prologue
    const/4 v4, 0x0

    .line 394
    const-string v1, "showPrivace"

    invoke-static {p1, v1}, Lcom/bantuxiaomi/utility/k;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 395
    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-direct {v1, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;-><init>(Landroid/content/Context;)V

    const-string v2, "\u7528\u6237\u534f\u8bae\u548c\u9690\u79c1\u653f\u7b56"

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    move-result-object v1

    const-string v2, "\u540c\u610f"

    new-instance v3, Lcom/bantuxiaomi/Sdk$1;

    invoke-direct {v3, p0, p1, p2}, Lcom/bantuxiaomi/Sdk$1;-><init>(Lcom/bantuxiaomi/Sdk;Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    move-result-object v1

    .line 403
    const-string v2, "\u4e0d\u540c\u610f"

    new-instance v3, Lcom/bantuxiaomi/Sdk$2;

    invoke-direct {v3, p0, p2}, Lcom/bantuxiaomi/Sdk$2;-><init>(Lcom/bantuxiaomi/Sdk;Lcom/bantuxiaomi/BaseCallBack;)V

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    move-result-object v1

    .line 410
    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/v;

    move-result-object v0

    .line 411
    .local v0, "privaceDialog":Lcom/bantuxiaomi/apiadapter/channel/check/v;
    invoke-virtual {v0, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/v;->setCancelable(Z)V

    .line 412
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/v;->show()V

    .line 418
    .end local v0    # "privaceDialog":Lcom/bantuxiaomi/apiadapter/channel/check/v;
    :goto_0
    return-void

    .line 414
    :cond_0
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, ""

    aput-object v2, v1, v4

    invoke-interface {p2, v1}, Lcom/bantuxiaomi/BaseCallBack;->onSuccess([Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 376
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->startActivity(Landroid/content/Intent;)V

    .line 377
    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "requestCode"    # I

    .prologue
    .line 380
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->f:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->startActivityForResult(Landroid/content/Intent;I)V

    .line 381
    return-void
.end method

.method public unregisterGlobalReceiver()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 311
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->h:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;

    if-eqz v0, :cond_0

    .line 313
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk;->h:Landroid/content/Context;

    sget-object v1, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 314
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 319
    :cond_0
    :goto_0
    return-void

    .line 316
    :catch_0
    move-exception v0

    sput-object v2, Lcom/bantuxiaomi/Sdk;->e:Lcom/bantuxiaomi/b/a;

    goto :goto_0
.end method
