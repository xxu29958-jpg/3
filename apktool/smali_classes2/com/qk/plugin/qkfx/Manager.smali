.class public Lcom/qk/plugin/qkfx/Manager;
.super Ljava/lang/Object;
.source "Manager.java"

# interfaces
.implements Lcom/quicksdk/plugin/IPluginInit;


# static fields
.field public static final TAG:Ljava/lang/String; = "plugin.qkfx"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public registerPlugins(Lcom/quicksdk/plugin/PluginManager;)V
    .locals 2
    .param p1, "pluginManager"    # Lcom/quicksdk/plugin/PluginManager;

    .prologue
    .line 16
    const-string v0, "plugin.qkfx"

    const-string v1, "registerPlugins"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    sget-object v0, Lcom/quicksdk/plugin/PluginNode;->SET_GAME_ROLE:Lcom/quicksdk/plugin/PluginNode;

    new-instance v1, Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-direct {v1}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;-><init>()V

    invoke-virtual {p1, v0, v1}, Lcom/quicksdk/plugin/PluginManager;->registerPlugin(Lcom/quicksdk/plugin/PluginNode;Lcom/quicksdk/plugin/IPlugin;)V

    .line 19
    return-void
.end method
