.class public abstract Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.xiaomi.gamecenter.sdk.IGameCenterSDK"

.field static final TRANSACTION_ConnService:I = 0x1

.field static final TRANSACTION_ConnServiceNew:I = 0x31

.field static final TRANSACTION_acceptAllMessage:I = 0x15

.field static final TRANSACTION_acceptMessage:I = 0x14

.field static final TRANSACTION_adcPay:I = 0x3e

.field static final TRANSACTION_appExit:I = 0x2f

.field static final TRANSACTION_authAccount:I = 0x34

.field static final TRANSACTION_canPayForWX:I = 0x33

.field static final TRANSACTION_checkJoinedUnion:I = 0x26

.field static final TRANSACTION_checkMiTalkStatus:I = 0x24

.field static final TRANSACTION_checkVipIsScubscribed:I = 0x28

.field static final TRANSACTION_deleteMe:I = 0x1c

.field static final TRANSACTION_disableAnti:I = 0x3a

.field static final TRANSACTION_disableHeartBeatReport:I = 0x3d

.field static final TRANSACTION_exchangeInfo:I = 0x36

.field static final TRANSACTION_faceDetect:I = 0x47

.field static final TRANSACTION_foregroundChange:I = 0x41

.field static final TRANSACTION_getDeviceID:I = 0x35

.field static final TRANSACTION_getFuid:I = 0x38

.field static final TRANSACTION_getLastConnectError:I = 0x3c

.field static final TRANSACTION_getMilinkProps:I = 0x39

.field static final TRANSACTION_getRemoteViews:I = 0xc

.field static final TRANSACTION_getUnionList:I = 0x2a

.field static final TRANSACTION_getVipList:I = 0x2b

.field static final TRANSACTION_iaaLogin:I = 0x3f

.field static final TRANSACTION_inAppPay:I = 0x42

.field static final TRANSACTION_initForIap:I = 0x43

.field static final TRANSACTION_isMiAccountLogin:I = 0x30

.field static final TRANSACTION_joinUnion:I = 0x25

.field static final TRANSACTION_lifecycleCallback:I = 0x37

.field static final TRANSACTION_loadGameFriends:I = 0x10

.field static final TRANSACTION_loadGameInfo:I = 0xe

.field static final TRANSACTION_loadGameMe:I = 0xf

.field static final TRANSACTION_loadGameMessage:I = 0x13

.field static final TRANSACTION_loadLeaderBoard:I = 0x19

.field static final TRANSACTION_loadLotteryPrize:I = 0x1d

.field static final TRANSACTION_messageBlock:I = 0x1a

.field static final TRANSACTION_miCardPay:I = 0x6

.field static final TRANSACTION_miGetAccountInfo:I = 0x7

.field static final TRANSACTION_miLogin:I = 0x2

.field static final TRANSACTION_miLogout:I = 0x3

.field static final TRANSACTION_miPayForWX:I = 0x32

.field static final TRANSACTION_miUniLogin:I = 0x44

.field static final TRANSACTION_miUniPay:I = 0xd

.field static final TRANSACTION_miUniPayOffline:I = 0x4

.field static final TRANSACTION_miUniPayOnline:I = 0x5

.field static final TRANSACTION_miUniPayV2:I = 0x45

.field static final TRANSACTION_miWindow:I = 0xb

.field static final TRANSACTION_onAppExit:I = 0x46

.field static final TRANSACTION_openAppReport:I = 0xa

.field static final TRANSACTION_openAppReportForInit:I = 0x2e

.field static final TRANSACTION_openMiTalkUpdateSite:I = 0x2c

.field static final TRANSACTION_registCallback:I = 0x8

.field static final TRANSACTION_sendGameMessage:I = 0x12

.field static final TRANSACTION_sendInviteMessage:I = 0x1b

.field static final TRANSACTION_sendInviteMessageNew:I = 0x23

.field static final TRANSACTION_sendLogToService:I = 0x1f

.field static final TRANSACTION_sendTextMsgToFriend:I = 0x29

.field static final TRANSACTION_setFloatWindowShow:I = 0x3b

.field static final TRANSACTION_shareToMiTalkForImgAndUrl:I = 0x2d

.field static final TRANSACTION_shareToMiliao:I = 0x1e

.field static final TRANSACTION_shareToMiliaoForLargeImg:I = 0x22

.field static final TRANSACTION_subscribeVip:I = 0x27

.field static final TRANSACTION_syncResult:I = 0x20

