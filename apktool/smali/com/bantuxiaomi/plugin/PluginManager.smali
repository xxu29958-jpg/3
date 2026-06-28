.class public Lcom/bantuxiaomi/plugin/PluginManager;
.super Ljava/lang/Object;
.source "PluginManager.java"


# static fields
.field private static final a:Ljava/lang/String; = "channel.PM"

.field private static b:Lcom/bantuxiaomi/plugin/PluginManager;


# instance fields
.field private c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Lcom/bantuxiaomi/plugin/PluginNode;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/bantuxiaomi/plugin/IPlugin;",
            ">;>;"
        }
    .end annotation
.end field

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 22
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginManager;->b:Lcom/bantuxiaomi/plugin/PluginManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/plugin/PluginManager;->d:Ljava/util/List;

    .line 27
    return-void
.end method

.method public static a()Lcom/bantuxiaomi/plugin/PluginManager;
    .locals 2

    .prologue
    .line 30
    sget-object v0, Lcom/bantuxiaomi/plugin/PluginManager;->b:Lcom/bantuxiaomi/plugin/PluginManager;

    if-nez v0, :cond_1

    .line 31
    const-class v1, Lcom/bantuxiaomi/plugin/PluginManager;

    monitor-enter v1

    .line 32
    :try_start_0
    sget-object v0, Lcom/bantuxiaomi/plugin/PluginManager;->b:Lcom/bantuxiaomi/plugin/PluginManager;

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lcom/bantuxiaomi/plugin/PluginManager;

    invoke-direct {v0}, Lcom/bantuxiaomi/plugin/PluginManager;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginManager;->b:Lcom/bantuxiaomi/plugin/PluginManager;

    .line 31
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    :cond_1
    sget-object v0, Lcom/bantuxiaomi/plugin/PluginManager;->b:Lcom/bantuxiaomi/plugin/PluginManager;

    return-object v0

    .line 31
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private varargs b(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 5
    .param p1, "node"    # Lcom/bantuxiaomi/plugin/PluginNode;
    .param p2, "objs"    # [Ljava/lang/Object;

    .prologue
    .line 200
    :try_start_0
    iget-object v2, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 201
    .local v1, "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 202
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-nez v2, :cond_1

    .line 210
    .end local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_0
    :goto_1
    const-string v2, ""

    return-object v2

    .line 202
    .restart local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_1
    :try_start_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bantuxiaomi/plugin/IPlugin;

    .line 203
    invoke-interface {v2, p2}, Lcom/bantuxiaomi/plugin/IPlugin;->callPlugin([Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 206
    .end local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :catch_0
    move-exception v0

    .line 207
    .local v0, "ex":Ljava/lang/Exception;
    const-string v2, "quick"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "callPlugin erro: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_1
.end method

.method public static b()V
    .locals 1

    .prologue
    .line 44
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginManager;->b:Lcom/bantuxiaomi/plugin/PluginManager;

    .line 45
    return-void
.end method

.method private b(Landroid/content/Context;)V
    .locals 0
    .param p1, "activity"    # Landroid/content/Context;

    return-void
.end method

.method private c()V
    .locals 8

    .prologue
    .line 86
    :try_start_0
    iget-object v3, p0, Lcom/bantuxiaomi/plugin/PluginManager;->d:Ljava/util/List;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/bantuxiaomi/plugin/PluginManager;->d:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 87
    iget-object v3, p0, Lcom/bantuxiaomi/plugin/PluginManager;->d:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 100
    :goto_1
    return-void

    .line 87
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 88
    .local v1, "pluginName":Ljava/lang/String;
    const-string v4, "channel.PM"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "pluginName = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 90
    .local v2, "refClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 91
    .local v0, "instance":Ljava/lang/Object;
    const-string v4, "registerPlugins"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Lcom/bantuxiaomi/plugin/PluginManager;

    aput-object v7, v5, v6

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 92
    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 98
    .end local v0    # "instance":Ljava/lang/Object;
    .end local v1    # "pluginName":Ljava/lang/String;
    .end local v2    # "refClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_0
    move-exception v3

    invoke-static {v3}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 95
    :cond_1
    :try_start_1
    const-string v3, "channel.PM"

    const-string v4, "no plugin"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method


# virtual methods
.method public final varargs a(Landroid/app/Activity;Lcom/bantuxiaomi/plugin/PluginNode;ILjava/lang/String;Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 9
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "node"    # Lcom/bantuxiaomi/plugin/PluginNode;
    .param p3, "funcType"    # I
    .param p4, "adParams"    # Ljava/lang/String;
    .param p5, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;
    .param p6, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 130
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    .line 131
    .local v7, "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    if-eqz v7, :cond_0

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 132
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    .line 140
    .end local v7    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_0
    :goto_1
    return-void

    .line 132
    .restart local v7    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_1
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bantuxiaomi/plugin/IPlugin;

    move-object v1, p1

    move v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    .line 133
    invoke-interface/range {v0 .. v5}, Lcom/bantuxiaomi/plugin/IPlugin;->callAD(Landroid/app/Activity;ILjava/lang/String;Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 136
    .end local v7    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :catch_0
    move-exception v6

    .line 137
    .local v6, "ex":Ljava/lang/Exception;
    const-string v0, "channel.PM"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callPlugin erro: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-static {v6}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_1
.end method

.method public final a(Landroid/content/Context;)V
    .locals 0
    .param p1, "activity"    # Landroid/content/Context;

    return-void
.end method

.method public final varargs a(Lcom/bantuxiaomi/plugin/PluginNode;Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 5
    .param p1, "node"    # Lcom/bantuxiaomi/plugin/PluginNode;
    .param p2, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;
    .param p3, "objs"    # [Ljava/lang/Object;

    .prologue
    .line 177
    :try_start_0
    iget-object v2, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 178
    .local v1, "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 179
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 188
    .end local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_0
    :goto_1
    return-void

    .line 179
    .restart local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bantuxiaomi/plugin/IPlugin;

    .line 181
    invoke-interface {v2, p2, p3}, Lcom/bantuxiaomi/plugin/IPlugin;->callPlugin(Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 184
    .end local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :catch_0
    move-exception v0

    .line 185
    .local v0, "ex":Ljava/lang/Exception;
    const-string v2, "channel.PM"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "callPlugin erro: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_1
.end method

.method public final varargs a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V
    .locals 5
    .param p1, "node"    # Lcom/bantuxiaomi/plugin/PluginNode;
    .param p2, "objs"    # [Ljava/lang/Object;

    .prologue
    .line 153
    :try_start_0
    iget-object v2, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 154
    .local v1, "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 155
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 163
    .end local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_0
    :goto_1
    return-void

    .line 155
    .restart local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bantuxiaomi/plugin/IPlugin;

    .line 156
    invoke-interface {v2, p2}, Lcom/bantuxiaomi/plugin/IPlugin;->callPlugin([Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 159
    .end local v1    # "pluginList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/bantuxiaomi/plugin/IPlugin;>;"
    :catch_0
    move-exception v0

    .line 160
    .local v0, "ex":Ljava/lang/Exception;
    const-string v2, "channel.PM"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "callPlugin erro: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_1
.end method

.method public registerPlugin(Lcom/bantuxiaomi/plugin/PluginNode;Lcom/bantuxiaomi/plugin/IPlugin;)V
    .locals 2
    .param p1, "node"    # Lcom/bantuxiaomi/plugin/PluginNode;
    .param p2, "plugin"    # Lcom/bantuxiaomi/plugin/IPlugin;

    .prologue
    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/plugin/PluginManager;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    :goto_0
    return-void

    .line 120
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
