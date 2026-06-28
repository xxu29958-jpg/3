.class public Lcom/bantuxiaomi/Extend;
.super Ljava/lang/Object;
.source "Extend.java"


# static fields
.field private static a:Lcom/bantuxiaomi/Extend;


# instance fields
.field private b:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/Extend;->a:Lcom/bantuxiaomi/Extend;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/Extend;->b:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 26
    invoke-static {}, Lcom/bantuxiaomi/utility/a;->a()Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/Extend;->b:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    .line 27
    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/Extend;
    .locals 1

    .prologue
    .line 30
    sget-object v0, Lcom/bantuxiaomi/Extend;->a:Lcom/bantuxiaomi/Extend;

    if-nez v0, :cond_0

    .line 31
    new-instance v0, Lcom/bantuxiaomi/Extend;

    invoke-direct {v0}, Lcom/bantuxiaomi/Extend;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/Extend;->a:Lcom/bantuxiaomi/Extend;

    .line 33
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/Extend;->a:Lcom/bantuxiaomi/Extend;

    return-object v0
.end method


# virtual methods
.method public varargs callAD(Landroid/app/Activity;ILjava/lang/String;Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "adParams"    # Ljava/lang/String;
    .param p4, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;
    .param p5, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 163
    const-string v0, "BaseLib3"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callPlugin  funcType : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->CALL_AD:Lcom/bantuxiaomi/plugin/PluginNode;

    move-object v1, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Landroid/app/Activity;Lcom/bantuxiaomi/plugin/PluginNode;ILjava/lang/String;Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V

    .line 165
    return-void
.end method

.method public callFunction(Landroid/app/Activity;I)Ljava/lang/String;
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I

    .prologue
    .line 175
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 176
    iget-object v0, p0, Lcom/bantuxiaomi/Extend;->b:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtExtend()Lcom/bantuxiaomi/apiadapter/IExtendAdapter;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/apiadapter/IExtendAdapter;->callFunction(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public varargs callFunctionWithParams(Landroid/app/Activity;I[Ljava/lang/Object;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 188
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p3, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 189
    iget-object v0, p0, Lcom/bantuxiaomi/Extend;->b:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtExtend()Lcom/bantuxiaomi/apiadapter/IExtendAdapter;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/bantuxiaomi/apiadapter/IExtendAdapter;->callFunctionWithParams(Landroid/app/Activity;I[Ljava/lang/Object;)V

    .line 190
    return-void
.end method

.method public varargs callFunctionWithParamsCallBack(Landroid/app/Activity;ILcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 8
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;
    .param p4, "infos"    # [Ljava/lang/Object;

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 202
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    new-array v2, v7, [Ljava/lang/Object;

    aput-object p1, v2, v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    aput-object p4, v2, v6

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 203
    const/16 v0, 0x69

    if-ne p2, v0, :cond_0

    .line 204
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    new-array v2, v7, [Ljava/lang/Object;

    aput-object p1, v2, v5

    const/16 v3, 0x2767

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v4

    aput-object v4, v3, v5

    aput-object v3, v2, v6

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/Extend;->b:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtExtend()Lcom/bantuxiaomi/apiadapter/IExtendAdapter;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/bantuxiaomi/apiadapter/IExtendAdapter;->callFunctionWithParamsCallBack(Landroid/app/Activity;ILcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V

    .line 207
    return-void
.end method

.method public varargs callPlugin(Landroid/app/Activity;ILcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;
    .param p4, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 148
    const-string v0, "BaseLib2"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callPlugin  funcType : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p4, v2, v3

    invoke-virtual {v0, v1, p3, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V

    .line 150
    return-void
.end method

.method public varargs callPlugin(Landroid/app/Activity;I[Ljava/lang/Object;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 139
    const-string v0, "BaseLib1"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callPlugin  funcType : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p3, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 141
    return-void
.end method

.method public varargs callPluginAD(Landroid/app/Activity;ILcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;
    .param p4, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 158
    const-string v0, "BaseLib3"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callPlugin  funcType : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p4, v2, v3

    invoke-virtual {v0, v1, p3, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;Lcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V

    .line 160
    return-void
.end method

.method public getChannelType()I
    .locals 1

    .prologue
    .line 42
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getCheckChannelType()I

    move-result v0

    return v0
.end method

.method public getDeviceID(Landroid/app/Activity;)Ljava/lang/String;
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 77
    :try_start_0
    invoke-static {p1}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/f;->a()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 80
    :goto_0
    return-object v1

    .line 78
    :catch_0
    move-exception v0

    .line 79
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "quick"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceID erro"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const-string v1, ""

    goto :goto_0
.end method

.method public getExtrasConfig(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 66
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOAID(Landroid/app/Activity;)Ljava/lang/String;
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 94
    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/AppConfig;->getOaid()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 97
    :goto_0
    return-object v1

    .line 95
    :catch_0
    move-exception v0

    .line 96
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "quick"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getOaid erro"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    const-string v1, ""

    goto :goto_0
.end method

.method public getParentChannelType()I
    .locals 2

    .prologue
    .line 51
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    const-string v1, "parent_channelcode"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v0

    .line 54
    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    const-string v1, "parent_channelcode"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0
.end method

.method public isFunctionSupported(I)Z
    .locals 1
    .param p1, "funcType"    # I

    .prologue
    .line 109
    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    .line 110
    const/4 v0, 0x1

    .line 112
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/Extend;->b:Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtExtend()Lcom/bantuxiaomi/apiadapter/IExtendAdapter;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/apiadapter/IExtendAdapter;->isFunctionSupported(I)Z

    move-result v0

    goto :goto_0
.end method

.method public uploadNode(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "eventCode"    # Ljava/lang/String;
    .param p3, "eventParams"    # Ljava/lang/String;

    .prologue
    .line 121
    const/4 v0, 0x0

    invoke-static {p1, p2, p3, v0}, Lcom/bantuxiaomi/utility/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    return-void
.end method

.method public uploadNode(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "eventCode"    # Ljava/lang/String;
    .param p3, "eventParams"    # Ljava/lang/String;
    .param p4, "deviceID"    # Ljava/lang/String;

    .prologue
    .line 130
    invoke-static {p1, p2, p3, p4}, Lcom/bantuxiaomi/utility/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    return-void
.end method