.field static final TRANSACTION_syncResults:I = 0x21

.field static final TRANSACTION_unregistCallBack:I = 0x9

.field static final TRANSACTION_updateMe:I = 0x11

.field static final TRANSACTION_updateResult:I = 0x17

.field static final TRANSACTION_updateResults:I = 0x18

.field static final TRANSACTION_useHeart:I = 0x16

.field static final TRANSACTION_userAntiInfo:I = 0x40

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.xiaomi.gamecenter.sdk.IGameCenterSDK"

    invoke-virtual {p0, p0, v0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/IBinder;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x22

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    return-object p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    const-string v0, "com.xiaomi.gamecenter.sdk.IGameCenterSDK"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_2

    instance-of v1, v0, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    return-object v0

    :cond_2
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub$Proxy;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x24

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub$Proxy;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    if-nez v1, :cond_2

    if-eqz p0, :cond_1

    sput-object p0, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub$Proxy;->a:Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    return v0

    :cond_1
    return v8

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setDefaultImpl() called twice"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    move-object/from16 v0, p3

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    move/from16 v3, p4

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v1, v5, v12

    const/4 v1, 0x1

    aput-object p2, v5, v1

    const/4 v6, 0x2

    aput-object v0, v5, v6

    const/4 v7, 0x3

    aput-object v2, v5, v7

    move v2, v7

    sget-object v7, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v10, v4, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v10, v12

    const-class v8, Landroid/os/Parcel;

    aput-object v8, v10, v1

    aput-object v8, v10, v6

    aput-object v4, v10, v2

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x0

    const/16 v9, 0x23

    move-object v6, p0

    invoke-static/range {v5 .. v11}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v4, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v4, :cond_0

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const v2, 0x5f4e5446

    const-string v4, "com.xiaomi.gamecenter.sdk.IGameCenterSDK"

    if-eq p1, v2, :cond_4b

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :pswitch_0
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->faceDetect()I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_1
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->onAppExit()V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_2
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miUniPayV2(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_3
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miUniLogin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_4
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->initForIap(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_5
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    goto :goto_0

    :cond_1
    move-object p1, v2

    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_2

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    :cond_2
    invoke-virtual {p0, p1, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->inAppPay(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;)Lcom/xiaomi/gamecenter/sdk/paysdk/MiPaySDKError;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_3

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/paysdk/MiPaySDKError;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    :cond_3
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1
    return v1

    :pswitch_6
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_4

    move v3, v1

    goto :goto_2

    :cond_4
    move v3, v12

    :goto_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_5

    move v12, v1

    :cond_5
    invoke-virtual {p0, p1, v2, v3, v12}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->foregroundChange(Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_7
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->userAntiInfo()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_8
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->iaaLogin(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_6

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_3

    :cond_6
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_3
    return v1

    :pswitch_9
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_7

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    :cond_7
    invoke-virtual {p0, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->adcPay(Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;)Lcom/xiaomi/gamecenter/sdk/adc/MiAdcError;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_8

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/adc/MiAdcError;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_4

    :cond_8
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_4
    return v1

    :pswitch_a
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_9

    move v12, v1

    :cond_9
    invoke-virtual {p0, p1, v12}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->disableHeartBeatReport(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_b
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->getLastConnectError(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/ErrorInfo;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_a

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/ErrorInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_5

    :cond_a
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_5
    return v1

    :pswitch_c
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_b

    move v12, v1

    :cond_b
    invoke-virtual {p0, p1, v2, v12}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->setFloatWindowShow(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_d
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_c

    move v12, v1

    :cond_c
    invoke-virtual {p0, p1, v12}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->disableAnti(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_e
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->getMilinkProps(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_d

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_6

    :cond_d
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_6
    return v1

    :pswitch_f
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->getFuid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_10
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_e

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/LifecycleInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/LifecycleInfo;

    :cond_e
    invoke-virtual {p0, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->lifecycleCallback(Lcom/xiaomi/gamecenter/sdk/entry/LifecycleInfo;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_11
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_f

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/SdkJarInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/SdkJarInfo;

    :cond_f
    invoke-virtual {p0, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->exchangeInfo(Lcom/xiaomi/gamecenter/sdk/entry/SdkJarInfo;)Lcom/xiaomi/gamecenter/sdk/entry/ServiceInfo;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_10

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/ServiceInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_7

    :cond_10
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_7
    return v1

    :pswitch_12
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->getDeviceID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_13
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_11

    move v12, v1

    :cond_11
    invoke-virtual {p0, v12}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->authAccount(Z)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_14
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_12

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Landroid/os/Bundle;

    :cond_12
    invoke-virtual {p0, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->canPayForWX(Landroid/os/Bundle;)Z

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_15
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_13

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    :cond_13
    invoke-virtual {p0, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miPayForWX(Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_16
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_14

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    :cond_14
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->ConnServiceNew(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_17
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->isMiAccountLogin()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_15

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_8

    :cond_15
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_8
    return v1

    :pswitch_18
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->appExit()I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_19
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_16

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    :cond_16
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->openAppReportForInit(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_1a
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_17

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    :cond_17
    move-object v3, p0

    move-object v8, v2

    invoke-virtual/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->shareToMiTalkForImgAndUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_18

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_9

    :cond_18
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_9
    return v1

    :pswitch_1b
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->openMiTalkUpdateSite()V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_1c
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->getVipList()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_19

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_a

    :cond_19
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_a
    return v1

    :pswitch_1d
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->getUnionList()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_1a

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_b

    :cond_1a
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_b
    return v1

    :pswitch_1e
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->sendTextMsgToFriend()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_1b

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_c

    :cond_1b
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_c
    return v1

    :pswitch_1f
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->checkVipIsScubscribed(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_1c

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_d

    :cond_1c
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_d
    return v1

    :pswitch_20
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->subscribeVip(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_1d

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_e

    :cond_1d
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_e
    return v1

    :pswitch_21
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->checkJoinedUnion(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_1e

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_f

    :cond_1e
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_f
    return v1

    :pswitch_22
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->joinUnion(Ljava/lang/String;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_1f

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_10

    :cond_1f
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_10
    return v1

    :pswitch_23
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->checkMiTalkStatus()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_20

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_11

    :cond_20
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_11
    return v1

    :pswitch_24
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    if-eqz v6, :cond_21

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    :cond_21
    invoke-virtual {p0, p1, v4, v5, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->sendInviteMessageNew(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_22

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_12

    :cond_22
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_12
    return v1

    :pswitch_25
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-eqz v5, :cond_23

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    :cond_23
    invoke-virtual {p0, p1, v4, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->shareToMiliaoForLargeImg(Ljava/lang/String;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_24

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_13

    :cond_24
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_13
    return v1

    :pswitch_26
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/gam/ScoresEntry;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/xiaomi/gamecenter/sdk/gam/ScoresEntry;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    invoke-virtual {p0, p1, v2, v4, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->syncResults([Lcom/xiaomi/gamecenter/sdk/gam/ScoresEntry;I[B[B)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_25

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_14

    :cond_25
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_14
    return v1

    :pswitch_27
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v7

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v8

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->syncResult(Ljava/lang/String;II[B[B)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_26

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_15

    :cond_26
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_15
    return v1

    :pswitch_28
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->sendLogToService(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_29
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_27

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    :cond_27
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v2, p1, v4, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->shareToMiliao(Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_28

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_16

    :cond_28
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_16
    return v1

    :pswitch_2a
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->loadLotteryPrize()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_29

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_17

    :cond_29
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_17
    return v1

    :pswitch_2b
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->deleteMe()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_2a

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_18

    :cond_2a
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_18
    return v1

    :pswitch_2c
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2b

    move v5, v1

    goto :goto_19

    :cond_2b
    move v5, v12

    :goto_19
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/gam/GamMetaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    move-object v7, p1

    check-cast v7, [Lcom/xiaomi/gamecenter/sdk/gam/GamMetaInfo;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2c

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;

    :cond_2c
    move-object v3, p0

    move-object v8, v2

    invoke-virtual/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->sendInviteMessage(Ljava/lang/String;ZLjava/lang/String;[Lcom/xiaomi/gamecenter/sdk/gam/GamMetaInfo;Lcom/xiaomi/gamecenter/sdk/gam/MiliaoInfo;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_2d

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1a

    :cond_2d
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1a
    return v1

    :pswitch_2d
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2e

    move p1, v1

    goto :goto_1b

    :cond_2e
    move p1, v12

    :goto_1b
    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->messageBlock(Z)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_2f

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1c

    :cond_2f
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1c
    return v1

    :pswitch_2e
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    invoke-virtual {p0, p1, v2, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->loadLeaderBoard(Ljava/lang/String;II)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_30

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :cond_30
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    return v1

    :pswitch_2f
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/gam/ScoresEntry;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, [Lcom/xiaomi/gamecenter/sdk/gam/ScoresEntry;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v6

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v7

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v10

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->updateResults([Lcom/xiaomi/gamecenter/sdk/gam/ScoresEntry;I[B[BLjava/lang/String;ILjava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_31

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1e

    :cond_31
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1e
    return v1

    :pswitch_30
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v7

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v8

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v10

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v11

    move-object v3, p0

    invoke-virtual/range {v3 .. v11}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->updateResult(Ljava/lang/String;II[B[BLjava/lang/String;ILjava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_32

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1f

    :cond_32
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1f
    return v1

    :pswitch_31
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_33

    move p2, v1

    goto :goto_20

    :cond_33
    move p2, v12

    :goto_20
    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->useHeart(IZ)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_34

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_21

    :cond_34
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_21
    return v1

    :pswitch_32
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->acceptAllMessage()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_35

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_22

    :cond_35
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_22
    return v1

    :pswitch_33
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->acceptMessage(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_36

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_23

    :cond_36
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_23
    return v1

    :pswitch_34
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->loadGameMessage()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_37

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_24

    :cond_37
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_24
    return v1

    :pswitch_35
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_38

    move v5, v1

    goto :goto_25

    :cond_38
    move v5, v12

    :goto_25
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v9

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/gam/GamMetaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    move-object v10, p1

    check-cast v10, [Lcom/xiaomi/gamecenter/sdk/gam/GamMetaInfo;

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->sendGameMessage(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;I[B[Lcom/xiaomi/gamecenter/sdk/gam/GamMetaInfo;)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_39

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_26

    :cond_39
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_26
    return v1

    :pswitch_36
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    invoke-virtual {p0, p1, v2, v4, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->updateMe(II[B[B)Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_3a

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_27

    :cond_3a
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_27
    return v1

    :pswitch_37
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->loadGameFriends()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_3b

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_28

    :cond_3b
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_28
    return v1

    :pswitch_38
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->loadGameMe()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_3c

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_29

    :cond_3c
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_29
    return v1

    :pswitch_39
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->loadGameInfo()Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_3d

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/gam/MiGamMessageResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2a

    :cond_3d
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_2a
    return v1

    :pswitch_3a
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_3e

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    :cond_3e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v2, p1, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miUniPay(Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_3b
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->getRemoteViews(Ljava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_3f

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2b

    :cond_3f
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_2b
    return v1

    :pswitch_3c
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miWindow()I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_3d
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_40

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    :cond_40
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->openAppReport(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_3e
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/IServiceCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/xiaomi/gamecenter/sdk/IServiceCallback;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->unregistCallBack(Lcom/xiaomi/gamecenter/sdk/IServiceCallback;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_3f
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/IServiceCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/xiaomi/gamecenter/sdk/IServiceCallback;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->registCallback(Lcom/xiaomi/gamecenter/sdk/IServiceCallback;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_40
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miGetAccountInfo(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_41

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2c

    :cond_41
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_2c
    return v1

    :pswitch_41
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_42

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/CardBuyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/entry/CardBuyInfo;

    goto :goto_2d

    :cond_42
    move-object p1, v2

    :goto_2d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-eqz v5, :cond_43

    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Landroid/os/Bundle;

    :cond_43
    invoke-virtual {p0, p1, v4, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miCardPay(Lcom/xiaomi/gamecenter/sdk/entry/CardBuyInfo;Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_42
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_44

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfoOnline;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfoOnline;

    goto :goto_2e

    :cond_44
    move-object p1, v2

    :goto_2e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-eqz v5, :cond_45

    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    :cond_45
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, v4, v2, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miUniPayOnline(Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfoOnline;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_43
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_46

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfoOffline;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfoOffline;

    goto :goto_2f

    :cond_46
    move-object p1, v2

    :goto_2f
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-eqz v5, :cond_47

    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    :cond_47
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, v4, v2, p2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miUniPayOffline(Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfoOffline;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_44
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miLogout(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_45
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-eqz v5, :cond_48

    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Landroid/os/Bundle;

    :cond_48
    invoke-virtual {p0, p1, v4, v2}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->miLogin(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;

    move-result-object p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_49

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_30

    :cond_49
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->writeInt(I)V

    :goto_30
    return v1

    :pswitch_46
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_4a

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    :cond_4a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK$Stub;->ConnService(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {v0}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :cond_4b
    invoke-virtual {v0, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
