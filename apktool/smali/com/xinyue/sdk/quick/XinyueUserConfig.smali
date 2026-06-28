.class public Lcom/xinyue/sdk/quick/XinyueUserConfig;
.super Ljava/lang/Object;


# static fields
.field public static final beta:I = 0x1

.field public static final dev:I = 0x0

.field public static final gold:I = 0x2

.field public static final os:I = 0x4

.field public static final osBeta:I = 0x3


# instance fields
.field public PackageName:Ljava/lang/String;

.field public QuickCode:Ljava/lang/String;

.field public QuickKey:Ljava/lang/String;

.field public ShowLog:Z

.field public XinyueAppId:Ljava/lang/String;

.field private deviceId:Ljava/lang/String;

.field private deviceXinyue:Ljava/lang/String;

.field public env:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->deviceId:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->ShowLog:Z

    const/4 v0, 0x2

    iput v0, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->env:I

    return-void
.end method


# virtual methods
.method public getDeviceBrand()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceIdXinyue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->deviceXinyue:Ljava/lang/String;

    return-object v0
.end method

.method public getLocal()Ljava/lang/String;
    .locals 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getManufacturer()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    return-object v0
.end method

.method public getModel()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSystemName()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    return-object v0
.end method

.method public getSystemVersion()Ljava/lang/String;
    .locals 2

    const-string v0, ""

    invoke-static {v0}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->env:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_0
    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_1
    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_2
    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_3
    const-string v0, "http://127.0.0.1"

    return-object v0
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->deviceId:Ljava/lang/String;

    return-void
.end method

.method public setDeviceXinyue(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->deviceXinyue:Ljava/lang/String;

    return-void
.end method

.method public toJsonString()Ljava/lang/String;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "appId"

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->XinyueAppId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "showLog"

    iget-boolean v2, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->ShowLog:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "env"

    iget v2, p0, Lcom/xinyue/sdk/quick/XinyueUserConfig;->env:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method
