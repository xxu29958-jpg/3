.class public Lcom/bantuxiaomi/GameApplication;
.super Lcom/bantuxiaomi/apiadapter/xiaomi/ChannelApplication;
.source "QuickSdkApplication.java"


# instance fields
.field private a:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/xiaomi/ChannelApplication;-><init>()V

    .line 22
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/GameApplication;->a:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 20
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 2
    .param p1, "base"    # Landroid/content/Context;

    .prologue
    .line 26
    const-string v0, "BaseLib"

    const-string v1, "QuickSdkApplication attachBaseContext"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/utility/AppConfig;->init(Landroid/content/Context;)V

    .line 30
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/ChannelApplication;->attachBaseContext(Landroid/content/Context;)V

    .line 32
    :try_start_0
    invoke-static {p0}, Landroid/support/multidex/MultiDex;->install(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    :goto_0
    return-void

    .line 36
    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 37
    const-string v0, "BaseLib"

    const-string v1, "QuickSdkApplication attachBaseContext"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public loadLib()V
    .locals 0

    return-void
.end method

.method public onCreate()V
    .locals 5

    .prologue
    .line 45
    const-string v0, "BaseLib"

    const-string v1, "QuickSdkApplication onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    invoke-static {}, Lcom/bantuxiaomi/utility/a;->a()Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/GameApplication;->a:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 48
    iget-object v0, p0, Lcom/bantuxiaomi/GameApplication;->a:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/bantuxiaomi/apiadapter/IActivityAdapter;->onApplicationInit(Landroid/content/Context;)V

    .line 49
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Landroid/content/Context;)V

    .line 50
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v3, 0x1

    .line 51
    sget-object v4, Lcom/bantuxiaomi/plugin/PluginStatus;->ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v4, v2, v3

    .line 50
    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 52
    invoke-super {p0}, Lcom/bantuxiaomi/apiadapter/xiaomi/ChannelApplication;->onCreate()V

    const-string v0, "trpatch"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameApplication;->loadLib()V

    .line 71
    return-void
.end method
