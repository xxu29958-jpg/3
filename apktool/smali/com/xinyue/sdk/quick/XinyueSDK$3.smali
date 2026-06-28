.class Lcom/xinyue/sdk/quick/XinyueSDK$3;
.super Ljava/util/HashMap;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xinyue/sdk/quick/XinyueSDK;->getGeneralParam()Ljava/util/HashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic val$config:Lcom/xinyue/sdk/quick/XinyueUserConfig;


# direct methods
.method public constructor <init>(Lcom/xinyue/sdk/quick/XinyueUserConfig;)V
    .locals 2

    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyueSDK$3;->val$config:Lcom/xinyue/sdk/quick/XinyueUserConfig;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p1, Lcom/xinyue/sdk/quick/XinyueUserConfig;->XinyueAppId:Ljava/lang/String;

    const-string v1, "appId"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "platform"

    const-string v1, "Android"

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "deviceId"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getDeviceIdXinyue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "deviceIdXinyue"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getSystemName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "systemName"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getSystemVersion()Ljava/lang/String;

    move-result-object v0

    const-string v1, "systemVersion"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getManufacturer()Ljava/lang/String;

    move-result-object v0

    const-string v1, "manufacturer"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getModel()Ljava/lang/String;

    move-result-object v0

    const-string v1, "model"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getLocal()Ljava/lang/String;

    move-result-object v0

    const-string v1, "deviceLocal"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "packageName"

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->GetVersion()Ljava/lang/String;

    move-result-object p1

    const-string v0, "sdkVersion"

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
