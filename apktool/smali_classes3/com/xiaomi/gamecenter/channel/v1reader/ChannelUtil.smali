.class public Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;
.super Ljava/lang/Object;


# static fields
.field private static mChannelCache:Ljava/lang/String;

.field private static mRawChannelCache:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deleteChannel(Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/io/File;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/st/b;->c(Ljava/io/File;)Z

    return v2

    :cond_0
    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    const v1, 0x4d494859    # 2.11060112E8f

    invoke-static {p0, p0, v1}, Lcom/xiaomi/gamecenter/channel/frs/c;->a(Ljava/io/File;Ljava/io/File;I)V

    return v2

    :cond_1
    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/channel/frs/b;->a(Ljava/io/File;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return v0
.end method

.method private static getAllInfo(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string v0, ""

    :cond_1
    :goto_1
    return-object v0
.end method

.method public static getHashWithoutChannel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/st/b;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/st/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/st/d;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMarketReferrer(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRawChannelInfo(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/channel/qw/a;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, 0x4d494859    # 2.11060112E8f

    invoke-static {p1, p0}, Lcom/xiaomi/gamecenter/channel/qw/b;->a(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    move-object v0, p0

    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->c(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string v0, "{\"cid\":\"meng_100_1_android\",\"version\":\"1.0\"}"

    :cond_3
    :goto_1
    return-object v0
.end method

.method public static getVirtualChannel(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getVirtualChannel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readAllInfo(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->getAllInfo(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static readChannelId(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, "context must not be empty!"

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->readChannelId(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readChannelId(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 2

    const-string v0, "cid"

    invoke-static {p0, p1, v0}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->readValue(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Got the channel from apk,channel:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "The apk\'s channel is null"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/lang/String;)V

    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->getVirtualChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1
.end method

.method public static readCurApkAllInfo(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->getAllInfo(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "context is null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static readCurApkValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    const-string p0, "key must not be empty!"

    :goto_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/lang/String;)V

    return-object v1

    :cond_0
    if-nez p0, :cond_1

    const-string p0, "context must not be empty!"

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->readValue(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readValue(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    if-nez p0, :cond_0

    const-string p0, "context must not be empty!"

    :goto_0
    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/lang/String;)V

    return-object v0

    :cond_0
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_3

    :cond_1
    :try_start_0
    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p0, 0x0

    :goto_1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move-object v0, p0

    :goto_2
    return-object v0

    :cond_3
    :goto_3
    const-string p0, "apk is not exist!"

    goto :goto_0
.end method

.method public static setDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/xiaomi/gamecenter/channel/v1reader/a;->a:Z

    return-void
.end method

.method public static writeChannel(Ljava/io/File;Ljava/lang/String;)Z
    .locals 2

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->b(Ljava/io/File;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->c(Ljava/io/File;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->d(Ljava/io/File;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static writeChannel2CurApk(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/xiaomi/gamecenter/channel/v1reader/b;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/channel/v1reader/ChannelUtil;->writeChannel(Ljava/io/File;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
