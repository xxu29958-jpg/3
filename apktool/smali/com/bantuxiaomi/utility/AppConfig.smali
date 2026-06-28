.class public Lcom/bantuxiaomi/utility/AppConfig;
.super Ljava/lang/Object;
.source "AppConfig.java"


# static fields
.field private static final c:Ljava/lang/String; = "AppConfig"

.field private static d:Lcom/bantuxiaomi/utility/AppConfig;


# instance fields
.field public a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private e:Landroid/content/Context;

.field private f:Z

.field private g:Z

.field private h:I

.field private i:I

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:I

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private t:Ljava/lang/String;

.field private u:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 17
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/utility/AppConfig;->d:Lcom/bantuxiaomi/utility/AppConfig;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-boolean v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->f:Z

    .line 21
    iput-boolean v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->g:Z

    .line 22
    iput v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->h:I

    .line 23
    iput v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->i:I

    .line 25
    const-string v0, "0"

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->j:Ljava/lang/String;

    .line 26
    const-string v0, "0"

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    .line 28
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->l:Ljava/lang/String;

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->m:Ljava/lang/String;

    .line 31
    const-string v0, "2.8.1"

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->n:Ljava/lang/String;

    .line 32
    const-string v0, "0.0.1"

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->o:Ljava/lang/String;

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->p:Ljava/lang/String;

    .line 34
    iput v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->q:I

    .line 36
    const-string v0, "1"

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->r:Ljava/lang/String;

    .line 37
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->s:Ljava/lang/String;

    .line 39
    const-string v0, "\u6e38\u620f\u8fd8\u672a\u6b63\u5f0f\u5f00\u670d\uff0c\u8bf7\u5173\u6ce8\u6e38\u620f\u5b98\u7f51\u4e86\u89e3\u5f00\u670d\u8be6\u60c5"

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->t:Ljava/lang/String;

    .line 40
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->u:Ljava/lang/Boolean;

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->a:Ljava/util/HashMap;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->b:Ljava/util/HashMap;

    .line 13
    return-void
.end method

.method private a()V
    .locals 9

    .prologue
    .line 101
    const-string v4, "product_code"

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 102
    .local v0, "configProductCode":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 103
    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->l:Ljava/lang/String;

    .line 106
    :cond_0
    const-string v4, "product_key"

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 107
    .local v1, "configProductKey":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 108
    iput-object v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->m:Ljava/lang/String;

    .line 120
    :cond_1
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 121
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    const-wide v7, 0x40f86a0000000000L    # 100000.0

    mul-double/2addr v5, v7

    double-to-int v5, v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 120
    invoke-static {v4}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->r:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    :goto_0
    :try_start_1
    iget-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->e:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, p0, Lcom/bantuxiaomi/utility/AppConfig;->e:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    iput v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->q:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 135
    :goto_1
    :try_start_2
    const-string v4, "channel_type"

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 136
    .local v2, "xmlChannelType":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 137
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->i:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 150
    .end local v2    # "xmlChannelType":Ljava/lang/String;
    :cond_2
    :goto_2
    const-string v4, "check_version"

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->j:Ljava/lang/String;

    .line 153
    const-string v4, "uid_prefix"

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    .line 154
    iget-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, ""

    :goto_3
    iput-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    .line 157
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "_server_ip_config"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 158
    .local v3, "xmlServerIp":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 159
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->s:Ljava/lang/String;

    .line 161
    :cond_3
    return-void

    .line 123
    .end local v3    # "xmlServerIp":Ljava/lang/String;
    :catch_0
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 130
    :catch_1
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 147
    :catch_2
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    .line 154
    :cond_4
    iget-object v4, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    goto :goto_3
.end method

.method public static getInstance()Lcom/bantuxiaomi/utility/AppConfig;
    .locals 1

    .prologue
    .line 51
    sget-object v0, Lcom/bantuxiaomi/utility/AppConfig;->d:Lcom/bantuxiaomi/utility/AppConfig;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Lcom/bantuxiaomi/utility/AppConfig;

    invoke-direct {v0}, Lcom/bantuxiaomi/utility/AppConfig;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/utility/AppConfig;->d:Lcom/bantuxiaomi/utility/AppConfig;

    .line 55
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/utility/AppConfig;->d:Lcom/bantuxiaomi/utility/AppConfig;

    return-object v0
