.class public final Lcom/bantuxiaomi/net/a;
.super Ljava/lang/Object;
.source "ApiRequest.java"


# static fields
.field private static final d:Ljava/lang/String;


# instance fields
.field protected a:Lcom/quickjoy/lib/jkhttp/HttpClient;

.field private b:I

.field private c:Ljava/util/List;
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
    .locals 3

    .prologue
    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/utility/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bantuxiaomi/net/a;->d:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/16 v1, 0x1388

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    .line 51
    const/4 v0, 0x0

    iput v0, p0, Lcom/bantuxiaomi/net/a;->b:I

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    .line 55
    new-instance v0, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;

    invoke-direct {v0}, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;-><init>()V

    invoke-virtual {v0, v1}, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->connectTimeout(I)Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->readTimeout(I)Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/quickjoy/lib/jkhttp/HttpClient$Builder;->build()Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    .line 56
    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 11
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "roleName"    # Ljava/lang/String;
    .param p5, "eType"    # Ljava/lang/String;
    .param p6, "eTrace"    # Ljava/lang/String;
    .param p7, "eNum"    # Ljava/lang/String;
    .param p8, "crashNode"    # Ljava/lang/String;
    .param p9, "isCrash"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 937
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 938
    .local v2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v8, "uid"

    invoke-virtual {v2, v8, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 939
    const-string v8, "user_name"

    invoke-virtual {v2, v8, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 940
    const-string v8, "roleName"

    invoke-virtual {v2, v8, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 941
    const-string v8, "eType"

    move-object/from16 v0, p5

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 942
    const-string v8, "eTrace"

    move-object/from16 v0, p6

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 943
    const-string v8, "eNum"

    move-object/from16 v0, p7

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 944
    const-string v8, "crashMem"

    invoke-static {p1}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bantuxiaomi/utility/f;->l()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 945
    const-string v8, "crashNode"

    move-object/from16 v0, p8

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 946
    const-string v8, "totalMem"

    invoke-static {p1}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bantuxiaomi/utility/f;->k()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 947
    const-string v8, "cpuName"

    invoke-static {p1}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bantuxiaomi/utility/f;->j()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 948
    const-string v8, "isCrash"

    move-object/from16 v0, p9

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 950
    invoke-static {p1, v2}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v1

    .line 951
    .local v1, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v5

    .line 953
    .local v5, "productCode":Ljava/lang/String;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 954
    .local v3, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v8, "product_code"

    invoke-virtual {v3, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 955
    const-string v8, "json_data"

    invoke-virtual {v3, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 957
    invoke-static {v3}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v7

    .line 959
    .local v7, "sign":Ljava/lang/String;
    const/4 v8, 0x3

    new-array v4, v8, [Lcom/bantuxiaomi/net/b;

    const/4 v8, 0x0

    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "sign"

    invoke-direct {v9, v10, v7}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    const/4 v8, 0x1

    .line 960
    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "product_code"

    invoke-direct {v9, v10, v5}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    const/4 v8, 0x2

    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "json_data"

    invoke-direct {v9, v10, v1}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    .line 962
    .local v4, "params":[Lcom/bantuxiaomi/net/b;
    const-string v8, "/v2/users/postCrashData"

    invoke-direct {p0, v8, v4}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v6

    .line 964
    .local v6, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v8, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v8, v6}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v8
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 3
    .param p0, "uid"    # Ljava/lang/String;
    .param p1, "userName"    # Ljava/lang/String;
    .param p2, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p3, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/bantuxiaomi/entity/GameRoleInfo;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 716
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 717
    .local v0, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "uid"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 718
    const-string v1, "username"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    const-string v1, "serverID"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    const-string v1, "serverName"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 721
    const-string v1, "gameRoleName"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 722
    const-string v1, "gameRoleID"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    const-string v1, "gameRoleBalance"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 724
    const-string v1, "vipLevel"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 725
    const-string v1, "gameRoleLevel"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 726
    const-string v1, "partyName"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 727
    const-string v1, "message"

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {v2}, Lcom/bantuxiaomi/utility/d;->a([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 728
    new-instance v1, Lcom/bantuxiaomi/net/ApiResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v1
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;Lcom/bantuxiaomi/entity/LevelNode;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 3
    .param p0, "uid"    # Ljava/lang/String;
    .param p1, "username"    # Ljava/lang/String;
    .param p2, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p3, "sceneName"    # Ljava/lang/String;
    .param p4, "type"    # Lcom/bantuxiaomi/entity/LevelNode;
    .param p5, "desc"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/bantuxiaomi/entity/GameRoleInfo;",
            "Ljava/lang/String;",
            "Lcom/bantuxiaomi/entity/LevelNode;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 681
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 682
    .local v0, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "uid"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 683
    const-string v1, "username"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 684
    const-string v1, "serverID"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 685
    const-string v1, "serverName"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    const-string v1, "gameRoleName"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    const-string v1, "gameRoleID"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    const-string v1, "vipLevel"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 689
    const-string v1, "gameRoleLevel"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    const-string v1, "gameRoleBalance"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    const-string v1, "sceneName"

    invoke-virtual {v0, v1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 692
    const-string v1, "type"

    invoke-virtual {p4}, Lcom/bantuxiaomi/entity/LevelNode;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 693
    const-string v1, "desc"

    invoke-virtual {v0, v1, p5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    new-instance v1, Lcom/bantuxiaomi/net/ApiResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v1
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;Z)Lcom/quickjoy/lib/jkhttp/Response;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "action"    # Ljava/lang/String;
    .param p4, "isGateWay"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/quickjoy/lib/jkhttp/Response;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 196
    .local p3, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v0

    .line 197
    .local v0, "productCode":Ljava/lang/String;
    invoke-static {p1}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    .line 198
    const-string v2, "productCode"

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    const-string v2, "action"

    invoke-virtual {p3, v2, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    const-string v2, "channelCode"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    const-string v2, "time"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    const-string v2, "sdkVersion"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getSdkVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    const-string v2, "channelVersion"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelSdkVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    const-string v2, "gameVersion"

    const-string v3, "1"

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    const-string v2, "deviceId"

    const-string v3, "1"

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    const-string v2, "sign"

    invoke-static {p3}, Lcom/bantuxiaomi/utility/k;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    if-eqz p4, :cond_0

    .line 214
    new-instance v2, Lcom/quickjoy/lib/jkhttp/Request$Builder;

    invoke-direct {v2}, Lcom/quickjoy/lib/jkhttp/Request$Builder;-><init>()V

    .line 215
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    const-string v5, "dataPut"

    invoke-virtual {v4, v5}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/api/gateway"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p3}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v2

    .line 216
    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->get()Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->build()Lcom/quickjoy/lib/jkhttp/Request;

    move-result-object v1

    .line 217
    .local v1, "request":Lcom/quickjoy/lib/jkhttp/Request;
    iget-object v2, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-virtual {v2, v1}, Lcom/quickjoy/lib/jkhttp/HttpClient;->newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/HttpClient;->excute()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v2

    .line 223
    :goto_0
    return-object v2

    .line 219
    .end local v1    # "request":Lcom/quickjoy/lib/jkhttp/Request;
    :cond_0
    new-instance v2, Lcom/quickjoy/lib/jkhttp/Request$Builder;

    invoke-direct {v2}, Lcom/quickjoy/lib/jkhttp/Request$Builder;-><init>()V

    .line 220
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    const-string v5, "dataPut"

    invoke-virtual {v4, v5}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/api/getData"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p3}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v2

    .line 221
    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->get()Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->build()Lcom/quickjoy/lib/jkhttp/Request;

    move-result-object v1

    .line 223
    .restart local v1    # "request":Lcom/quickjoy/lib/jkhttp/Request;
    iget-object v2, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-virtual {v2, v1}, Lcom/quickjoy/lib/jkhttp/HttpClient;->newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v2

    invoke-virtual {v2}, Lcom/quickjoy/lib/jkhttp/HttpClient;->excute()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v2

    goto :goto_0
.end method

.method private a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;
    .locals 11
    .param p1, "apiUrl"    # Ljava/lang/String;
    .param p2, "params"    # [Lcom/bantuxiaomi/net/b;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 68
    const/4 v6, 0x0

    .line 70
    .local v6, "res":Lcom/quickjoy/lib/jkhttp/Response;
    const/4 v1, 0x0

    .line 73
    .local v1, "ex":Ljava/lang/Exception;
    const/4 v7, 0x0

    .line 75
    .local v7, "successRes":Z
    iget-object v8, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/bantuxiaomi/net/a;->a()V

    .line 81
    :cond_0
    iget v0, p0, Lcom/bantuxiaomi/net/a;->b:I

    .local v0, "currentServerIndex":I
    :goto_0
    iget v8, p0, Lcom/bantuxiaomi/net/a;->b:I

    if-eq v0, v8, :cond_1

    .line 82
    iget-object v8, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    rem-int v8, v0, v8

    iget v9, p0, Lcom/bantuxiaomi/net/a;->b:I

    if-ne v8, v9, :cond_1

    .line 118
    :goto_1
    if-eqz v7, :cond_5

    .line 119
    return-object v6

    .line 84
    :cond_1
    new-instance v9, Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    iget-object v10, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    rem-int v10, v0, v10

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 87
    .local v5, "requestUrl":Ljava/lang/String;
    :try_start_0
    new-instance v3, Lcom/quickjoy/lib/jkhttp/Parameter$Builder;

    invoke-direct {v3}, Lcom/quickjoy/lib/jkhttp/Parameter$Builder;-><init>()V

    .line 88
    .local v3, "paramBuild":Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    const/4 v8, 0x3

    if-lt v2, v8, :cond_3

    .line 92
    new-instance v8, Lcom/quickjoy/lib/jkhttp/Request$Builder;

    invoke-direct {v8}, Lcom/quickjoy/lib/jkhttp/Request$Builder;-><init>()V

    invoke-virtual {v8, v5}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v8

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Parameter$Builder;->build()Lcom/quickjoy/lib/jkhttp/Parameter;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->parameter(Lcom/quickjoy/lib/jkhttp/Parameter;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v8

    invoke-virtual {v8}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->post()Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v8

    invoke-virtual {v8}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->build()Lcom/quickjoy/lib/jkhttp/Request;

    move-result-object v4

    .line 94
    .local v4, "request":Lcom/quickjoy/lib/jkhttp/Request;
    iget-object v8, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-virtual {v8, v4}, Lcom/quickjoy/lib/jkhttp/HttpClient;->newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v8

    invoke-virtual {v8}, Lcom/quickjoy/lib/jkhttp/HttpClient;->excute()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v6

    .line 96
    invoke-virtual {v6}, Lcom/quickjoy/lib/jkhttp/Response;->isSuccessful()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v8

    if-eqz v8, :cond_2

    .line 100
    :try_start_1
    new-instance v8, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v8, v6}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 103
    const/4 v7, 0x1

    .line 112
    .end local v2    # "i":I
    .end local v3    # "paramBuild":Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
    .end local v4    # "request":Lcom/quickjoy/lib/jkhttp/Request;
    :cond_2
    :goto_3
    if-eqz v7, :cond_4

    .line 113
    iput v0, p0, Lcom/bantuxiaomi/net/a;->b:I

    goto :goto_1

    .line 89
    .restart local v2    # "i":I
    .restart local v3    # "paramBuild":Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
    :cond_3
    :try_start_2
    aget-object v8, p2, v2

    iget-object v8, v8, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    aget-object v9, p2, v2

    iget-object v9, v9, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    invoke-virtual {v3, v8, v9}, Lcom/quickjoy/lib/jkhttp/Parameter$Builder;->addParameter(Ljava/lang/String;Ljava/lang/Object;)Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 88
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 108
    .end local v2    # "i":I
    .end local v3    # "paramBuild":Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
    :catch_0
    move-exception v1

    goto :goto_3

    .line 82
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 122
    .end local v5    # "requestUrl":Ljava/lang/String;
    :cond_5
    new-instance v8, Ljava/lang/Exception;

    invoke-direct {v8, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v8

    .restart local v2    # "i":I
    .restart local v3    # "paramBuild":Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
    .restart local v4    # "request":Lcom/quickjoy/lib/jkhttp/Request;
    .restart local v5    # "requestUrl":Ljava/lang/String;
    :catch_1
    move-exception v8

    goto :goto_3
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "eventName"    # Ljava/lang/String;
    .param p2, "eventParams"    # Ljava/lang/String;
    .param p3, "deviceID"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    .line 147
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    const-string v1, "parent_channelcode"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "134"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 148
    if-nez p3, :cond_0

    .line 149
    const-string p3, ""

    .line 151
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object v0

    check-cast p0, Landroid/app/Activity;

    .end local p0    # "context":Landroid/content/Context;
    const/16 v1, 0xdb

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    aput-object p2, v2, v4

    const/4 v3, 0x2

    aput-object p3, v2, v3

    invoke-virtual {v0, p0, v1, v2}, Lcom/bantuxiaomi/Extend;->callFunctionWithParams(Landroid/app/Activity;I[Ljava/lang/Object;)V

    .line 190
    :goto_0
    return-void

    .line 155
    .restart local p0    # "context":Landroid/content/Context;
    :cond_1
    new-instance v0, Ljava/net/URL;

    const-string v1, "http://127.0.0.1"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v3

    const-string v2, ""

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_2
    const-string v1, "1"

    :goto_1
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v2

    :cond_3
    :try_start_0
    const-string v4, "POST"

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v4, "Content-Type"

    const-string v5, "application/json"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x3a98

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x3a98

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "platform"

    const-string v6, "qk_android"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "deviceId"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "channelCode"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sessionId"

    sget-object v5, Lcom/bantuxiaomi/net/a;->d:Ljava/lang/String;

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "productCode"

    invoke-virtual {v4, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "uid"

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "eventName"

    invoke-virtual {v4, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "eventParams"

    invoke-virtual {v4, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-result-object v1

    const/4 v2, 0x0

    :try_start_1
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_0

    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v2

    move-object v7, v2

    move-object v2, v1

    move-object v1, v7

    :goto_2
    if-nez v2, :cond_4

    :goto_3
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v1

    :cond_4
    if-eq v2, v1, :cond_5

    :try_start_7
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :cond_5
    move-object v1, v2

    goto :goto_3

    :catchall_3
    move-exception v1

    goto :goto_2

    :cond_6
    move-object v1, p3

    goto/16 :goto_1
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p0, "eventName"    # Ljava/lang/String;
    .param p1, "eventParams"    # Ljava/lang/String;
    .param p2, "deviceID"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/TargetApi;
        value = 0x13
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1215
    new-instance v6, Ljava/net/URL;

    const-string v7, "http://127.0.0.1"

    invoke-direct {v6, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1216
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1218
    .local v0, "connection":Ljava/net/HttpURLConnection;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    .line 1219
    .local v4, "productCode":Ljava/lang/String;
    const-string v5, ""

    .line 1220
    .local v5, "uid":Ljava/lang/String;
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1221
    :cond_0
    const-string p2, "1"

    .line 1223
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 1224
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v5

    .line 1228
    :cond_2
    :try_start_0
    const-string v6, "POST"

    invoke-virtual {v0, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1229
    const-string v6, "Content-Type"

    const-string v7, "application/json"

    invoke-virtual {v0, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1230
    const/16 v6, 0x3a98

    invoke-virtual {v0, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1231
    const/16 v6, 0x3a98

    invoke-virtual {v0, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1232
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 1233
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 1236
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1237
    .local v1, "jsonBody":Lorg/json/JSONObject;
    const-string v6, "platform"

    const-string v7, "qk_android"

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1238
    const-string v6, "deviceId"

    invoke-virtual {v1, v6, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1239
    const-string v6, "channelCode"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1241
    const-string v6, "sessionId"

    sget-object v7, Lcom/bantuxiaomi/net/a;->d:Ljava/lang/String;

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1242
    const-string v6, "productCode"

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1243
    const-string v6, "uid"

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1244
    const-string v6, "eventName"

    invoke-virtual {v1, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1245
    const-string v6, "eventParams"

    invoke-virtual {v1, v6, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1247
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-result-object v2

    .line 1248
    .local v2, "jsonInputString":Ljava/lang/String;
    const/4 v7, 0x0

    :try_start_1
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 1249
    .local v3, "os":Ljava/io/OutputStream;
    :try_start_2
    const-string v6, "UTF-8"

    invoke-virtual {v2, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/OutputStream;->write([B)V

    .line 1250
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1251
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1254
    :try_start_4
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1257
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1259
    return-void

    .line 1251
    :catchall_0
    move-exception v6

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v7

    move-object v9, v7

    move-object v7, v6

    move-object v6, v9

    .end local v3    # "os":Ljava/io/OutputStream;
    :goto_0
    if-nez v7, :cond_3

    :goto_1
    :try_start_6
    throw v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1256
    .end local v1    # "jsonBody":Lorg/json/JSONObject;
    .end local v2    # "jsonInputString":Ljava/lang/String;
    :catchall_2
    move-exception v6

    .line 1257
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1258
    throw v6

    .line 1251
    .restart local v1    # "jsonBody":Lorg/json/JSONObject;
    .restart local v2    # "jsonInputString":Ljava/lang/String;
    :cond_3
    if-eq v7, v6, :cond_4

    :try_start_7
    invoke-virtual {v7, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :cond_4
    move-object v6, v7

    goto :goto_1

    :catchall_3
    move-exception v6

    goto :goto_0
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uid"    # Ljava/lang/String;
    .param p2, "userName"    # Ljava/lang/String;
    .param p3, "roleId"    # Ljava/lang/String;
    .param p4, "roleName"    # Ljava/lang/String;
    .param p5, "eType"    # Ljava/lang/String;
    .param p6, "eTrace"    # Ljava/lang/String;
    .param p7, "crashNode"    # Ljava/lang/String;
    .param p8, "isCrash"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 981
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 983
    .local v0, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "uid"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 984
    const-string v1, "username"

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 985
    const-string v1, "gameRoleName"

    invoke-virtual {v0, v1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 986
    const-string v1, "gameRoleID"

    invoke-virtual {v0, v1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 988
    const-string v1, "cpuName"

    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/utility/f;->j()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 989
    const-string v1, "netType"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 991
    const-string v1, "deviceName"

    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/utility/f;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    const-string v1, "deviceOsVersion"

    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/utility/f;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 993
    const-string v1, "screenHeight"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/f;->o()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 996
    const-string v1, "screenWidth"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/f;->n()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 997
    const-string v1, "batteryLevel"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bantuxiaomi/utility/k;->c(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 998
    const-string v1, "sdMem"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 999
    const-string v1, "sdAvailableMem"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1002
    const-string v1, "totalMem"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/f;->k()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1003
    const-string v1, "crashMem"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/f;->l()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1006
    const-string v1, "crashNode"

    invoke-virtual {v0, v1, p7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    const-string v1, "eType"

    invoke-virtual {v0, v1, p5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    const-string v1, "eTrace"

    invoke-virtual {p6}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {v2}, Lcom/bantuxiaomi/utility/d;->a([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    const-string v1, "isCrash"

    invoke-virtual {v0, v1, p8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1011
    new-instance v1, Lcom/bantuxiaomi/net/ApiResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v1
.end method

.method private b(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Response;
    .locals 6
    .param p1, "eventCode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 131
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v1

    .line 134
    .local v1, "productCode":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    const-string v5, "dataPut"

    invoke-virtual {v4, v5}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/msg/p?product_code="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 135
    const-string v4, "&device_id=1&channel_code="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 136
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "&eventCode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 137
    const-string v4, "&eventParams="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 134
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 138
    .local v0, "postUrl":Ljava/lang/String;
    const-string v3, "BaseLib"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "httpPostForMsg: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    new-instance v3, Lcom/quickjoy/lib/jkhttp/Request$Builder;

    invoke-direct {v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;-><init>()V

    invoke-virtual {v3, v0}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->post()Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->build()Lcom/quickjoy/lib/jkhttp/Request;

    move-result-object v2

    .line 141
    .local v2, "request":Lcom/quickjoy/lib/jkhttp/Request;
    iget-object v3, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-virtual {v3, v2}, Lcom/quickjoy/lib/jkhttp/HttpClient;->newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v3

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/HttpClient;->excute()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v3

    return-object v3
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "action"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 254
    .local p2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    const-string v4, "dataPut"

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/api/gateway"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 263
    .local v0, "DataAPI":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v1

    .line 264
    .local v1, "productCode":Ljava/lang/String;
    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    .line 265
    const-string v2, "productCode"

    invoke-virtual {p2, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    const-string v2, "action"

    invoke-virtual {p2, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    const-string v2, "channelCode"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    const-string v2, "time"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    const-string v2, "sdkVersion"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getSdkVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    const-string v2, "channelVersion"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelSdkVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    const-string v2, "gameVersion"

    const-string v3, "1"

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    const-string v2, "deviceId"

    const-string v3, "1"

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    const-string v2, "sign"

    invoke-static {p2}, Lcom/bantuxiaomi/utility/k;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    invoke-static {v0, p2}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private c(Landroid/content/Context;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 11
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v10, 0x1

    .line 359
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 361
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v7, "os_language"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    const-string v7, "ismobiledevice"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    const-string v7, "imei"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    const-string v7, "imsi"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    const-string v7, "wifimac"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    const-string v7, "country_code"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    const-string v7, "bluetooth_mac"

    const-string v8, ""

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    const-string v7, "gameName"

    invoke-static {p1}, Lcom/bantuxiaomi/utility/k;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    const-string v7, "push_token"

    const-string v8, ""

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    const-string v7, "is_jailbroken"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    invoke-static {p1, v1}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 380
    .local v0, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    .line 382
    .local v4, "productCode":Ljava/lang/String;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 383
    .local v2, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v7, "product_code"

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    const-string v7, "json_data"

    invoke-virtual {v2, v7, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    invoke-static {v2}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v6

    .line 388
    .local v6, "sign":Ljava/lang/String;
    const/4 v7, 0x3

    new-array v3, v7, [Lcom/bantuxiaomi/net/b;

    const/4 v7, 0x0

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "sign"

    invoke-direct {v8, v9, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    .line 389
    new-instance v7, Lcom/bantuxiaomi/net/b;

    const-string v8, "product_code"

    invoke-direct {v7, v8, v4}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v7, v3, v10

    const/4 v7, 0x2

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "json_data"

    invoke-direct {v8, v9, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    .line 391
    .local v3, "params":[Lcom/bantuxiaomi/net/b;
    const-string v7, "/v1/api/init"

    invoke-direct {p0, v7, v3}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v5

    .line 392
    .local v5, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v7, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v7, v5}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v7
.end method

.method private static c()Lcom/quickjoy/lib/jkhttp/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/quickjoy/lib/jkhttp/Response;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 250
    const/4 v0, 0x0

    return-object v0
.end method

.method private static d()Lcom/bantuxiaomi/net/ApiResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1017
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v1

    .line 1018
    .local v1, "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1019
    .local v0, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v1, :cond_0

    .line 1020
    const-string v2, "uid"

    invoke-virtual {v1}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1021
    const-string v2, "username"

    invoke-virtual {v1}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1036
    :goto_0
    new-instance v2, Lcom/bantuxiaomi/net/ApiResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v2

    .line 1023
    :cond_0
    const-string v2, "uid"

    const-string v3, "default"

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1024
    const-string v2, "username"

    const-string v3, "default"

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private static d(Landroid/content/Context;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 397
    invoke-static {p0}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v0

    .line 399
    .local v0, "deviceInfo":Lcom/bantuxiaomi/utility/f;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 400
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v2, "os_language"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 401
    const-string v2, "country_code"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    const-string v2, "ismobiledevice"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->m()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    const-string v2, "dmiid"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-static {v4}, Lcom/bantuxiaomi/utility/d;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    const-string v2, "imiid"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->h()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-static {v4}, Lcom/bantuxiaomi/utility/d;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    const-string v2, "wmcid"

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3}, Lcom/bantuxiaomi/utility/d;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    const-string v2, "bt_mac"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    const-string v2, "push_token"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    const-string v2, "is_jailbroken"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->q()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    const-string v2, "channel_code"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    const-string v2, "platform"

    const-string v3, "1"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    const-string v2, "device_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    const-string v2, "device_os"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    const-string v2, "device_os_v"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    const-string v2, "device_name"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    const-string v2, "qkmid"

    const-string v3, "0"

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    const-string v2, "gameName"

    invoke-static {p0}, Lcom/bantuxiaomi/utility/k;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    const-string v2, "sdk_v"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getSdkVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    const-string v2, "sdk_sub_v"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getSdkSubVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    const-string v2, "channel_sdk_v"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelSdkVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 420
    const-string v2, "product_v"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getProductVersionCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    const-string v2, "session_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getSessionID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    const-string v3, "debug"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/utility/AppConfig;->getDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    :goto_0
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    const-string v2, "screen_height"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    const-string v2, "screen_width"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->n()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    const-string v2, "dpi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/f;->p()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    const-string v2, "net_type"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    const-string v2, "time"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    const-string v2, "package_name"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    const-string v2, "sign_md5"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bantuxiaomi/utility/k;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    const-string v2, "oaid"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getOaid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    new-instance v2, Lcom/bantuxiaomi/net/ApiResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v2

    .line 422
    :cond_0
    const/4 v2, 0x0

    goto/16 :goto_0
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 10
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1049
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    .line 1051
    .local v4, "productCode":Ljava/lang/String;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1052
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-static {p1, v1}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 1054
    .local v0, "json_data":Ljava/lang/String;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 1055
    .local v2, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v7, "product_code"

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1057
    invoke-static {v2}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v6

    .line 1059
    .local v6, "sign":Ljava/lang/String;
    const/4 v7, 0x3

    new-array v3, v7, [Lcom/bantuxiaomi/net/b;

    const/4 v7, 0x0

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "sign"

    invoke-direct {v8, v9, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x1

    .line 1060
    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "product_code"

    invoke-direct {v8, v9, v4}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x2

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "json_data"

    invoke-direct {v8, v9, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    .line 1062
    .local v3, "params":[Lcom/bantuxiaomi/net/b;
    const-string v7, "/v2/users/checkVersion"

    invoke-direct {p0, v7, v3}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v5

    .line 1064
    .local v5, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v7, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v7, v5}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v7
.end method

.method public final a(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 5
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "userInfo"    # Lcom/bantuxiaomi/entity/UserInfo;
    .param p3, "action"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/bantuxiaomi/entity/UserInfo;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 592
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 593
    .local v0, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v2, "uid"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 594
    const-string v2, "realStatus"

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/UserInfo;->getRealName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 595
    const-string v2, "age"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/UserInfo;->getAge()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    const-string v2, "checkRealnamePay"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 598
    const-string v2, "checkRealnamePay"

    const/4 v3, 0x0

    invoke-direct {p0, p1, v2, v0, v3}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;Z)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v1

    .line 599
    .local v1, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v2, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v2, v1}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    .line 602
    :goto_0
    return-object v2

    .line 601
    .end local v1    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    :cond_0
    const/4 v2, 0x1

    invoke-direct {p0, p1, p3, v0, v2}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;Z)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v1

    .line 602
    .restart local v1    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v2, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v2, v1}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    goto :goto_0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 10
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "userId"    # Ljava/lang/String;
    .param p3, "gameRoleId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1080
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    .line 1082
    .local v4, "productCode":Ljava/lang/String;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1083
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v7, "uid"

    invoke-virtual {v1, v7, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1084
    const-string v7, "game_role_id"

    invoke-virtual {v1, v7, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1085
    invoke-static {p1, v1}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 1087
    .local v0, "json_data":Ljava/lang/String;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 1088
    .local v2, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v7, "product_code"

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1090
    invoke-static {v2}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v6

    .line 1092
    .local v6, "sign":Ljava/lang/String;
    const/4 v7, 0x3

    new-array v3, v7, [Lcom/bantuxiaomi/net/b;

    const/4 v7, 0x0

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "sign"

    invoke-direct {v8, v9, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x1

    .line 1093
    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "product_code"

    invoke-direct {v8, v9, v4}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x2

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "json_data"

    invoke-direct {v8, v9, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    .line 1095
    .local v3, "params":[Lcom/bantuxiaomi/net/b;
    const-string v7, "/v2/users/getRoleData"

    invoke-direct {p0, v7, v3}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v5

    .line 1097
    .local v5, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v7, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v7, v5}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v7
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 12
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/bantuxiaomi/entity/GameRoleInfo;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 535
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 536
    .local v2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v9, "uid"

    invoke-virtual {v2, v9, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 537
    const-string v9, "username"

    invoke-virtual {v2, v9, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    const-string v9, "serverID"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    const-string v9, "serverName"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    const-string v9, "gameRoleName"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    const-string v9, "gameRoleID"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 542
    const-string v9, "gameRoleBalance"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    const-string v9, "vipLevel"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    const-string v9, "gameRoleLevel"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 545
    const-string v9, "partyName"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 546
    const-string v9, "partyId"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 547
    const-string v9, "roleCreateTime"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getRoleCreateTime()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 548
    const-string v9, "gameRoleGender"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleGender()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    const-string v9, "gameRolePower"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRolePower()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    const-string v9, "partyRoleId"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyRoleId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 551
    const-string v9, "partyRoleName"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyRoleName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    const-string v9, "professionId"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getProfessionId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    const-string v9, "profession"

    invoke-virtual/range {p4 .. p4}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getProfession()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v9

    const-string v10, "stopDataCount"

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "1"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 556
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 557
    .local v3, "mapR":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_0

    .line 560
    invoke-static {p1, v3}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 561
    .local v0, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v6

    .line 563
    .local v6, "productCode":Ljava/lang/String;
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 564
    .local v4, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v9, "product_code"

    invoke-virtual {v4, v9, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    const-string v9, "json_data"

    invoke-virtual {v4, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    invoke-static {v4}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v8

    .line 569
    .local v8, "sign":Ljava/lang/String;
    const/4 v9, 0x3

    new-array v5, v9, [Lcom/bantuxiaomi/net/b;

    const/4 v9, 0x0

    new-instance v10, Lcom/bantuxiaomi/net/b;

    const-string v11, "sign"

    invoke-direct {v10, v11, v8}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v10, v5, v9

    const/4 v9, 0x1

    new-instance v10, Lcom/bantuxiaomi/net/b;

    const-string v11, "product_code"

    invoke-direct {v10, v11, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v10, v5, v9

    const/4 v9, 0x2

    .line 570
    new-instance v10, Lcom/bantuxiaomi/net/b;

    const-string v11, "json_data"

    invoke-direct {v10, v11, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v10, v5, v9

    .line 572
    .local v5, "params":[Lcom/bantuxiaomi/net/b;
    const-string v9, "/v1/users/updateGameRoleInfo"

    invoke-direct {p0, v9, v5}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v7

    .line 574
    .local v7, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v9, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v9, v7}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    .line 578
    .end local v0    # "json_data":Ljava/lang/String;
    .end local v3    # "mapR":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v4    # "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v5    # "params":[Lcom/bantuxiaomi/net/b;
    .end local v6    # "productCode":Ljava/lang/String;
    .end local v8    # "sign":Ljava/lang/String;
    :goto_1
    return-object v9

    .line 557
    .end local v7    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    .restart local v3    # "mapR":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_0
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 558
    .local v1, "key":Ljava/lang/String;
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v3, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 576
    .end local v1    # "key":Ljava/lang/String;
    .end local v3    # "mapR":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_1
    const-string v9, "role"

    const/4 v10, 0x1

    invoke-direct {p0, p1, v9, v2, v10}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;Z)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v7

    .line 578
    .restart local v7    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v9, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v9, v7}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    goto :goto_1
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/GameRoleInfo;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 10
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "token"    # Ljava/lang/String;
    .param p5, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/bantuxiaomi/entity/GameRoleInfo;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 633
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 634
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v7, "uid"

    invoke-virtual {v1, v7, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 635
    const-string v7, "user_name"

    invoke-virtual {v1, v7, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    const-string v7, "token"

    invoke-virtual {v1, v7, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 637
    const-string v7, "server_id"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    const-string v7, "server_name"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 639
    const-string v7, "game_role_name"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    const-string v7, "game_role_id"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 641
    const-string v7, "game_role_balance"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 642
    const-string v7, "vip_level"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 643
    const-string v7, "game_role_level"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 644
    const-string v7, "party_name"

    invoke-virtual {p5}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    invoke-static {p1, v1}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 647
    .local v0, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    .line 649
    .local v4, "productCode":Ljava/lang/String;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 650
    .local v2, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v7, "product_code"

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    const-string v7, "json_data"

    invoke-virtual {v2, v7, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    invoke-static {v2}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v6

    .line 655
    .local v6, "sign":Ljava/lang/String;
    const/4 v7, 0x3

    new-array v3, v7, [Lcom/bantuxiaomi/net/b;

    const/4 v7, 0x0

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "sign"

    invoke-direct {v8, v9, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x1

    .line 656
    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "product_code"

    invoke-direct {v8, v9, v4}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x2

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "json_data"

    invoke-direct {v8, v9, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    .line 658
    .local v3, "params":[Lcom/bantuxiaomi/net/b;
    const-string v7, "/v1/users/updateGameRoleInfo"

    invoke-direct {p0, v7, v3}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v5

    .line 660
    .local v5, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v7, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v7, v5}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v7
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 14
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "token"    # Ljava/lang/String;
    .param p5, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p6, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p7, "payParams"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/bantuxiaomi/entity/OrderInfo;",
            "Lcom/bantuxiaomi/entity/GameRoleInfo;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 754
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 755
    .local v2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "uid"

    move-object/from16 v0, p2

    invoke-virtual {v2, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 756
    const-string v9, "user_name"

    move-object/from16 v0, p3

    invoke-virtual {v2, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 757
    const-string v9, "token"

    move-object/from16 v0, p4

    invoke-virtual {v2, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 758
    const-string v9, "goods_id"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 759
    const-string v9, "goods_name"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    const-string v9, "goods_desc"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsDesc()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 761
    const-string v9, "cp_order_id"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 762
    const-string v9, "price"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getPrice()D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 763
    const-string v9, "count"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 764
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v9

    const-string v10, "trade_percent"

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_0

    .line 765
    const-string v9, "amount"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v10

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v12

    const-string v13, "trade_percent"

    invoke-virtual {v12, v13}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    mul-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 769
    :goto_0
    const-string v9, "callback_url"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getCallbackUrl()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 770
    const-string v9, "extras_params"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getExtrasParams()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 771
    const-string v9, "external_params"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getExternalParams()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 774
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 775
    .local v4, "objRoleInfo":Lorg/json/JSONObject;
    const-string v9, "server_id"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 776
    const-string v9, "server_name"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 777
    const-string v9, "game_role_name"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 778
    const-string v9, "game_role_id"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 779
    const-string v9, "game_role_balance"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 780
    const-string v9, "vip_level"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 781
    const-string v9, "game_role_level"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 782
    const-string v9, "party_name"

    invoke-virtual/range {p6 .. p6}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getPartyName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 784
    const-string v9, "game_role_info"

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->getBytes()[B

    move-result-object v10

    invoke-static {v10}, Lcom/bantuxiaomi/utility/d;->a([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 785
    const-string v9, "pay_params"

    move-object/from16 v0, p7

    invoke-virtual {v2, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    invoke-static {p1, v2}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v1

    .line 788
    .local v1, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v6

    .line 790
    .local v6, "productCode":Ljava/lang/String;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 791
    .local v3, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v9, "product_code"

    invoke-virtual {v3, v9, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 792
    const-string v9, "json_data"

    invoke-virtual {v3, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 794
    invoke-static {v3}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v8

    .line 796
    .local v8, "sign":Ljava/lang/String;
    const/4 v9, 0x3

    new-array v5, v9, [Lcom/bantuxiaomi/net/b;

    const/4 v9, 0x0

    new-instance v10, Lcom/bantuxiaomi/net/b;

    const-string v11, "sign"

    invoke-direct {v10, v11, v8}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v10, v5, v9

    const/4 v9, 0x1

    .line 797
    new-instance v10, Lcom/bantuxiaomi/net/b;

    const-string v11, "product_code"

    invoke-direct {v10, v11, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v10, v5, v9

    const/4 v9, 0x2

    new-instance v10, Lcom/bantuxiaomi/net/b;

    const-string v11, "json_data"

    invoke-direct {v10, v11, v1}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v10, v5, v9

    .line 799
    .local v5, "params":[Lcom/bantuxiaomi/net/b;
    const-string v9, "/v1/order/orderpay"

    invoke-direct {p0, v9, v5}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v7

    .line 801
    .local v7, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v9, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v9, v7}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v9

    .line 767
    .end local v1    # "json_data":Ljava/lang/String;
    .end local v3    # "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "objRoleInfo":Lorg/json/JSONObject;
    .end local v5    # "params":[Lcom/bantuxiaomi/net/b;
    .end local v6    # "productCode":Ljava/lang/String;
    .end local v7    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    .end local v8    # "sign":Ljava/lang/String;
    :cond_0
    const-string v9, "amount"

    invoke-virtual/range {p5 .. p5}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 11
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "orderId"    # Ljava/lang/String;
    .param p3, "openId"    # Ljava/lang/String;
    .param p4, "openKey"    # Ljava/lang/String;
    .param p5, "pf"    # Ljava/lang/String;
    .param p6, "pfKey"    # Ljava/lang/String;
    .param p7, "zoneId"    # Ljava/lang/String;
    .param p8, "usertype"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 878
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 879
    .local v2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v8, "order_id"

    invoke-virtual {v2, v8, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 880
    const-string v8, "openid"

    invoke-virtual {v2, v8, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 881
    const-string v8, "openkey"

    invoke-virtual {v2, v8, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 882
    const-string v8, "pf"

    move-object/from16 v0, p5

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 883
    const-string v8, "pfkey"

    move-object/from16 v0, p6

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 884
    const-string v8, "zoneid"

    move-object/from16 v0, p7

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 885
    const-string v8, "usertype"

    move-object/from16 v0, p8

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 887
    invoke-static {p1, v2}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v1

    .line 889
    .local v1, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v5

    .line 891
    .local v5, "productCode":Ljava/lang/String;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 892
    .local v3, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v8, "product_code"

    invoke-virtual {v3, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 893
    const-string v8, "json_data"

    invoke-virtual {v3, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 895
    invoke-static {v3}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v7

    .line 897
    .local v7, "sign":Ljava/lang/String;
    const/4 v8, 0x3

    new-array v4, v8, [Lcom/bantuxiaomi/net/b;

    const/4 v8, 0x0

    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "sign"

    invoke-direct {v9, v10, v7}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    const/4 v8, 0x1

    .line 898
    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "product_code"

    invoke-direct {v9, v10, v5}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    const/4 v8, 0x2

    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "json_data"

    invoke-direct {v9, v10, v1}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    .line 900
    .local v4, "params":[Lcom/bantuxiaomi/net/b;
    const-string v8, "/v2/order/ysdkPays"

    invoke-direct {p0, v8, v4}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v6

    .line 902
    .local v6, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v8, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v8, v6}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v8
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 11
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "openId"    # Ljava/lang/String;
    .param p3, "openKey"    # Ljava/lang/String;
    .param p4, "payToken"    # Ljava/lang/String;
    .param p5, "appId"    # Ljava/lang/String;
    .param p6, "ts"    # Ljava/lang/String;
    .param p7, "pf"    # Ljava/lang/String;
    .param p8, "pfKey"    # Ljava/lang/String;
    .param p9, "zoneId"    # Ljava/lang/String;
    .param p10, "usertype"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 829
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 830
    .local v2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v8, "openid"

    invoke-virtual {v2, v8, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 831
    const-string v8, "openkey"

    invoke-virtual {v2, v8, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 832
    const-string v8, "pay_token"

    invoke-virtual {v2, v8, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 833
    const-string v8, "appid"

    move-object/from16 v0, p5

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 834
    const-string v8, "ts"

    move-object/from16 v0, p6

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 835
    const-string v8, "pf"

    move-object/from16 v0, p7

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 836
    const-string v8, "pfkey"

    move-object/from16 v0, p8

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 837
    const-string v8, "zoneid"

    move-object/from16 v0, p9

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 838
    const-string v8, "usertype"

    move-object/from16 v0, p10

    invoke-virtual {v2, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 840
    invoke-static {p1, v2}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v1

    .line 841
    .local v1, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v5

    .line 843
    .local v5, "productCode":Ljava/lang/String;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 844
    .local v3, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v8, "product_code"

    invoke-virtual {v3, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 845
    const-string v8, "json_data"

    invoke-virtual {v3, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 847
    invoke-static {v3}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v7

    .line 849
    .local v7, "sign":Ljava/lang/String;
    const/4 v8, 0x3

    new-array v4, v8, [Lcom/bantuxiaomi/net/b;

    const/4 v8, 0x0

    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "sign"

    invoke-direct {v9, v10, v7}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    const/4 v8, 0x1

    .line 850
    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "product_code"

    invoke-direct {v9, v10, v5}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    const/4 v8, 0x2

    new-instance v9, Lcom/bantuxiaomi/net/b;

    const-string v10, "json_data"

    invoke-direct {v9, v10, v1}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v9, v4, v8

    .line 852
    .local v4, "params":[Lcom/bantuxiaomi/net/b;
    const-string v8, "/v2/order/ysdkCoins"

    invoke-direct {p0, v8, v4}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v6

    .line 854
    .local v6, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v8, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v8, v6}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v8
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 9
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1174
    .local p3, "paramsMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-static {p1, p3}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 1175
    .local v0, "json_data":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v3

    .line 1177
    .local v3, "productCode":Ljava/lang/String;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1178
    .local v1, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v6, "product_code"

    invoke-virtual {v1, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1179
    const-string v6, "json_data"

    invoke-virtual {v1, v6, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1181
    invoke-static {v1}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v5

    .line 1183
    .local v5, "sign":Ljava/lang/String;
    const/4 v6, 0x3

    new-array v2, v6, [Lcom/bantuxiaomi/net/b;

    const/4 v6, 0x0

    new-instance v7, Lcom/bantuxiaomi/net/b;

    const-string v8, "sign"

    invoke-direct {v7, v8, v5}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v7, v2, v6

    const/4 v6, 0x1

    .line 1184
    new-instance v7, Lcom/bantuxiaomi/net/b;

    const-string v8, "product_code"

    invoke-direct {v7, v8, v3}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v7, v2, v6

    const/4 v6, 0x2

    new-instance v7, Lcom/bantuxiaomi/net/b;

    const-string v8, "json_data"

    invoke-direct {v7, v8, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v7, v2, v6

    .line 1186
    .local v2, "params":[Lcom/bantuxiaomi/net/b;
    invoke-direct {p0, p2, v2}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v4

    .line 1188
    .local v4, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v6, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v6, v4}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v6
.end method

.method public final a(Landroid/content/Context;Ljava/util/HashMap;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p3, "action"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 614
    .local p2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v1, 0x1

    invoke-direct {p0, p1, p3, p2, v1}, Lcom/bantuxiaomi/net/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;Z)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v0

    .line 615
    .local v0, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v1, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v1, v0}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v1
.end method

.method public final a(Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 5
    .param p1, "code"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1202
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    const-string v4, "dataPut"

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/msg/p?product_code="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&device_id=1&channel_code="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&eventCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&eventParams="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BaseLib"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "httpPostForMsg: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Lcom/quickjoy/lib/jkhttp/Request$Builder;

    invoke-direct {v2}, Lcom/quickjoy/lib/jkhttp/Request$Builder;-><init>()V

    invoke-virtual {v2, v1}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->post()Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->build()Lcom/quickjoy/lib/jkhttp/Request;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-virtual {v2, v1}, Lcom/quickjoy/lib/jkhttp/HttpClient;->newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v1

    invoke-virtual {v1}, Lcom/quickjoy/lib/jkhttp/HttpClient;->excute()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v0

    .line 1204
    .local v0, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v1, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v1, v0}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v1
.end method

.method public final a()V
    .locals 8

    .prologue
    .line 293
    iget-object v5, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 294
    iget-object v5, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/AppConfig;->getAPIServers()Ljava/util/List;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 296
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bantuxiaomi/utility/AppConfig;->getServerIPConfigURL()Ljava/lang/String;

    move-result-object v3

    .line 297
    .local v3, "serverApiConfig":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "http"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 320
    :cond_0
    :goto_0
    return-void

    .line 300
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 301
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".html"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 300
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 305
    .local v4, "serverIPConfigUrl":Ljava/lang/String;
    :try_start_0
    new-instance v5, Lcom/quickjoy/lib/jkhttp/Request$Builder;

    invoke-direct {v5}, Lcom/quickjoy/lib/jkhttp/Request$Builder;-><init>()V

    invoke-virtual {v5, v4}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v5

    invoke-virtual {v5}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->get()Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v5

    invoke-virtual {v5}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->build()Lcom/quickjoy/lib/jkhttp/Request;

    move-result-object v2

    .line 307
    .local v2, "request":Lcom/quickjoy/lib/jkhttp/Request;
    iget-object v5, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-virtual {v5, v2}, Lcom/quickjoy/lib/jkhttp/HttpClient;->newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v5

    invoke-virtual {v5}, Lcom/quickjoy/lib/jkhttp/HttpClient;->excute()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v5

    .line 309
    invoke-virtual {v5}, Lcom/quickjoy/lib/jkhttp/Response;->asJsonArray()Lorg/json/JSONArray;

    move-result-object v1

    .line 311
    .local v1, "jsArrServer":Lorg/json/JSONArray;
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    add-int/lit8 v0, v5, -0x1

    .local v0, "i":I
    :goto_1
    if-ltz v0, :cond_0

    .line 314
    iget-object v5, p0, Lcom/bantuxiaomi/net/a;->c:Ljava/util/List;

    const/4 v6, 0x0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 311
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 318
    .end local v0    # "i":I
    .end local v1    # "jsArrServer":Lorg/json/JSONArray;
    .end local v2    # "request":Lcom/quickjoy/lib/jkhttp/Request;
    :catch_0
    move-exception v5

    invoke-static {v5}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public final b(Landroid/content/Context;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 10
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1108
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    .line 1110
    .local v4, "productCode":Ljava/lang/String;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1111
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-static {p1, v1}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 1113
    .local v0, "json_data":Ljava/lang/String;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 1114
    .local v2, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v7, "product_code"

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1116
    invoke-static {v2}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v6

    .line 1118
    .local v6, "sign":Ljava/lang/String;
    const/4 v7, 0x3

    new-array v3, v7, [Lcom/bantuxiaomi/net/b;

    const/4 v7, 0x0

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "sign"

    invoke-direct {v8, v9, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x1

    .line 1119
    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "product_code"

    invoke-direct {v8, v9, v4}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x2

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "json_data"

    invoke-direct {v8, v9, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    .line 1121
    .local v3, "params":[Lcom/bantuxiaomi/net/b;
    const-string v7, "/v2/users/getdeviceuser"

    invoke-direct {p0, v7, v3}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v5

    .line 1123
    .local v5, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v7, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v7, v5}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v7
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 21
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "token"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 466
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 467
    .local v9, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v17, "uid"

    move-object/from16 v0, v17

    move-object/from16 v1, p2

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 468
    const-string v17, "user_name"

    move-object/from16 v0, v17

    move-object/from16 v1, p3

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    const-string v17, "token"

    move-object/from16 v0, v17

    move-object/from16 v1, p4

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    const-string v17, "oaid"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getOaidwithSDK(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    const-string v17, "androidid"

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getAndroidIDwithSDK(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    .line 474
    .local v4, "check_time":Ljava/lang/String;
    const-string v17, "check_time"

    move-object/from16 v0, v17

    invoke-virtual {v9, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    new-instance v17, Ljava/io/File;

    new-instance v18, Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v19

    move-object/from16 v0, v19

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v19, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, "libqkcheck.so"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v17

    if-eqz v17, :cond_2

    .line 478
    :try_start_0
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    invoke-static {v0, v1}, Lcom/game/apkverify/Check;->getAPKCharacteristic(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 480
    .local v3, "certificates":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    rsub-int/lit8 v8, v17, 0x20

    .line 481
    .local v8, "lenth":I
    const-string v11, ""

    .line 482
    .local v11, "myString":Ljava/lang/String;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-lt v6, v8, :cond_1

    .line 485
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 486
    const-string v17, "certificates"

    move-object/from16 v0, v17

    invoke-virtual {v9, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    invoke-static/range {p1 .. p1}, Lcom/game/apkverify/Check;->getSignInfo(Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v16

    .line 488
    .local v16, "signInfo":[Ljava/lang/String;
    const-string v17, "signSubject"

    const/16 v18, 0x0

    aget-object v18, v16, v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    const-string v17, "signIssuer"

    const/16 v18, 0x1

    aget-object v18, v16, v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 490
    const-string v17, "signMd5"

    const/16 v18, 0x2

    aget-object v18, v16, v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 491
    const-string v17, "sign_sha1"

    const/16 v18, 0x3

    aget-object v18, v16, v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 503
    .end local v3    # "certificates":Ljava/lang/String;
    .end local v6    # "i":I
    .end local v8    # "lenth":I
    .end local v11    # "myString":Ljava/lang/String;
    .end local v16    # "signInfo":[Ljava/lang/String;
    :goto_1
    move-object/from16 v0, p1

    invoke-static {v0, v9}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v7

    .line 504
    .local v7, "json_data":Ljava/lang/String;
    const-string v18, "BaseLib"

    new-instance v17, Ljava/lang/StringBuilder;

    const-string v19, "od :  "

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getOaidwithSDK(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    const-string v19, " id:"

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getAndroidIDwithSDK(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    const-string v19, "  ei:"

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v17, "im"

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/k;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v20

    if-eqz v20, :cond_0

    const-string v17, "android.permission.READ_PHONE_STATE"

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v17

    if-nez v17, :cond_3

    const/16 v17, 0x1

    :goto_2
    if-eqz v17, :cond_4

    sget v17, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v20, 0x1d

    move/from16 v0, v17

    move/from16 v1, v20

    if-ge v0, v1, :cond_4

    const-string v17, "phone"

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/telephony/TelephonyManager;

    invoke-virtual/range {v17 .. v17}, Landroid/telephony/TelephonyManager;->getImei()Ljava/lang/String;

    move-result-object v17

    const-string v20, "IM"

    move-object/from16 v0, p1

    move-object/from16 v1, v20

    move-object/from16 v2, v17

    invoke-static {v0, v1, v2}, Lcom/bantuxiaomi/utility/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_3
    move-object/from16 v0, v19

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v13

    .line 508
    .local v13, "productCode":Ljava/lang/String;
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 509
    .local v10, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v17, "product_code"

    move-object/from16 v0, v17

    invoke-virtual {v10, v0, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    const-string v17, "json_data"

    move-object/from16 v0, v17

    invoke-virtual {v10, v0, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    invoke-static {v10}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v15

    .line 514
    .local v15, "sign":Ljava/lang/String;
    const/16 v17, 0x3

    move/from16 v0, v17

    new-array v12, v0, [Lcom/bantuxiaomi/net/b;

    const/16 v17, 0x0

    new-instance v18, Lcom/bantuxiaomi/net/b;

    const-string v19, "sign"

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    invoke-direct {v0, v1, v15}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v18, v12, v17

    const/16 v17, 0x1

    .line 515
    new-instance v18, Lcom/bantuxiaomi/net/b;

    const-string v19, "product_code"

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    invoke-direct {v0, v1, v13}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v18, v12, v17

    const/16 v17, 0x2

    new-instance v18, Lcom/bantuxiaomi/net/b;

    const-string v19, "json_data"

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    invoke-direct {v0, v1, v7}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v18, v12, v17

    .line 517
    .local v12, "params":[Lcom/bantuxiaomi/net/b;
    const-string v17, "/v2/users/checkLogin"

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-direct {v0, v1, v12}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v14

    .line 519
    .local v14, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v17, Lcom/bantuxiaomi/net/ApiResult;

    move-object/from16 v0, v17

    invoke-direct {v0, v14}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v17

    .line 483
    .end local v7    # "json_data":Ljava/lang/String;
    .end local v10    # "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v12    # "params":[Lcom/bantuxiaomi/net/b;
    .end local v13    # "productCode":Ljava/lang/String;
    .end local v14    # "res":Lcom/quickjoy/lib/jkhttp/Response;
    .end local v15    # "sign":Ljava/lang/String;
    .restart local v3    # "certificates":Ljava/lang/String;
    .restart local v6    # "i":I
    .restart local v8    # "lenth":I
    .restart local v11    # "myString":Ljava/lang/String;
    :cond_1
    :try_start_1
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v18, "0"

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v11

    .line 482
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 492
    .end local v3    # "certificates":Ljava/lang/String;
    .end local v6    # "i":I
    .end local v8    # "lenth":I
    .end local v11    # "myString":Ljava/lang/String;
    :catch_0
    move-exception v5

    .line 493
    .local v5, "e":Ljava/lang/Exception;
    const-string v17, "BaseLib"

    invoke-virtual {v5}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 496
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_2
    const-string v17, "certificates"

    const-string v18, "null"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    const-string v17, "signSubject"

    const-string v18, ""

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    const-string v17, "signIssuer"

    const-string v18, ""

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    const-string v17, "signMd5"

    const-string v18, ""

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    const-string v17, "sign_sha1"

    const-string v18, ""

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 504
    .restart local v7    # "json_data":Ljava/lang/String;
    :cond_3
    const/16 v17, 0x0

    goto/16 :goto_2

    :cond_4
    const-string v17, "0"

    goto/16 :goto_3
.end method

.method public final b()Lcom/quickjoy/lib/jkhttp/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 441
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    const-string v4, "trueNameCheck"

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 442
    .local v0, "cdnString":Ljava/lang/String;
    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 443
    const-string v0, "http://127.0.0.1"

    .line 446
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 447
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".html"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 446
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 448
    .local v1, "realNameConfig":Ljava/lang/String;
    const-string v3, "BaseLib"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "realNameConfig: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    new-instance v3, Lcom/quickjoy/lib/jkhttp/Request$Builder;

    invoke-direct {v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;-><init>()V

    invoke-virtual {v3, v1}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->url(Ljava/lang/String;)Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->get()Lcom/quickjoy/lib/jkhttp/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/Request$Builder;->build()Lcom/quickjoy/lib/jkhttp/Request;

    move-result-object v2

    .line 450
    .local v2, "request":Lcom/quickjoy/lib/jkhttp/Request;
    iget-object v3, p0, Lcom/bantuxiaomi/net/a;->a:Lcom/quickjoy/lib/jkhttp/HttpClient;

    invoke-virtual {v3, v2}, Lcom/quickjoy/lib/jkhttp/HttpClient;->newCall(Lcom/quickjoy/lib/jkhttp/Request;)Lcom/quickjoy/lib/jkhttp/HttpClient;

    move-result-object v3

    invoke-virtual {v3}, Lcom/quickjoy/lib/jkhttp/HttpClient;->excute()Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v3

    .line 451
    return-object v3
.end method

.method public final c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bantuxiaomi/net/ApiResult;
    .locals 10
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uid"    # Ljava/lang/String;
    .param p3, "platformUid"    # Ljava/lang/String;
    .param p4, "platform"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/bantuxiaomi/net/ApiResult",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1139
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v4

    .line 1141
    .local v4, "productCode":Ljava/lang/String;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1142
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v7, "uid"

    invoke-virtual {v1, v7, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1143
    const-string v7, "platform_uid"

    invoke-virtual {v1, v7, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1144
    const-string v7, "platform_channel"

    invoke-virtual {v1, v7, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1145
    invoke-static {p1, v1}, Lcom/bantuxiaomi/utility/b;->a(Landroid/content/Context;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 1147
    .local v0, "json_data":Ljava/lang/String;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 1148
    .local v2, "mapSign":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v7, "product_code"

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1150
    invoke-static {v2}, Lcom/bantuxiaomi/utility/b;->a(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v6

    .line 1152
    .local v6, "sign":Ljava/lang/String;
    const/4 v7, 0x3

    new-array v3, v7, [Lcom/bantuxiaomi/net/b;

    const/4 v7, 0x0

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "sign"

    invoke-direct {v8, v9, v6}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x1

    .line 1153
    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "product_code"

    invoke-direct {v8, v9, v4}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    const/4 v7, 0x2

    new-instance v8, Lcom/bantuxiaomi/net/b;

    const-string v9, "json_data"

    invoke-direct {v8, v9, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v8, v3, v7

    .line 1155
    .local v3, "params":[Lcom/bantuxiaomi/net/b;
    const-string v7, "/v2/users/bindPlatformUser"

    invoke-direct {p0, v7, v3}, Lcom/bantuxiaomi/net/a;->a(Ljava/lang/String;[Lcom/bantuxiaomi/net/b;)Lcom/quickjoy/lib/jkhttp/Response;

    move-result-object v5

    .line 1157
    .local v5, "res":Lcom/quickjoy/lib/jkhttp/Response;
    new-instance v7, Lcom/bantuxiaomi/net/ApiResult;

    invoke-direct {v7, v5}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    return-object v7
.end method
