.class public final Lcom/bantuxiaomi/utility/i;
.super Ljava/lang/Object;
.source "ParamUtils.java"


# static fields
.field private static final a:Ljava/lang/String; = "BaseLib.PUs"

.field private static final b:D = 1.0

.field private static final c:Ljava/lang/String; = "9999"

.field private static final d:Ljava/lang/String; = "undefine"

.field private static final e:Ljava/lang/String; = "undefine"

.field private static final f:Ljava/lang/String; = "1"

.field private static final g:Ljava/lang/String; = "0"

.field private static final h:Ljava/lang/String; = "0"

.field private static final i:Ljava/lang/String; = "0"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(DI)D
    .locals 7
    .param p0, "amount"    # D
    .param p2, "count"    # I

    .prologue
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 114
    const-wide/16 v4, 0x0

    cmpg-double v4, p0, v4

    if-lez v4, :cond_0

    if-gtz p2, :cond_2

    :cond_0
    move-wide v0, v2

    .line 127
    :cond_1
    :goto_0
    return-wide v0

    .line 118
    :cond_2
    new-instance v4, Ljava/math/BigDecimal;

    int-to-double v5, p2

    div-double v5, p0, v5

    invoke-direct {v4, v5, v6}, Ljava/math/BigDecimal;-><init>(D)V

    .line 121
    const/4 v5, 0x2

    const/4 v6, 0x4

    invoke-virtual {v4, v5, v6}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v4

    invoke-virtual {v4}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    .line 123
    .local v0, "price":D
    cmpg-double v4, v0, v2

    if-gez v4, :cond_1

    move-wide v0, v2

    .line 124
    goto :goto_0
.end method

