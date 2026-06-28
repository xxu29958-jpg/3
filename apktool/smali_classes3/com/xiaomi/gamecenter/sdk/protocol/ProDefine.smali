.class public final Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;
.super Ljava/lang/Object;


# static fields
.field public static A:Ljava/lang/String; = null

.field public static B:Ljava/lang/String; = null

.field public static C:Ljava/lang/String; = null

.field public static final D:Ljava/lang/String; = "pref_key_vip_tips_show"

.field public static E:Ljava/lang/String; = "migamecenter://acc_exchange"

.field public static F:Ljava/lang/String;

.field public static G:Ljava/lang/String;

.field public static H:Ljava/lang/String;

.field public static I:Ljava/lang/String;

.field public static a:Ljava/lang/String;

.field public static b:Ljava/lang/String;

.field public static c:Ljava/lang/String;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field public static d:Ljava/lang/String;

.field public static e:Ljava/lang/String;

.field public static f:Ljava/lang/String;

.field public static g:Ljava/lang/String;

.field public static h:Ljava/lang/String;

.field public static i:Ljava/lang/String;

.field public static j:Ljava/lang/String;

.field public static k:Ljava/lang/String;

.field public static l:Ljava/lang/String;

.field public static m:Ljava/lang/String;

.field public static n:Ljava/lang/String;

.field public static o:Ljava/lang/String;

.field public static p:Ljava/lang/String;

.field public static q:Ljava/lang/String;

.field public static r:Ljava/lang/String;

.field public static s:Ljava/lang/String;

.field public static t:Ljava/lang/String;

.field public static u:Ljava/lang/String;

.field public static v:Ljava/lang/String;

.field public static w:Ljava/lang/String;

.field public static x:Ljava/lang/String;

.field public static y:Ljava/lang/String;

.field public static z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->E:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->F:Ljava/lang/String;

    const-string v0, "appId"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->a:Ljava/lang/String;

    const-string v0, "session"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->b:Ljava/lang/String;

    const-string v0, "key"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->c:Ljava/lang/String;

    const-string v0, "uid"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->d:Ljava/lang/String;

    const-string v0, "mid"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->e:Ljava/lang/String;

    const-string v0, "t"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->f:Ljava/lang/String;

    const-string v0, "msgId"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->g:Ljava/lang/String;

    const-string v0, "nonce"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->i:Ljava/lang/String;

    const-string v0, "nickName"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->j:Ljava/lang/String;

    const-string v0, "akey"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->k:Ljava/lang/String;

    const-string v0, "imei"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->l:Ljava/lang/String;

    const-string v0, "openid"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->h:Ljava/lang/String;

    const-string v0, "ua"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->m:Ljava/lang/String;

    const-string v0, ".migame"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->n:Ljava/lang/String;

    const-string v0, "_____"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->o:Ljava/lang/String;

    const-string v0, "waligamesdktoken"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->p:Ljava/lang/String;

    const-string v0, "errorWith40"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->q:Ljava/lang/String;

    const-string v0, "appAccountId"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->r:Ljava/lang/String;

    const-string v0, "sdkVersionCode"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->s:Ljava/lang/String;

    const-string v0, "platform"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->t:Ljava/lang/String;

    const-string v0, "channelId"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->u:Ljava/lang/String;

    const-string v0, "seimei"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->v:Ljava/lang/String;

    const-string v0, "MIICdgIBADANBgkqhkiG9w0BAQEFAASCAmAwggJcAgEAAoGBALwhAzG7H7jLSmN0zs+tt+bCFr6tEpHDn4Xx6AihxDa0xbX5A/3E1zbLnvZUYIsieaq7e1Sa3gdWrj6d0uuverGp2Ox6V4dOc2AWHkRKxDRXkDYnp4Ckf3P4dVuT+KWxcvruuOwtA2hNf5gRlArtvrwO5899MdOZ43YJCyZedGODAgMBAAECgYAfRx3Q1tufTa1Ae9smjCtXIk3FxeCge3W6P03koYCN1+BHMO+I8YEWiyQSsFSczU6NJD6NAnKHpdGyd2rp5HLxbccUyfb3m26rITNqGgvwWRcsVl7YXNKwL79yfYfXIX0PW751g8fiNJp1pTlPreMyrdccegnY+gThLr59t88BAQJBAOerxpuqEqFblrv602DQ11SPT2hbsJcTFcmMgZCS/g2b61CfhCzozgeTnlF8QySA1U3xrlNERY41T9tbs9c6UMsCQQDP4qfprct07wiCZVZIijzwyGLbmmjG3fcf4agWU4BTS5NbnPKpU/o29qLruU9SwpZIcA93+GK5Z5beX9X/mPkpAkEAnPdyFb5h6RoZQzxrQ8m8W/rNnrOhLnsr4+djUgWGRMpD4dhywcrq7Y9DUYqUI4N3AtyhdKFpTzUn6kRz0XwdiQJAWsSFOlPG/RSNa5nhlaS+PQfRmj8ONp6eE06M/MqSwkvCWILrtSFUpAEGW9Q6nVEXGyPKrUBHotpnFktT/dkGGQJAD7hHlMuBKkB6X5mKsNW4lNOxKDDPAryxKlYqD5U1PMVYBmpP8fEhpFsWSUPLiD1Xqj9bg6vgB0NreOCxtVK/ew=="

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->w:Ljava/lang/String;

    const-string v0, "timeStamp"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->x:Ljava/lang/String;

    const-string v0, "num"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->y:Ljava/lang/String;

    const-string v0, "/order-manager/order/v1/createNunifiedOrder"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->z:Ljava/lang/String;

    const-string v0, "/order-manager/order/v1/getNTransactionData"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->A:Ljava/lang/String;

    const-string v0, "/order-manager/order/v3/queryReceiptStatus"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->B:Ljava/lang/String;

    const-string v0, "http://127.0.0.1"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->C:Ljava/lang/String;

    const-string v0, "udid"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->G:Ljava/lang/String;

    const-string v0, "oaid"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->H:Ljava/lang/String;

    const-string v0, "migc_game_sdkkey"

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->I:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/protocol/ProDefine;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x413

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_1
    const-string v0, "http://127.0.0.1"

    return-object v0
.end method
