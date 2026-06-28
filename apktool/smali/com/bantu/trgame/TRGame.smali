.class public Lcom/bantu/trgame/TRGame;
.super Lorg/cocos2dx/lib/Cocos2dxActivity;
.source "TRGame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantu/trgame/TRGame$MyInfoReceiver;
    }
.end annotation


# static fields
.field public static DeviceId:Ljava/lang/String; = null

.field public static final QKPROCODE:Ljava/lang/String; = "05384874361484958026614966611442"

.field public static final QKPROKey:Ljava/lang/String; = "08146889"

.field public static final REQUEST_STATE:I = 0x1

.field public static SDKAppId:Ljava/lang/String;

.field public static SDKEnvType:I

.field public static SDKInitNum:I

.field private static ServerCertificate:Ljava/lang/String;

.field private static adNum:I

.field private static context:Landroid/content/Context;

.field public static extPayData:Ljava/lang/String;

.field public static instance:Lcom/bantu/trgame/TRGame;

.field public static isPaying:Z

.field private static isRequestPermission:Z

.field private static mActivity:Landroid/app/Activity;

.field private static mProductList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xinyue/sdk/quick/XinyuePayV2Product;",
            ">;"
        }
    .end annotation
.end field

.field public static mXinyuePayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

.field private static noPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static permissions:[Ljava/lang/String;

.field public static productPayId:Ljava/lang/String;

.field public static tryRepeatNum:I

.field private static yiDunInitSuccess:Z


# instance fields
.field private funConst:Lcom/bantu/trgame/FunctionConst;

.field private handler:Landroid/os/Handler;

.field public isQuickSDKInitResponse:Z

.field public isQuickSDKLoginNeetWait:Z

.field public mUserCenterCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

.field sb:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 176
    sput-object v1, Lcom/bantu/trgame/TRGame;->permissions:[Ljava/lang/String;

    .line 179
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    .line 182
    sput-boolean v0, Lcom/bantu/trgame/TRGame;->isRequestPermission:Z

    .line 188
    sput-boolean v0, Lcom/bantu/trgame/TRGame;->yiDunInitSuccess:Z

    const-string v1, ""

    .line 190
    sput-object v1, Lcom/bantu/trgame/TRGame;->SDKAppId:Ljava/lang/String;

    const/4 v2, 0x1

    .line 191
    sput v2, Lcom/bantu/trgame/TRGame;->SDKEnvType:I

    .line 192
    sput v0, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    const/4 v2, 0x3

    .line 193
    sput v2, Lcom/bantu/trgame/TRGame;->tryRepeatNum:I

    .line 195
    sput-object v1, Lcom/bantu/trgame/TRGame;->DeviceId:Ljava/lang/String;

    .line 197
    sput-object v1, Lcom/bantu/trgame/TRGame;->ServerCertificate:Ljava/lang/String;

    .line 1323
    new-instance v2, Lcom/bantu/trgame/TRGame$14;

    invoke-direct {v2}, Lcom/bantu/trgame/TRGame$14;-><init>()V

    sput-object v2, Lcom/bantu/trgame/TRGame;->mXinyuePayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    const/4 v2, 0x0

    .line 1480
    sput-object v2, Lcom/bantu/trgame/TRGame;->mProductList:Ljava/util/List;

    .line 1481
    sput-boolean v0, Lcom/bantu/trgame/TRGame;->isPaying:Z

    .line 1482
    sput-object v1, Lcom/bantu/trgame/TRGame;->productPayId:Ljava/lang/String;

    .line 1483
    sput-object v1, Lcom/bantu/trgame/TRGame;->extPayData:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 160
    invoke-direct {p0}, Lorg/cocos2dx/lib/Cocos2dxActivity;-><init>()V

    const/4 v0, 0x0

    .line 184
    iput-boolean v0, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    .line 185
    iput-boolean v0, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKLoginNeetWait:Z

    .line 1065
    new-instance v0, Lcom/bantu/trgame/TRGame$11;

    invoke-direct {v0, p0}, Lcom/bantu/trgame/TRGame$11;-><init>(Lcom/bantu/trgame/TRGame;)V

    iput-object v0, p0, Lcom/bantu/trgame/TRGame;->mUserCenterCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    return-void
.end method

.method public static BuglyPutUserData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1025
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-string v1, "PhoneNumOrChannelID"

    invoke-static {v0, v1, p0}, Lcom/tencent/bugly/crashreport/CrashReport;->putUserData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1026
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-string v0, "UTrid"

    invoke-static {p0, v0, p1}, Lcom/tencent/bugly/crashreport/CrashReport;->putUserData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1027
    invoke-static {p1}, Lcom/tencent/bugly/crashreport/CrashReport;->setUserId(Ljava/lang/String;)V

    return-void
.end method

.method public static GetHeaderImg()V
    .locals 3

    .line 919
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-class v2, Lcom/bantu/trgame/HeadImgPickerActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 920
    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const/16 v2, 0x2710

    invoke-virtual {v1, v0, v2}, Lcom/bantu/trgame/TRGame;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public static PayGetProductList()V
    .locals 0

    .line 1477
    invoke-static {}, Lcom/xinyue/sdk/quick/XinyuePayV2;->GetProductList()V

    return-void
.end method

.method public static YDInit(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bantu/trgame/TRGame;->yiDunInitSuccess:Z

    return-void
.end method

.method public static YDLogout()V
    .locals 0

    return-void
.end method

.method public static YDRegistHeartInfo()V
    .locals 0

    return-void
.end method

.method public static YDRequestInfo(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public static YDUpRoleInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method static synthetic access$002(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 160
    sput-object p0, Lcom/bantu/trgame/TRGame;->ServerCertificate:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    .locals 0

    .line 160
    invoke-static {p0}, Lcom/bantu/trgame/TRGame;->extractDomainFromCert(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 160
    sput-boolean p0, Lcom/bantu/trgame/TRGame;->yiDunInitSuccess:Z

    return p0
.end method

.method static synthetic access$400()Ljava/util/List;
    .locals 1

    .line 160
    sget-object v0, Lcom/bantu/trgame/TRGame;->mProductList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$402(Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 160
    sput-object p0, Lcom/bantu/trgame/TRGame;->mProductList:Ljava/util/List;

    return-object p0
.end method

.method public static checkServerCertificate(Ljava/lang/String;)Z
    .locals 4

    const/4 p0, 0x1

    new-array v0, p0, [Ljavax/net/ssl/TrustManager;

    .line 389
    new-instance v1, Lcom/bantu/trgame/TRGame$4;

    invoke-direct {v1}, Lcom/bantu/trgame/TRGame$4;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    :try_start_0
    const-string v1, "TLS"

    .line 469
    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 470
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 473
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-static {v0}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 476
    new-instance v0, Lcom/bantu/trgame/TRGame$5;

    invoke-direct {v0}, Lcom/bantu/trgame/TRGame$5;-><init>()V

    invoke-static {v0}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 482
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return p0
.end method

.method public static copyToClipboard(Ljava/lang/String;)I
    .locals 2

    .line 811
    :try_start_0
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    new-instance v1, Lcom/bantu/trgame/TRGame$10;

    invoke-direct {v1, p0}, Lcom/bantu/trgame/TRGame$10;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bantu/trgame/TRGame;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 824
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return p0
.end method

.method private static extractDomainFromCert(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    .locals 4

    .line 332
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object p0

    invoke-interface {p0}, Ljava/security/Principal;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    .line 333
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 334
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    const-string v3, "CN="

    .line 335
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x3

    .line 336
    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getAllPermissionsStatus()I
    .locals 5

    .line 674
    invoke-static {}, Lcom/bantu/trgame/TRGame;->isGameCouldRunByPackageName()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 683
    :cond_0
    sget-object v0, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    move v2, v0

    .line 684
    :goto_0
    sget-object v3, Lcom/bantu/trgame/TRGame;->permissions:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    .line 686
    sget-object v4, Lcom/bantu/trgame/TRGame;->context:Landroid/content/Context;

    aget-object v3, v3, v2

    invoke-static {v4, v3}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1

    .line 690
    sget-object v3, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    sget-object v4, Lcom/bantu/trgame/TRGame;->permissions:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 700
    :cond_2
    sget-object v2, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public static getDeviceParams(I)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_7

    const/4 v0, 0x1

    if-eq p0, v0, :cond_6

    const/4 v0, 0x2

    const-string v1, ""

    if-eq p0, v0, :cond_4

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    return-object v1

    .line 882
    :cond_0
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    if-eqz p0, :cond_1

    .line 883
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.telephony"

    .line 884
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "1"

    return-object p0

    :cond_1
    const-string p0, "000000"

    return-object p0

    .line 863
    :cond_2
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-string v0, "1.0"

    if-eqz p0, :cond_3

    .line 867
    :try_start_0
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    .line 868
    invoke-virtual {v1}, Lcom/bantu/trgame/TRGame;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 867
    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 869
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 871
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :cond_3
    :goto_0
    return-object v0

    .line 857
    :cond_4
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    if-eqz p0, :cond_5

    .line 859
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v1

    :cond_6
    const-string p0, "android"

    return-object p0

    .line 835
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 836
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    if-eqz v0, :cond_8

    const-string v0, "platform=android&package_name="

    .line 837
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    .line 838
    invoke-virtual {v1}, Lcom/bantu/trgame/TRGame;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&system_version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 839
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_1
    const-string v0, "&device_model="

    .line 841
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&manufacturer="

    .line 842
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&serial="

    .line 844
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 847
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 850
    :cond_8
    :goto_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getLBChannelID()Ljava/lang/String;
    .locals 2

    .line 935
    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object v0

    const-string v1, "LBChannelID"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/Extend;->getExtrasConfig(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 936
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 938
    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Extend;->getChannelType()I

    move-result v0

    const-string v1, "NetBaidu"

    sparse-switch v0, :sswitch_data_0

    const-string v0, ""

    goto :goto_0

    :sswitch_0
    const-string v0, "NetWdj"

    goto :goto_0

    :sswitch_1
    const-string v0, "NetUc"

    goto :goto_0

    :sswitch_2
    const-string v0, "NetHonor"

    goto :goto_0

    :sswitch_3
    const-string v0, "NetWufan"

    goto :goto_0

    :sswitch_4
    const-string v0, "NetSanxing"

    goto :goto_0

    :sswitch_5
    const-string v0, "NetPapa"

    goto :goto_0

    :sswitch_6
    const-string v0, "NetBilibili"

    goto :goto_0

    :sswitch_7
    const-string v0, "NetMeizu"

    goto :goto_0

    :sswitch_8
    const-string v0, "NetYyb"

    goto :goto_0

    :sswitch_9
    const-string v0, "NetOppo"

    goto :goto_0

    :sswitch_a
    const-string v0, "NetVivo"

    goto :goto_0

    :sswitch_b
    const-string v0, "NetXiaomi"

    goto :goto_0

    :sswitch_c
    move-object v0, v1

    goto :goto_0

    :sswitch_d
    const-string v0, "Net360"

    goto :goto_0

    :sswitch_e
    const-string v0, "NetDangle"

    :cond_0
    :goto_0
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_e
        0xc -> :sswitch_d
        0xe -> :sswitch_c
        0xf -> :sswitch_b
        0x11 -> :sswitch_a
        0x17 -> :sswitch_9
        0x20 -> :sswitch_8
        0x46 -> :sswitch_7
        0x72 -> :sswitch_6
        0x8c -> :sswitch_5
        0x1bd -> :sswitch_4
        0x566 -> :sswitch_3
        0x948 -> :sswitch_2
        0x1f46 -> :sswitch_1
        0x6cfc -> :sswitch_c
        0x6e21 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getPackageSign()Ljava/lang/String;
    .locals 1

    const-string v0, "4d4f8e03544d4fe0f93e2f1cc809e6d3"

    return-object v0
.end method

.method private static getProcessName(I)Ljava/lang/String;
    .locals 5

    const-string v0, "/proc/"

    const/4 v1, 0x0

    .line 1039
    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/cmdline"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1040
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 1041
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1042
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1050
    :cond_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1053
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v2, v1

    .line 1046
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_1

    .line 1050
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_2

    :catch_1
    move-exception p0

    .line 1053
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_2
    return-object v1

    :catchall_2
    move-exception p0

    if-eqz v2, :cond_2

    .line 1050
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 1053
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1055
    :cond_2
    :goto_3
    throw p0
.end method

.method public static getPublicKeyFromCertificateString()[Ljava/security/PublicKey;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "MIIEqjCCA5KgAwIBAgIQAnmsRYvBskWr+YBTzSybsTANBgkqhkiG9w0BAQsFADBhMQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGlnaUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGlnaWNlcnQuY29tMSAwHgYDVQQDExdEaWdpQ2VydCBHbG9iYWwgUm9vdCBDQTAeFw0xNzExMjcxMjQ2MTBaFw0yNzExMjcxMjQ2MTBaMG4xCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xLTArBgNVBAMTJEVuY3J5cHRpb24gRXZlcnl3aGVyZSBEViBUTFMgQ0EgLSBHMTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBALPeP6wkab41dyQh6mKcoHqt3jRIxW5MDvf9QyiOR7VfFwK656es0UFiIb74N9pRntzF1UgYzDGu3ppZVMdolbxhm6dWS9OK/lFehKNT0OYI9aqk6F+U7cA6jxSC+iDBPXwdF4rs3KRyp3aQn6pjpp1yr7IB6Y4zv72Ee/PlZ/6rK6InC6WpK0nPVOYR7n9iDuPe1E4IxUMBH/T33+3hyuH3dvfgiWUOUkjdpMbyxX+XNle5uEIiyBsi4IvbcTCh8ruifCIi5mDXkZrnMT8nwfYCV6v6kDdXkbgGRLKsR4pucbJtbKqIkUGxuZI2t7pfewKRc5nWecvDBZf3+p1MpA8CAwEAAaOCAU8wggFLMB0GA1UdDgQWBBRVdE+yck/1YLpQ0dfmUVyaAYca1zAfBgNVHSMEGDAWgBQD3lA1VtFMu2bwo+IbG8OXsj3RVTAOBgNVHQ8BAf8EBAMCAYYwHQYDVR0lBBYwFAYIKwYBBQUHAwEGCCsGAQUFBwMCMBIGA1UdEwEB/wQIMAYBAf8CAQAwNAYIKwYBBQUHAQEEKDAmMCQGCCsGAQUFBzABhhhodHRwOi8vb2NzcC5kaWdpY2VydC5jb20wQgYDVR0fBDswOTA3oDWgM4YxaHR0cDovL2NybDMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0R2xvYmFsUm9vdENBLmNybDBMBgNVHSAERTBDMDcGCWCGSAGG/WwBAjAqMCgGCCsGAQUFBwIBFhxodHRwczovL3d3dy5kaWdpY2VydC5jb20vQ1BTMAgGBmeBDAECATANBgkqhkiG9w0BAQsFAAOCAQEAK3Gp6/aGq7aBZsxf/oQ+TD/BSwW3AU4ETK+GQf2kFzYZkby5SFrHdPomunx2HBzViUchGoofGgg7gHW0W3MlQAXWM0r5LUvStcr82QDWYNPaUy4taCQmyaJ+VB+6wxHstSigOlSNF2a6vg4rgexixeiV4YSB03Yqp2t3TeZHM9ESfkus74nQyW7pRGezj+TC44xCagCQQOzzNmzEAP2SnCrJsNE2DpRVMnL8J6xBRdjmOsC3N6cQuKuRXbzByVBjCqAA8t1L0I+9wXJerLPyErjyrMKWaBFLmfK/AHNF4ZihwPGOc7w6UHczBZXH5RFzJNnww+WnKuTPI0HfnVH8lg=="

    const-string v1, "MIIGIjCCBQqgAwIBAgIQAZDzWrG01YER6R8Ihtv97zANBgkqhkiG9w0BAQsFADBgMQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGlnaUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGlnaWNlcnQuY29tMR8wHQYDVQQDExZSYXBpZFNTTCBUTFMgUlNBIENBIEcxMB4XDTI1MDYxODAwMDAwMFoXDTI2MDYxNzIzNTk1OVowFjEUMBIGA1UEAwwLKi54eXBsYXkuY24wggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC99ohjXjJhGLDSrryqbv+Pj93nQz+N+C0cyCC1jL4LrjvraqW+X1qkiRobddSRiSBxIfZn89bd+xnRUJm9hfKKWolK9Td3UkFc8cziKuv55HmmGmC/AjtIPop835l2NtBXWy5TrwVG0OtqjOqNVJsBiBnIJZPRVYflRYzraDYhqSSJONT62EnAQX+DbaHOHZ5H2UXzU1jEPMVY0l1RTnLNQ8b/P4s3mq7pquO6zBwZDpuThiJuL/DZQoODMyIuGovXG/8FIgXdjGc8puPvIdWJ/C0EfA8bMSrel8e16GSCt80iyxXNBiQsJyF/pTklU1cCllL6ifn5ARU1DL0gqIthAgMBAAGjggMgMIIDHDAfBgNVHSMEGDAWgBQM22yCSQ9KZwq4FO56xEhSiOtWODAdBgNVHQ4EFgQU779rjOjzqxbZvYi13Z3zPoA+DfYwIQYDVR0RBBowGIILKi54eXBsYXkuY26CCXh5cGxheS5jbjA+BgNVHSAENzA1MDMGBmeBDAECATApMCcGCCsGAQUFBwIBFhtodHRwOi8vd3d3LmRpZ2ljZXJ0LmNvbS9DUFMwDgYDVR0PAQH/BAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggrBgEFBQcDAjA/BgNVHR8EODA2MDSgMqAwhi5odHRwOi8vY2RwLnJhcGlkc3NsLmNvbS9SYXBpZFNTTFRMU1JTQUNBRzEuY3JsMHYGCCsGAQUFBwEBBGowaDAmBggrBgEFBQcwAYYaaHR0cDovL3N0YXR1cy5yYXBpZHNzbC5jb20wPgYIKwYBBQUHMAKGMmh0dHA6Ly9jYWNlcnRzLnJhcGlkc3NsLmNvbS9SYXBpZFNTTFRMU1JTQUNBRzEuY3J0MAwGA1UdEwEB/wQCMAAwggF/BgorBgEEAdZ5AgQCBIIBbwSCAWsBaQB2AA5XlLzzrqk+MxssmQez95Dfm8I9cTIl3SGpJaxhxU4hAAABl4IrqbAAAAQDAEcwRQIhAMR4dClEmJKLvM786vftdAN1VTPM8NR9Zv6fEcwSJfnrAiBl2b6oEpA3FwqfxTewKmmx2hcSGWEtmsQ13avWlcPZrgB3AGQRxGykEuyniRyiAi4AvKtPKAfUHjUnq+r+1QPJfc3wAAABl4Irqe0AAAQDAEgwRgIhAKnQIFKRVaKbhMdBwkww25ZC5Rjn4GQwCWbwy6fedmOCAiEAzBPwgIc8+vWP3YbXqj9TK0urzl37R0026wFkMKlbQUYAdgBJnJtp3h187Pw23s2HZKa4W68Kh4AZ0VVS++nrKd34wwAAAZeCK6oIAAAEAwBHMEUCIQCMLXExp4HGN5tKQFzCZynURwuv8nx9TKSjyDb+eyM5fAIgNOse/j6AlAalGcdS5LPGBb2dkSO8/hQ3LqRGMqGYowcwDQYJKoZIhvcNAQELBQADggEBALlhuk94dIYRsHI3vcFeYe3/4jRlj5g8sPiurUn02IaRxsOCEjoIzdHH/7NtIegFlifqM9ncWDpIwb3b8o726y2/ERlQCFEaCu7oifWjU+X0PWRe08trEPxUjXleJmXsUaTTOgdOfA4VePRVFdTpPrKJeuHZVb3c+gg81/0O/YoLQaI5YvibJRH54wBKygtGNCnl3RUk1zncM0YO+LzuuxloBo96DGgDwv/ya1WDBZP8NrcP/0ldwk745s/7zrC6NP1jywT9Za+Kg3qQi8HXhvErE7L1/969mTqoCuUfQgjq/8Mctv8FknBBBPsB2PYjjVGKHdzuUF6dgepqX1808yo="

    .line 343
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/security/PublicKey;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    .line 356
    :try_start_0
    aget-object v5, v0, v4

    invoke-static {v5, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    const-string v6, "X.509"

    .line 359
    invoke-static {v6}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v6

    .line 362
    new-instance v7, Ljava/io/ByteArrayInputStream;

    invoke-direct {v7, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v6, v7}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v5

    check-cast v5, Ljava/security/cert/X509Certificate;

    .line 366
    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v5

    aput-object v5, v2, v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 372
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u8bc1\u4e66\u89e3\u6790\u5931\u8d25\uff0c\u8bc1\u4e66\u7d22\u5f15: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 370
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Base64\u89e3\u7801\u5931\u8d25\uff0c\u8bc1\u4e66\u7d22\u5f15: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 377
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_2

    .line 378
    aget-object v5, v2, v4

    if-eqz v5, :cond_1

    .line 380
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    new-array v1, v3, [Ljava/security/PublicKey;

    .line 384
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/security/PublicKey;

    return-object v0
.end method

.method public static getQuickChanelTypes()I
    .locals 1

    .line 896
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    if-eqz v0, :cond_0

    .line 897
    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Extend;->getChannelType()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static getServerCertificate()Ljava/lang/String;
    .locals 1

    .line 292
    sget-object v0, Lcom/bantu/trgame/TRGame;->ServerCertificate:Ljava/lang/String;

    return-object v0
.end method

.method public static initBuglySDK(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 984
    new-instance v0, Lcom/tencent/bugly/crashreport/CrashReport$UserStrategy;

    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-direct {v0, v1}, Lcom/tencent/bugly/crashreport/CrashReport$UserStrategy;-><init>(Landroid/content/Context;)V

    .line 985
    invoke-virtual {v0, p1}, Lcom/tencent/bugly/crashreport/CrashReport$UserStrategy;->setAppVersion(Ljava/lang/String;)Lcom/tencent/bugly/BuglyStrategy;

    .line 986
    invoke-static {}, Lcom/bantu/trgame/TRGame;->getLBChannelID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tencent/bugly/crashreport/CrashReport$UserStrategy;->setAppChannel(Ljava/lang/String;)Lcom/tencent/bugly/BuglyStrategy;

    .line 987
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-virtual {p1}, Lcom/bantu/trgame/TRGame;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 988
    invoke-virtual {v0, p1}, Lcom/tencent/bugly/crashreport/CrashReport$UserStrategy;->setAppPackageName(Ljava/lang/String;)Lcom/tencent/bugly/BuglyStrategy;

    .line 990
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Lcom/bantu/trgame/TRGame;->getProcessName(I)Ljava/lang/String;

    move-result-object v1

    .line 993
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/tencent/bugly/crashreport/CrashReport$UserStrategy;->setUploadProcess(Z)Lcom/tencent/bugly/BuglyStrategy;

    const/4 p1, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, p3, :cond_0

    .line 997
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {p1, p0, v2, v0}, Lcom/tencent/bugly/crashreport/CrashReport;->initCrashReport(Landroid/content/Context;Ljava/lang/String;ZLcom/tencent/bugly/crashreport/CrashReport$UserStrategy;)V

    .line 998
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {p0, v2}, Lcom/tencent/bugly/crashreport/CrashReport;->setIsDevelopmentDevice(Landroid/content/Context;Z)V

    goto :goto_0

    .line 1002
    :cond_0
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {p1, p0, v1, v0}, Lcom/tencent/bugly/crashreport/CrashReport;->initCrashReport(Landroid/content/Context;Ljava/lang/String;ZLcom/tencent/bugly/crashreport/CrashReport$UserStrategy;)V

    .line 1003
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {p0, v1}, Lcom/tencent/bugly/crashreport/CrashReport;->setIsDevelopmentDevice(Landroid/content/Context;Z)V

    .line 1008
    :goto_0
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {p0, v1, v2}, Lcom/tencent/bugly/crashreport/CrashReport;->setAllThreadStackEnable(Landroid/content/Context;ZZ)V

    .line 1011
    :try_start_0
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    .line 1012
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    .line 1013
    invoke-virtual {p1}, Lcom/bantu/trgame/TRGame;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 1012
    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 1014
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-string p3, "AppVersion"

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {p1, p3, p0}, Lcom/tencent/bugly/crashreport/CrashReport;->putUserData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 1016
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 1018
    :goto_1
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-string p1, "ChannelCode"

    invoke-static {p0, p1, p2}, Lcom/tencent/bugly/crashreport/CrashReport;->putUserData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1019
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-string p1, "PhoneNumOrChannelID"

    const-string p2, "BeforeLoginNotHaveData"

    invoke-static {p0, p1, p2}, Lcom/tencent/bugly/crashreport/CrashReport;->putUserData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1020
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const-string p1, "UTrid"

    const-string p2, "BeforeLoginNotHaveUTrid"

    invoke-static {p0, p1, p2}, Lcom/tencent/bugly/crashreport/CrashReport;->putUserData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static initGameCenter(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1249
    new-instance v0, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;

    invoke-direct {v0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;-><init>()V

    .line 1250
    invoke-virtual {v0, p0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->setAppId(Ljava/lang/String;)Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;

    move-result-object p0

    .line 1251
    invoke-virtual {p0, p1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->setChannel(Ljava/lang/String;)Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;

    move-result-object p0

    const/4 p1, 0x0

    .line 1252
    invoke-virtual {p0, p1}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->setLoadLocalWeb(Z)Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;

    .line 1253
    invoke-static {}, Lcom/xinyue/sdk/gamecenter/GameCenter;->getInstance()Lcom/xinyue/sdk/gamecenter/GameCenter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/xinyue/sdk/gamecenter/GameCenterConfig$Builder;->build()Lcom/xinyue/sdk/gamecenter/GameCenterConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xinyue/sdk/gamecenter/GameCenter;->init(Lcom/xinyue/sdk/gamecenter/GameCenterConfig;)V

    return-void
.end method

.method public static initLebianSDK()V
    .locals 2

    .line 928
    sget-object v0, Lcom/bantu/trgame/TRApplication;->TRInstance:Lcom/bantu/trgame/TRApplication;

    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {v0, v1}, Lcom/bantu/trgame/TRGame;->setPrivacyChecked(Landroid/app/Application;Landroid/content/Context;)V

    return-void
.end method

.method public static initPayCenter()V
    .locals 1

    .line 1469
    sget-object v0, Lcom/bantu/trgame/TRGame;->mXinyuePayCallback:Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2;->Init(Lcom/xinyue/sdk/quick/XinyuePayV2Listener;)V

    return-void
.end method

.method public static initUserCenter(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1204
    sput-object p0, Lcom/bantu/trgame/TRGame;->SDKAppId:Ljava/lang/String;

    .line 1205
    sput p2, Lcom/bantu/trgame/TRGame;->SDKEnvType:I

    .line 1206
    sput-object p1, Lcom/bantu/trgame/TRGame;->DeviceId:Ljava/lang/String;

    .line 1208
    new-instance p3, Lcom/xinyue/sdk/quick/XinyueUserConfig;

    invoke-direct {p3}, Lcom/xinyue/sdk/quick/XinyueUserConfig;-><init>()V

    .line 1210
    iput p2, p3, Lcom/xinyue/sdk/quick/XinyueUserConfig;->env:I

    .line 1212
    iput-object p0, p3, Lcom/xinyue/sdk/quick/XinyueUserConfig;->XinyueAppId:Ljava/lang/String;

    const/4 p0, 0x1

    .line 1213
    iput-boolean p0, p3, Lcom/xinyue/sdk/quick/XinyueUserConfig;->ShowLog:Z

    const/4 p0, 0x2

    if-eq p2, p0, :cond_0

    const/4 p0, 0x4

    if-ne p2, p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    .line 1215
    iput-boolean p0, p3, Lcom/xinyue/sdk/quick/XinyueUserConfig;->ShowLog:Z

    .line 1220
    :cond_1
    invoke-virtual {p3, p1}, Lcom/xinyue/sdk/quick/XinyueUserConfig;->setDeviceId(Ljava/lang/String;)V

    .line 1222
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    iget-object p1, p0, Lcom/bantu/trgame/TRGame;->mUserCenterCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    invoke-static {p0, p3, p1}, Lcom/xinyue/sdk/quick/XinyueUser;->Init(Landroid/app/Activity;Lcom/xinyue/sdk/quick/XinyueUserConfig;Lcom/xinyue/sdk/quick/XinyueUserCallback;)V

    .line 1223
    nop

    return-void
.end method

.method private static isGameCouldRunByPackageName()Z
    .locals 4

    .line 618
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-virtual {v0}, Lcom/bantu/trgame/TRGame;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".mi"

    .line 619
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v3, v1, :cond_0

    .line 620
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "isGameCouldRunByPackageName find special packageName "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cocos2dx"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v2
.end method

.method public static isShowBantuPrivacy()I
    .locals 3

    .line 715
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-virtual {v0}, Lcom/bantu/trgame/TRGame;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".baidu"

    .line 716
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v2, v1, :cond_0

    .line 717
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isShowBantuPrivacy find special packageName "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cocos2dx"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isUserCenterShowExitDialog()Z
    .locals 2

    .line 1286
    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->isShowExitDialog()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1289
    invoke-static {}, Lcom/bantu/trgame/TRGame;->userCenterExit()V

    goto :goto_0

    .line 1292
    :cond_0
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    new-instance v1, Lcom/bantu/trgame/TRGame$13;

    invoke-direct {v1}, Lcom/bantu/trgame/TRGame$13;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bantu/trgame/TRGame;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public static native nativeGameDestory()V
.end method

.method public static native nativeGetClientToken()Ljava/lang/String;
.end method

.method public static native nativeGetHeaderImgCB([B)V
.end method

.method private static native nativeInit(Ljava/lang/Object;)V
.end method

.method public static native nativeJavaCallCppBridge(Ljava/lang/String;)V
.end method

.method private static native nativeSDKSureGameExit()V
.end method

.method public static native nativeUpdateClientLogin(ILjava/lang/String;)V
.end method

.method public static native nativeYDHeartInfoCallback(ILjava/lang/String;)V
.end method

.method public static openBrowserURL(Ljava/lang/String;)V
    .locals 2

    .line 803
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 804
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 805
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-virtual {p0, v0}, Lcom/bantu/trgame/TRGame;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static payCenterBuy(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x1

    .line 1489
    sput-boolean v0, Lcom/bantu/trgame/TRGame;->isPaying:Z

    .line 1490
    sput-object p0, Lcom/bantu/trgame/TRGame;->productPayId:Ljava/lang/String;

    .line 1491
    sput-object p1, Lcom/bantu/trgame/TRGame;->extPayData:Ljava/lang/String;

    .line 1492
    sget-object v1, Lcom/bantu/trgame/TRGame;->mProductList:Ljava/util/List;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 1506
    :goto_0
    sget-object v3, Lcom/bantu/trgame/TRGame;->mProductList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 1508
    sget-object v3, Lcom/bantu/trgame/TRGame;->mProductList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iget-object v3, v3, Lcom/xinyue/sdk/quick/XinyuePayV2Product;->xinyueProductId:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1513
    new-instance p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;

    invoke-direct {p0}, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;-><init>()V

    .line 1515
    sget-object v1, Lcom/bantu/trgame/TRGame;->mProductList:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    iput-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->xinyueProduct:Lcom/xinyue/sdk/quick/XinyuePayV2Product;

    .line 1516
    iput-object p1, p0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;->ext:Ljava/lang/String;

    .line 1517
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyuePayV2;->Buy(Lcom/xinyue/sdk/quick/XinyuePayV2BuyParam;)V

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_1
    if-nez v0, :cond_3

    .line 1525
    invoke-static {}, Lcom/bantu/trgame/TRGame;->PayGetProductList()V

    :cond_3
    return-void

    .line 1494
    :cond_4
    :goto_2
    invoke-static {}, Lcom/bantu/trgame/TRGame;->PayGetProductList()V

    return-void
.end method

.method public static requestGamePermissions()V
    .locals 1

    .line 564
    :try_start_0
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-virtual {v0}, Lcom/bantu/trgame/TRGame;->checkSelfPermission()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 568
    :catch_0
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-virtual {v0}, Lcom/bantu/trgame/TRGame;->checkSelfPermission()V

    :goto_0
    return-void
.end method

.method public static native requestPermissionSuccess()V
.end method

.method public static sendEventToDT(Ljava/lang/String;)V
    .locals 2

    .line 1228
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    new-instance v1, Lcom/bantu/trgame/TRGame$12;

    invoke-direct {v1, p0}, Lcom/bantu/trgame/TRGame$12;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setPrivacyChecked(Landroid/app/Application;Landroid/content/Context;)V
    .locals 5

    :try_start_0
    const-string v0, "com.excelliance.lbsdk.LebianSdk"

    .line 974
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setPrivacyChecked"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    .line 975
    const-class v3, Landroid/app/Application;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 976
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 978
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static showGameCenter()V
    .locals 3

    .line 1259
    :try_start_0
    invoke-static {}, Lcom/xinyue/sdk/gamecenter/GameCenter;->getInstance()Lcom/xinyue/sdk/gamecenter/GameCenter;

    move-result-object v0

    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-virtual {v0, v1}, Lcom/xinyue/sdk/gamecenter/GameCenter;->show(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1261
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GameCenter fail: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cocos2dx"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static startAlipay(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 904
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static startGetServerCertificate(Ljava/lang/String;)V
    .locals 2

    .line 279
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/bantu/trgame/TRGame$3;

    invoke-direct {v1, p0}, Lcom/bantu/trgame/TRGame$3;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 286
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static startRequestPermission()V
    .locals 3

    const-string v0, "cocos2dx"

    const-string v1, "startRequestPermission"

    .line 610
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 611
    sput-boolean v0, Lcom/bantu/trgame/TRGame;->isRequestPermission:Z

    .line 612
    sget-object v0, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 614
    sget-object v1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const/16 v2, 0x141

    invoke-static {v1, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public static startwxpay(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 912
    sget-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static trustAllCertificates()V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    .line 244
    new-instance v1, Lcom/bantu/trgame/TRGame$1;

    invoke-direct {v1}, Lcom/bantu/trgame/TRGame$1;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    :try_start_0
    const-string v1, "TLS"

    .line 260
    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 261
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 264
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-static {v0}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 267
    new-instance v0, Lcom/bantu/trgame/TRGame$2;

    invoke-direct {v0}, Lcom/bantu/trgame/TRGame$2;-><init>()V

    invoke-static {v0}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 273
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static userCenterExit()V
    .locals 0

    .line 1317
    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->Exit()V

    return-void
.end method

.method public static userCenterLogin()V
    .locals 0

    .line 1270
    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->Login()V

    return-void
.end method

.method public static userCenterLogout()V
    .locals 0

    .line 1278
    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->Logout()V

    return-void
.end method


# virtual methods
.method public checkSelfPermission()V
    .locals 3

    .line 576
    sget-object v0, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 577
    :goto_0
    sget-object v1, Lcom/bantu/trgame/TRGame;->permissions:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 579
    sget-object v2, Lcom/bantu/trgame/TRGame;->context:Landroid/content/Context;

    aget-object v1, v1, v0

    invoke-static {v2, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 583
    sget-object v1, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    sget-object v2, Lcom/bantu/trgame/TRGame;->permissions:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 593
    :cond_1
    sget-object v0, Lcom/bantu/trgame/TRGame;->noPermissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 596
    new-instance v0, Lcom/bantu/trgame/TRGame$7;

    invoke-direct {v0, p0}, Lcom/bantu/trgame/TRGame$7;-><init>(Lcom/bantu/trgame/TRGame;)V

    invoke-virtual {p0, v0}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 605
    :cond_2
    invoke-static {}, Lcom/bantu/trgame/TRGame;->startRequestPermission()V

    :goto_1
    return-void
.end method

.method public getCertificateFingerprint(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 298
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 299
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    .line 302
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->connect()V

    .line 305
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getServerCertificates()[Ljava/security/cert/Certificate;

    move-result-object p1

    const/4 v0, 0x0

    .line 308
    aget-object p1, p1, v0

    const-string v1, "SHA-256"

    .line 311
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 312
    invoke-virtual {p1}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p1

    .line 313
    invoke-virtual {v1, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 317
    array-length v2, p1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, p1, v3

    const-string v5, "%02X"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    .line 318
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v6, v0

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 321
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    .line 323
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 784
    invoke-super {p0, p1, p2, p3}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x1

    .line 785
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 786
    invoke-static {p0, p1, p2, p3}, Lcom/xinyue/sdk/quick/XinyueUser;->onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V

    :cond_0
    const/4 v0, -0x1

    if-eq p2, v0, :cond_1

    return-void

    :cond_1
    const/16 p2, 0x2710

    if-eq p1, p2, :cond_2

    goto :goto_0

    :cond_2
    const-string p1, "image_data"

    .line 793
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object p1

    .line 794
    invoke-static {p1}, Lcom/bantu/trgame/TRGame;->nativeGetHeaderImgCB([B)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 200
    invoke-super {p0, p1}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onCreate(Landroid/os/Bundle;)V

    .line 201
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getGLSurfaceView()Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getGLSurfaceView()Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;->setMultipleTouchEnabled(Z)V

    .line 207
    :cond_0
    invoke-static {p0}, Lcom/bantu/trgame/FunctionConst;->getInstance(Landroid/content/Context;)Lcom/bantu/trgame/FunctionConst;

    move-result-object p1

    iput-object p1, p0, Lcom/bantu/trgame/TRGame;->funConst:Lcom/bantu/trgame/FunctionConst;

    .line 208
    sput-object p0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    .line 209
    sput-object p0, Lcom/bantu/trgame/TRGame;->mActivity:Landroid/app/Activity;

    .line 210
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/bantu/trgame/TRGame;->context:Landroid/content/Context;

    .line 211
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/bantu/trgame/TRGame;->handler:Landroid/os/Handler;

    const/4 p1, 0x1

    .line 215
    invoke-static {p1}, Lcom/xinyue/sdk/quick/XinyueUser;->setIsLandScape(Z)V

    :try_start_0
    const-string v0, "android.permission.READ_PHONE_STATE"

    .line 221
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 222
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    :catch_0
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 232
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 233
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 234
    invoke-virtual {p0}, Lcom/bantu/trgame/TRGame;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 238
    :cond_2
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueUser;->onCreate(Landroid/app/Activity;)V

    .line 240
    invoke-static {p0}, Lcom/bantu/trgame/TRGame;->nativeInit(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "cocos2dx"

    const-string v1, "trgame onDestroy"

    .line 765
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    invoke-static {}, Lcom/bantu/trgame/TRGame;->nativeGameDestory()V

    const/4 v0, 0x0

    .line 767
    sput-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    .line 768
    invoke-super {p0}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onDestroy()V

    const/4 v0, 0x1

    .line 769
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 770
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueUser;->onDestroy(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 776
    invoke-super {p0, p1}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onNewIntent(Landroid/content/Intent;)V

    const/4 v0, 0x1

    .line 777
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 778
    invoke-static {p1}, Lcom/xinyue/sdk/quick/XinyueUser;->onNewIntent(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 747
    invoke-super {p0}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onPause()V

    const/4 v0, 0x1

    .line 748
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 749
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueUser;->onPause(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 5

    const-string p1, "onRequestPermissionsResult"

    const-string v0, "cocos2dx"

    .line 629
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    const/4 v1, 0x0

    move v3, p1

    move v2, v1

    .line 632
    :goto_0
    array-length v4, p2

    if-ge v2, v4, :cond_1

    .line 634
    aget v4, p3, v2

    if-eqz v4, :cond_0

    move v3, v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 642
    :cond_1
    invoke-static {}, Lcom/bantu/trgame/TRGame;->isGameCouldRunByPackageName()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 643
    sget-boolean p1, Lcom/bantu/trgame/TRGame;->isRequestPermission:Z

    if-eqz p1, :cond_3

    .line 644
    sput-boolean v1, Lcom/bantu/trgame/TRGame;->isRequestPermission:Z

    const-string p1, "onRequestPermissionsResult special channel start game"

    .line 645
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    new-instance p1, Lcom/bantu/trgame/TRGame$8;

    invoke-direct {p1, p0}, Lcom/bantu/trgame/TRGame$8;-><init>(Lcom/bantu/trgame/TRGame;)V

    invoke-virtual {p0, p1}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_2
    if-ne p1, v3, :cond_3

    .line 658
    sput-boolean v1, Lcom/bantu/trgame/TRGame;->isRequestPermission:Z

    const-string p1, "onRequestPermissionsResult all Permissions Get"

    .line 659
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    new-instance p1, Lcom/bantu/trgame/TRGame$9;

    invoke-direct {p1, p0}, Lcom/bantu/trgame/TRGame$9;-><init>(Lcom/bantu/trgame/TRGame;)V

    invoke-virtual {p0, p1}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    :cond_3
    :goto_1
    return-void
.end method

.method protected onRestart()V
    .locals 2

    .line 728
    invoke-super {p0}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onRestart()V

    const/4 v0, 0x1

    .line 729
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 730
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueUser;->onRestart(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 737
    invoke-super {p0}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onResume()V

    const/4 v0, 0x1

    .line 738
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 739
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueUser;->onResume(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 553
    invoke-super {p0}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onStart()V

    const/4 v0, 0x1

    .line 554
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 555
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueUser;->onStart(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 757
    invoke-super {p0}, Lorg/cocos2dx/lib/Cocos2dxActivity;->onStop()V

    const/4 v0, 0x1

    .line 758
    iget-boolean v1, p0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-ne v0, v1, :cond_0

    .line 759
    invoke-static {p0}, Lcom/xinyue/sdk/quick/XinyueUser;->onStop(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