.method public static a()Ljava/lang/String;
    .locals 8

    .prologue
    const/4 v7, 0x5

    const/4 v6, 0x4

    const/4 v5, 0x2

    const/16 v4, 0x8

    const/4 v3, 0x7

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "10"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "1"

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 256
    const-string v1, "undefine"

    const/4 v2, 0x3

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 257
    const-string v1, "1"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 258
    const-string v1, "undefine"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 259
    const-string v1, "1"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x12

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 260
    const-string v1, "undefine"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "BaseLib"

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 261
    const-string v1, "1"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x4e

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "device_id"

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 262
    const-string v1, "undefine"

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 263
    const-string v1, "1"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 264
    const-string v1, "undefine"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 265
    const-string v1, "1"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x5

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 255
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "cpGoodsId"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x2

    .line 69
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 71
    const-string v3, "0"

    .line 73
    .local v3, "invalidGoodsId":Ljava/lang/String;
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-static {v4, v5}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 75
    .local v2, "enCpGoodsId":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 77
    .local v1, "enChannelGoodsId":Ljava/lang/String;
    new-instance v0, Ljava/lang/String;

    invoke-static {v1, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/String;-><init>([B)V

    .line 79
    .local v0, "channelGoodsId":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 82
    .end local v0    # "channelGoodsId":Ljava/lang/String;
    :goto_0
    return-object v0

    .restart local v0    # "channelGoodsId":Ljava/lang/String;
    :cond_0
    move-object v0, p0

    goto :goto_0
.end method

.method public static a(Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 2
    .param p0, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;

    .prologue
    .line 48
    if-eqz p0, :cond_a

    .line 49
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/utility/i;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerID(Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const-string v0, "undefine"

    :cond_1
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerName(Ljava/lang/String;)V

    .line 51
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const-string v0, "undefine"

    :cond_3
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleName(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    const-string v0, "1"

    :cond_5
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleID(Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameBalance()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/utility/i;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameBalance(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getVipLevel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_6
    const-string v0, "0"

    :cond_7
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setVipLevel(Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    const-string v0, "0"

    :cond_9
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameUserLevel(Ljava/lang/String;)V

    .line 59
    :goto_0
    return-void

    .line 57
    :cond_a
    const-string v0, "BaseLib.PUs"

    const-string v1, "=>checkRoleInfo, roleInfo null error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private static a(Lcom/bantuxiaomi/entity/OrderInfo;)V
    .locals 9
    .param p0, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;

    .prologue
    const/4 v8, 0x2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 32
    if-eqz p0, :cond_7

    .line 33
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v4, "0"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0, v8}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/lang/String;

    invoke-static {v5, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/String;-><init>([B)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    :goto_0
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/OrderInfo;->setGoodsID(Ljava/lang/String;)V

    .line 34
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsDesc()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_4

    const-string v0, ""

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_0

    const-string v4, "null"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    :cond_0
    :goto_2
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/entity/OrderInfo;->setGoodsDesc(Ljava/lang/String;)V

    .line 35
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v0

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v4

    const-wide/16 v5, 0x0

    cmpg-double v5, v0, v5

    if-lez v5, :cond_1

    if-gtz v4, :cond_6

    :cond_1
    move-wide v0, v2

    :cond_2
    :goto_3
    invoke-virtual {p0, v0, v1}, Lcom/bantuxiaomi/entity/OrderInfo;->setPrice(D)V

    .line 39
    :goto_4
    return-void

    :cond_3
    move-object v0, v1

    .line 33
    goto :goto_0

    .line 34
    :cond_4
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_5
    move-object v0, v1

    goto :goto_2

    .line 35
    :cond_6
    new-instance v5, Ljava/math/BigDecimal;

    int-to-double v6, v4

    div-double/2addr v0, v6

    invoke-direct {v5, v0, v1}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v0, 0x4

    invoke-virtual {v5, v8, v0}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_2

    move-wide v0, v2

    goto :goto_3

    .line 37
    :cond_7
    const-string v0, "BaseLib.PUs"

    const-string v1, "=>checkOrderInfo, roleInfo null error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4
.end method

.method private static b(Lcom/bantuxiaomi/entity/OrderInfo;)Ljava/lang/String;
    .locals 5
    .param p0, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;

    .prologue
    .line 94
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsDesc()Ljava/lang/String;

    move-result-object v1

    .line 95
    .local v1, "goodsDesc":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_2

    const-string v2, ""

    :goto_0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 97
    .local v0, "defaultGoodsDesc":Ljava/lang/String;
    if-eqz v1, :cond_0

    const-string v2, "null"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    move-object v1, v0

    .line 101
    .end local v1    # "goodsDesc":Ljava/lang/String;
    :cond_1
    return-object v1

    .line 95
    .end local v0    # "defaultGoodsDesc":Ljava/lang/String;
    .restart local v1    # "goodsDesc":Ljava/lang/String;
    :cond_2
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "serverId"    # Ljava/lang/String;

    .prologue
    .line 138
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 146
    .local v0, "iServerId":I
    :goto_0
    if-eqz p0, :cond_0

    const-string v1, "null"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-gtz v0, :cond_1

    .line 147
    :cond_0
    const-string p0, "9999"

    .line 150
    .end local p0    # "serverId":Ljava/lang/String;
    :cond_1
    return-object p0

    .line 142
    .end local v0    # "iServerId":I
    .restart local p0    # "serverId":Ljava/lang/String;
    :catch_0
    move-exception v1

    const/4 v0, 0x0

    .restart local v0    # "iServerId":I
    goto :goto_0
.end method

.method private static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "serverName"    # Ljava/lang/String;

    .prologue
    .line 161
    if-eqz p0, :cond_0

    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 162
    :cond_0
    const-string p0, "undefine"

    .line 165
    .end local p0    # "serverName":Ljava/lang/String;
    :cond_1
    return-object p0
.end method

.method private static d(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "roleName"    # Ljava/lang/String;

    .prologue
    .line 176
    if-eqz p0, :cond_0

    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 177
    :cond_0
    const-string p0, "undefine"

    .line 180
    .end local p0    # "roleName":Ljava/lang/String;
    :cond_1
    return-object p0
.end method

.method private static e(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "roleId"    # Ljava/lang/String;

    .prologue
    .line 191
    if-eqz p0, :cond_0

    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 192
    :cond_0
    const-string p0, "1"

    .line 195
    .end local p0    # "roleId":Ljava/lang/String;
    :cond_1
    return-object p0
.end method

.method private static f(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "roleBalance"    # Ljava/lang/String;

    .prologue
    .line 206
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 214
    .local v0, "iRoleBalance":I
    :goto_0
    if-eqz p0, :cond_0

    const-string v1, "null"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-gtz v0, :cond_1

    .line 215
    :cond_0
    const-string p0, "0"

    .line 218
    .end local p0    # "roleBalance":Ljava/lang/String;
    :cond_1
    return-object p0

    .line 210
    .end local v0    # "iRoleBalance":I
    .restart local p0    # "roleBalance":Ljava/lang/String;
    :catch_0
    move-exception v1

    const/4 v0, 0x0

    .restart local v0    # "iRoleBalance":I
    goto :goto_0
.end method

.method private static g(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "vipLevel"    # Ljava/lang/String;

    .prologue
    .line 229
    if-eqz p0, :cond_0

    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 230
    :cond_0
    const-string p0, "0"

    .line 233
    .end local p0    # "vipLevel":Ljava/lang/String;
    :cond_1
    return-object p0
.end method

.method private static h(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "roleLevel"    # Ljava/lang/String;

    .prologue
    .line 244
    if-eqz p0, :cond_0

    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 245
    :cond_0
    const-string p0, "0"

    .line 248
    .end local p0    # "roleLevel":Ljava/lang/String;
    :cond_1
    return-object p0
.end method

.method private static i(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "productCode"    # Ljava/lang/String;

    .prologue
    .line 272
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 276
    .end local p0    # "productCode":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object p0

    .restart local p0    # "productCode":Ljava/lang/String;
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method

.method private static j(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "productKey"    # Ljava/lang/String;

    .prologue
    .line 283
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 287
    .end local p0    # "productKey":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object p0

    .restart local p0    # "productKey":Ljava/lang/String;
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getProductKey()Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method
