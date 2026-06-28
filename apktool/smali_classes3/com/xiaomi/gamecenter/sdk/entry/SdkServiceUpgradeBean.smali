.class public Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private final isForceUpdate:Z

.field private final isJarForceUpdate:Z

.field private final isSdkForceUpdate:Z

.field private final jarHintFrequency:I

.field private final minVersion:J

.field private final sdkHintFrequency:I


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "forceUpdate"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isForceUpdate:Z

    const-string v0, "sdkForceUpdate"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isSdkForceUpdate:Z

    const-string v0, "jarForceUpdate"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isJarForceUpdate:Z

    const-string v0, "sdkHintFrequency"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->sdkHintFrequency:I

    const-string v0, "jarHintFrequency"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->jarHintFrequency:I

    const-string v0, "minVersion"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->minVersion:J

    return-void
.end method


# virtual methods
.method public getJarHintFrequency()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->jarHintFrequency:I

    return v0
.end method

.method public getMinVersion()J
    .locals 2

    iget-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->minVersion:J

    return-wide v0
.end method

.method public getSdkHintFrequency()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->sdkHintFrequency:I

    return v0
.end method

.method public isForceUpdate()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isForceUpdate:Z

    return v0
.end method

.method public isJarForceUpdate()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isJarForceUpdate:Z

    return v0
.end method

.method public isSdkForceUpdate()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->isSdkForceUpdate:Z

    return v0
.end method
