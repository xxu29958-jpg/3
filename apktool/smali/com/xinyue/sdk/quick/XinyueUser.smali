.class public Lcom/xinyue/sdk/quick/XinyueUser;
.super Ljava/lang/Object;


# static fields
.field public static final TAG:Ljava/lang/String; = "[Xinyue]"

.field public static mActivity:Landroid/app/Activity;

.field public static mConfig:Lcom/xinyue/sdk/quick/XinyueUserConfig;

.field public static mSharedPreferences:Landroid/content/SharedPreferences;

.field public static mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

.field private static uid:Ljava/lang/String;

.field private static uidToken:Ljava/lang/String;

.field private static uuid:J

.field private static uuidToken:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Exit()V
    .locals 2

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    const-string v0, "[Xinyue]"

    const-string v1, "Login: [\u5fc3\u60a6 Quick \u767b\u5f55\u6e20\u9053]\u8df3\u8f6c Activity \u4e3a\u7a7a"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v1, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static GetVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "2.11.9"

    return-object v0
.end method

.method public static Init(Landroid/app/Activity;Lcom/xinyue/sdk/quick/XinyueUserConfig;Lcom/xinyue/sdk/quick/XinyueUserCallback;)V
    .locals 3

    const-string v0, "[Xinyue]"

    const-string v1, "----------------------------------------------------------------------------------"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, ",--.   ,--. ,--.                                      ,---.   ,------.   ,--. ,--. "

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, " \\  `.\'  /  `--\' ,--,--,  ,--. ,--. ,--.,--.  ,---.  \'   .-\'  |  .-.  \\  |  .\'   / "

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "  .\'    \\   ,--. |      \\  \\  \'  /  |  ||  | | .-. : `.  `-.  |  |  \\  : |  .   \'  "

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, " /  .\'.  \\  |  | |  ||  |   \\   \'   \'  \'\'  \' \\   --. .-\'    | |  \'--\'  / |  |\\   \\ "

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "\'--\'   \'--\' `--\' `--\'\'--\' .-\'  /     `----\'   `----\' `-----\'  `-------\'  `--\' \'--\' "

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "                          `---\'                                                    "

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u7248\u672c : ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->GetVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :cond_0

    const-string p0, "\u521d\u59cb\u5316\u5931\u8d25! activity \u53c2\u6570\u4e3a\u7a7a"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sput-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    if-nez p1, :cond_1

    const-string p0, "\u521d\u59cb\u5316\u5931\u8d25! config \u53c2\u6570\u4e3a\u7a7a"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    sput-object p1, Lcom/xinyue/sdk/quick/XinyueUser;->mConfig:Lcom/xinyue/sdk/quick/XinyueUserConfig;

    if-nez p2, :cond_2

    const-string p0, "\u521d\u59cb\u5316\u5931\u8d25! callback \u53c2\u6570\u4e3a\u7a7a"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    sput-object p2, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    const-string v0, "XINYUE_PRIVATE_SP"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-eqz p1, :offline_init_callback

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getUUID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->setDeviceXinyue(Ljava/lang/String;)V

    :offline_init_callback
    const-string v0, "{\"code\":0,\"message\":\"offline init\",\"data\":{}}"

    invoke-interface {p2, v1, v0}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->InitCallback(ILjava/lang/String;)V

    return-void

    const-string p1, "XINYUE_PRIVATE_SP"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mSharedPreferences:Landroid/content/SharedPreferences;

    sget-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mConfig:Lcom/xinyue/sdk/quick/XinyueUserConfig;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getUUID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->setDeviceXinyue(Ljava/lang/String;)V

    sget-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mConfig:Lcom/xinyue/sdk/quick/XinyueUserConfig;

    new-instance p1, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda4;

    invoke-direct {p1}, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p0, p1}, Lcom/xinyue/sdk/quick/XinyueSDK;->sdkInit(Lcom/xinyue/sdk/quick/XinyueUserConfig;Lcom/xinyue/sdk/quick/XinyueHttpListener;)V

    sget-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    sget-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    move-result-object p0

    invoke-virtual {p0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getReadDBLink()Landroid/database/sqlite/SQLiteDatabase;

    sget-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    move-result-object p0

    invoke-virtual {p0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getWriteDBLink()Landroid/database/sqlite/SQLiteDatabase;

    const-string p0, "\u521d\u59cb\u5316\u65b9\u6cd5\u7ed3\u675f\u3002"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static Login()V
    .locals 3

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->offlineLoginSuccess()V

    return-void

    const-string v0, "\u5f00\u59cb\u767b\u5f55\uff01"

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    const-string v0, "Login: [\u5fc3\u60a6 Quick \u767b\u5f55\u6e20\u9053]\u8df3\u8f6c Activity \u4e3a\u7a7a"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    :try_start_0
    const-string v0, "Quick \u8c03\u7528\u767b\u5f55\u3002"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-string v0, "\u767b\u5f55\u65b9\u6cd5\u7ed3\u675f"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static Logout()V
    .locals 3

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/User;->setUserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    if-eqz v0, :offline_logout_done

    const/4 v1, 0x0

    const-string v2, "{}"

    invoke-interface {v0, v1, v2}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LogoutCallback(ILjava/lang/String;)V

    :offline_logout_done
    return-void

    const-string v0, "\u9000\u51fa\u767b\u5f55\uff01"

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    const-string v0, "Login: [\u5fc3\u60a6 Quick \u767b\u5f55\u6e20\u9053]\u8df3\u8f6c Activity \u4e3a\u7a7a"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v2, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-string v0, "\u9000\u51fa\u767b\u5f55\u65b9\u6cd5\u7ed3\u675f\u3002"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->uidToken:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic access$002(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->uidToken:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$100()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->uid:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->uid:Ljava/lang/String;

    return-object p0
.end method

.method public static getContext()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method private static getUUID()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mSharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "uuid"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyueUser;->saveUUID(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public static getUidToken()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->uidToken:Ljava/lang/String;

    return-object v0
.end method

.method public static getUuid()J
    .locals 2

    sget-wide v0, Lcom/xinyue/sdk/quick/XinyueUser;->uuid:J

    return-wide v0
.end method

.method public static getUuidToken()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->uuidToken:Ljava/lang/String;

    return-object v0
.end method

.method private static initQuick()V
    .locals 4

    const-string v0, "\u521d\u59cb\u5316 Quick SDK\u3002"

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "Quick \u8bbe\u7f6e\u521d\u59cb\u5316\u56de\u8c03"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    new-instance v2, Lcom/xinyue/sdk/quick/XinyueUser$1;

    invoke-direct {v2}, Lcom/xinyue/sdk/quick/XinyueUser$1;-><init>()V

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/Platform;->setInitNotifier(Lcom/bantuxiaomi/notifier/InitNotifier;)Lcom/bantuxiaomi/Platform;

    const-string v0, "Quick \u8bbe\u7f6e\u767b\u5f55\u56de\u8c03"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    new-instance v2, Lcom/xinyue/sdk/quick/XinyueUser$2;

    invoke-direct {v2}, Lcom/xinyue/sdk/quick/XinyueUser$2;-><init>()V

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/Platform;->setLoginNotifier(Lcom/bantuxiaomi/notifier/LoginNotifier;)Lcom/bantuxiaomi/Platform;

    const-string v0, "Quick \u8bbe\u7f6e\u9000\u51fa\u767b\u5f55\u56de\u8c03"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    new-instance v2, Lcom/xinyue/sdk/quick/XinyueUser$3;

    invoke-direct {v2}, Lcom/xinyue/sdk/quick/XinyueUser$3;-><init>()V

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/Platform;->setLogoutNotifier(Lcom/bantuxiaomi/notifier/LogoutNotifier;)Lcom/bantuxiaomi/Platform;

    const-string v0, "Quick \u8bbe\u7f6e\u5207\u6362\u8d26\u53f7\u56de\u8c03"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    new-instance v2, Lcom/xinyue/sdk/quick/XinyueUser$4;

    invoke-direct {v2}, Lcom/xinyue/sdk/quick/XinyueUser$4;-><init>()V

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/Platform;->setSwitchAccountNotifier(Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;)Lcom/bantuxiaomi/Platform;

    const-string v0, "Quick \u8bbe\u7f6e\u9000\u51fa\u56de\u8c03"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    new-instance v2, Lcom/xinyue/sdk/quick/XinyueUser$5;

    invoke-direct {v2}, Lcom/xinyue/sdk/quick/XinyueUser$5;-><init>()V

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/Platform;->setExitNotifier(Lcom/bantuxiaomi/notifier/ExitNotifier;)Lcom/bantuxiaomi/Platform;

    const-string v0, "Quick \u8c03\u7528\u521d\u59cb\u5316\u65b9\u6cd5\u3002"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    sget-object v2, Lcom/xinyue/sdk/quick/XinyueUser;->mConfig:Lcom/xinyue/sdk/quick/XinyueUserConfig;

    iget-object v3, v2, Lcom/xinyue/sdk/quick/XinyueUserConfig;->QuickCode:Ljava/lang/String;

    iget-object v2, v2, Lcom/xinyue/sdk/quick/XinyueUserConfig;->QuickKey:Ljava/lang/String;

    invoke-virtual {v0, v1, v3, v2}, Lcom/bantuxiaomi/Sdk;->init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static isShowExitDialog()Z
    .locals 1

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->isShowExitDialog()Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$Exit$4()V
    .locals 2

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/Sdk;->exit(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$Init$0()V
    .locals 0

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->initQuick()V

    return-void
.end method

.method static synthetic lambda$Init$1(Lcom/xinyue/sdk/quick/XinyueResponse;)V
    .locals 3

    const-string v0, "Init: "

    invoke-static {v0}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[Xinyue]"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->code:I

    if-nez v0, :cond_0

    sget-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    new-instance v0, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyueUser$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    iget-object p0, p0, Lcom/xinyue/sdk/quick/XinyueResponse;->message:Ljava/lang/String;

    invoke-interface {v1, v0, p0}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->InitCallback(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$Login$2()V
    .locals 2

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/User;->login(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$Logout$3()V
    .locals 2

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/User;->logout(Landroid/app/Activity;)V

    return-void
.end method

.method public static messageToJson(ILjava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "code"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "message"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "data"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "MessageToJson: "

    invoke-static {p1}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "[XinyueSDK]"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    .locals 2

    const-string v0, "[Xinyue]"

    const-string v1, "onActivityResult: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/bantuxiaomi/Sdk;->onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static onCreate(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "onCreate: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onCreate(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static onDestroy(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "onDestroy: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onDestroy(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static onNewIntent(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "onNewIntent: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onNewIntent(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static onPause(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "onPause: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onPause(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static onRestart(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "onRestart: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onRestart(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static onResume(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "onResume: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onResume(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static onStart(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "onStart: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onStart(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static onStop(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "onStop: "

    const-string v1, "[Xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Sdk;->onStop(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static saveUUID(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "uuid"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setGameRoleInfo(Ljava/lang/String;)V
    .locals 3

    new-instance v0, Lcom/bantuxiaomi/entity/GameRoleInfo;

    invoke-direct {v0}, Lcom/bantuxiaomi/entity/GameRoleInfo;-><init>()V

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerID(Ljava/lang/String;)V

    const-string v1, "Justice"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setServerName(Ljava/lang/String;)V

    const-string v1, "ksnServer"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleName(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleID(Ljava/lang/String;)V

    const-string p0, "12"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameUserLevel(Ljava/lang/String;)V

    const-string v1, "9"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setVipLevel(Ljava/lang/String;)V

    const-string v1, "1028473"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameBalance(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameUserLevel(Ljava/lang/String;)V

    const-string p0, "\u65e0\u654c\u8054\u76df"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyName(Ljava/lang/String;)V

    const-string p0, "1473141432"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setRoleCreateTime(Ljava/lang/String;)V

    const-string p0, "1100"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyId(Ljava/lang/String;)V

    const-string p0, "\u7537"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRoleGender(Ljava/lang/String;)V

    const-string p0, "38"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setGameRolePower(Ljava/lang/String;)V

    const-string v1, "11"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyRoleId(Ljava/lang/String;)V

    const-string v1, "\u5e2e\u4e3b"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setPartyRoleName(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setProfessionId(Ljava/lang/String;)V

    const-string p0, "\u6cd5\u5e08"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setProfession(Ljava/lang/String;)V

    const-string p0, "\u65e0"

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/entity/GameRoleInfo;->setFriendlist(Ljava/lang/String;)V

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object p0

    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mActivity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/bantuxiaomi/User;->setGameRoleInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V

    return-void
.end method

.method public static setIsLandScape(Z)V
    .locals 1

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bantuxiaomi/Platform;->setIsLandScape(Z)Lcom/bantuxiaomi/Platform;

    return-void
.end method

.method public static createOfflineUserInfo()Lcom/bantuxiaomi/entity/UserInfo;
    .locals 2

    new-instance v0, Lcom/bantuxiaomi/entity/UserInfo;

    invoke-direct {v0}, Lcom/bantuxiaomi/entity/UserInfo;-><init>()V

    const-string v1, "offline_uid"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setUID(Ljava/lang/String;)V

    const-string v1, "offline_user"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setUserName(Ljava/lang/String;)V

    const-string v1, "offline_token"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setToken(Ljava/lang/String;)V

    const-string v1, "offline_channel_token"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setChannelToken(Ljava/lang/String;)V

    const-string v1, "18"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setAge(Ljava/lang/String;)V

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setRealName(Ljava/lang/String;)V

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setIsAdult(Ljava/lang/String;)V

    return-object v0
.end method

.method private static offlineLoginSuccess()V
    .locals 4

    const-string v0, "offline_uid"

    sput-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->uid:Ljava/lang/String;

    const-string v0, "offline_token"

    sput-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->uidToken:Ljava/lang/String;

    const-string v0, "offline_uuid_token"

    sput-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->uuidToken:Ljava/lang/String;

    const-wide/16 v0, 0x1

    sput-wide v0, Lcom/xinyue/sdk/quick/XinyueUser;->uuid:J

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->createOfflineUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/User;->setUserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V

    sget-object v1, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    if-eqz v1, :offline_login_done

    const/4 v2, 0x0

    const-string v3, "{\"code\":0,\"message\":\"offline login\",\"data\":{\"uid\":\"offline_uid\",\"token\":\"offline_token\"}}"

    invoke-interface {v1, v2, v3}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LoginCallback(ILjava/lang/String;)V

    :offline_login_done
    return-void
.end method

.method public static setUidToken(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->uidToken:Ljava/lang/String;

    return-void
.end method

.method public static setUuid(J)V
    .locals 0

    sput-wide p0, Lcom/xinyue/sdk/quick/XinyueUser;->uuid:J

    return-void
.end method

.method public static setUuidToken(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/xinyue/sdk/quick/XinyueUser;->uuidToken:Ljava/lang/String;

    return-void
.end method