.end method


# virtual methods
.method public addConfigArrays(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 496
    .local p2, "arrays":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 497
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    return-void
.end method

.method public addConfigValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 484
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 485
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 488
    return-void
.end method

.method public getAPIServers()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 460
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 462
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "_server_config"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 463
    .local v1, "serverConfigName":Ljava/lang/String;
    iget-object v2, p0, Lcom/bantuxiaomi/utility/AppConfig;->b:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 464
    iget-object v2, p0, Lcom/bantuxiaomi/utility/AppConfig;->b:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 465
    iget-object v2, p0, Lcom/bantuxiaomi/utility/AppConfig;->b:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    check-cast v0, Ljava/util/List;

    .line 475
    .restart local v0    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    return-object v0
.end method

.method public getAndroidIDwithSDK(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 519
    const-string v0, "0"

    return-object v0
.end method

.method public getChannelSdkVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 303
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->p:Ljava/lang/String;

    return-object v0
.end method

.method public getChannelType()I
    .locals 1

    .prologue
    .line 338
    iget v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->i:I

    return v0
.end method

.method public getCheckChannelType()I
    .locals 2

    .prologue
    .line 348
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    const-string v1, "noSendCPChannelCode"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 349
    const/4 v0, 0x0

    .line 351
    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->i:I

    goto :goto_0
.end method

.method public getColseServerMsg()Ljava/lang/String;
    .locals 1

    .prologue
    .line 388
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->t:Ljava/lang/String;

    return-object v0
.end method

.method public getConfigValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "configKey"    # Ljava/lang/String;

    .prologue
    .line 425
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 426
    if-nez v0, :cond_0

    .line 427
    const-string v0, "AppConfig"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\u53c2\u6570\u4e0d\u5b58\u5728"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    const-string v0, ""

    .line 430
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0
.end method

.method public getDebugMode()Z
    .locals 1

    .prologue
    .line 196
    iget-boolean v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->g:Z

    return v0
.end method

.method public getIsCloseServer()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 406
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->u:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getNetType()I
    .locals 1

    .prologue
    .line 205
    iget v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->h:I

    return v0
.end method

.method public getOaid()Ljava/lang/String;
    .locals 3

    .prologue
    .line 505
    const-string v0, ""

    sget-object v1, Lcom/bantuxiaomi/utility/AppConfig;->d:Lcom/bantuxiaomi/utility/AppConfig;

    const-string v2, "channel_oaid"

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 506
    sget-object v0, Lcom/bantuxiaomi/utility/AppConfig;->d:Lcom/bantuxiaomi/utility/AppConfig;

    const-string v1, "plugin_oaid"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 508
    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/bantuxiaomi/utility/AppConfig;->d:Lcom/bantuxiaomi/utility/AppConfig;

    const-string v1, "channel_oaid"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getOaidwithSDK(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 513
    const-string v0, "0"

    .line 515
    return-object v0
.end method

.method public getProductCode()Ljava/lang/String;
    .locals 2

    .prologue
    .line 223
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->l:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 225
    const-string v0, "AppConfig"

    const-string v1, "getProductCode return empty error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->l:Ljava/lang/String;

    return-object v0
.end method

.method public getProductKey()Ljava/lang/String;
    .locals 2

    .prologue
    .line 245
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->m:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    const-string v0, "AppConfig"

    const-string v1, "getProductKey return empty error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->m:Ljava/lang/String;

    return-object v0
.end method

.method public getProductVersionCode()I
    .locals 1

    .prologue
    .line 328
    iget v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->q:I

    return v0
.end method

.method public getResId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "defType"    # Ljava/lang/String;

    .prologue
    .line 524
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getSdkSubVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 285
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->o:Ljava/lang/String;

    return-object v0
.end method

.method public getSdkVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 267
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->n:Ljava/lang/String;

    return-object v0
.end method

.method public getServerIPConfigURL()Ljava/lang/String;
    .locals 1

    .prologue
    .line 379
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->s:Ljava/lang/String;

    return-object v0
.end method

.method public getSessionID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 321
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->r:Ljava/lang/String;

    return-object v0
.end method

.method public getUidPrefix()Ljava/lang/String;
    .locals 1

    .prologue
    .line 370
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    return-object v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 5
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 64
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->e:Landroid/content/Context;

    .line 67
    invoke-static {p1}, Lcom/bantuxiaomi/utility/c;->a(Landroid/content/Context;)V

    .line 69
    const-string v0, "product_code"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->l:Ljava/lang/String;

    :cond_0
    const-string v0, "product_key"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->m:Ljava/lang/String;

    :cond_1
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v3, 0x40f86a0000000000L    # 100000.0

    mul-double/2addr v1, v3

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->r:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    iput v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->q:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :goto_1
    :try_start_2
    const-string v0, "channel_type"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->i:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :cond_2
    :goto_2
    const-string v0, "check_version"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->j:Ljava/lang/String;

    const-string v0, "uid_prefix"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ""

    :goto_3
    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "_server_ip_config"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->s:Ljava/lang/String;

    .line 70
    :cond_3
    return-void

    .line 69
    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->k:Ljava/lang/String;

    goto :goto_3
.end method

.method public isCheckVersion()Ljava/lang/Boolean;
    .locals 2

    .prologue
    .line 361
    const-string v0, "1"

    iget-object v1, p0, Lcom/bantuxiaomi/utility/AppConfig;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public isLandScape()Z
    .locals 1

    .prologue
    .line 178
    iget-boolean v0, p0, Lcom/bantuxiaomi/utility/AppConfig;->f:Z

    return v0
.end method

.method public isShowExistDialog()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 446
    const/4 v0, 0x0

    return v0
.end method

.method public setChannelSdkVersion(Ljava/lang/String;)V
    .locals 0
    .param p1, "channelSdkVersion"    # Ljava/lang/String;

    .prologue
    .line 312
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->p:Ljava/lang/String;

    .line 313
    return-void
.end method

.method public setCloseServerMsg(Ljava/lang/String;)V
    .locals 0
    .param p1, "colseServerMsg"    # Ljava/lang/String;

    .prologue
    .line 397
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->t:Ljava/lang/String;

    .line 398
    return-void
.end method

.method public setDebugMode(Z)V
    .locals 0
    .param p1, "debugMode"    # Z

    .prologue
    .line 187
    iput-boolean p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->g:Z

    .line 188
    return-void
.end method

.method public setIsCloseServer(Ljava/lang/Boolean;)V
    .locals 0
    .param p1, "isCloseServer"    # Ljava/lang/Boolean;

    .prologue
    .line 415
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->u:Ljava/lang/Boolean;

    .line 416
    return-void
.end method

.method public setIsLandScape(Z)V
    .locals 0
    .param p1, "isLandScape"    # Z

    .prologue
    .line 169
    iput-boolean p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->f:Z

    .line 170
    return-void
.end method

.method public setNetType(I)V
    .locals 0
    .param p1, "netType"    # I

    .prologue
    .line 214
    iput p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->h:I

    .line 215
    return-void
.end method

.method public setProductCode(Ljava/lang/String;)V
    .locals 0
    .param p1, "productCode"    # Ljava/lang/String;

    .prologue
    .line 236
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->l:Ljava/lang/String;

    .line 237
    return-void
.end method

.method public setProductKey(Ljava/lang/String;)V
    .locals 0
    .param p1, "productKey"    # Ljava/lang/String;

    .prologue
    .line 258
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->m:Ljava/lang/String;

    .line 259
    return-void
.end method

.method public setSdkSubVersion(Ljava/lang/String;)V
    .locals 0
    .param p1, "sdkSubVersion"    # Ljava/lang/String;

    .prologue
    .line 294
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->o:Ljava/lang/String;

    .line 295
    return-void
.end method

.method public setSdkVersion(Ljava/lang/String;)V
    .locals 0
    .param p1, "sdkVersion"    # Ljava/lang/String;

    .prologue
    .line 276
    iput-object p1, p0, Lcom/bantuxiaomi/utility/AppConfig;->n:Ljava/lang/String;

    .line 277
    return-void
.end method

.method public setShowExistDialog(Z)V
    .locals 0
    .param p1, "dialogShow"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 439
    return-void
.end method
