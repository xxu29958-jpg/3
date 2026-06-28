package com.xiaomi.gamecenter.sdk;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.widget.RemoteViews;
import com.xiaomi.gamecenter.sdk.IServiceCallback;
import com.xiaomi.gamecenter.sdk.account.MilinkAccountProps;
import com.xiaomi.gamecenter.sdk.adc.MiAdcError;
import com.xiaomi.gamecenter.sdk.entry.CardBuyInfo;
import com.xiaomi.gamecenter.sdk.entry.ErrorInfo;
import com.xiaomi.gamecenter.sdk.entry.LifecycleInfo;
import com.xiaomi.gamecenter.sdk.entry.LoginResult;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfo;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfoOffline;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfoOnline;
import com.xiaomi.gamecenter.sdk.entry.SdkJarInfo;
import com.xiaomi.gamecenter.sdk.entry.ServiceInfo;
import com.xiaomi.gamecenter.sdk.gam.GamMetaInfo;
import com.xiaomi.gamecenter.sdk.gam.MiGamMessageResponse;
import com.xiaomi.gamecenter.sdk.gam.MiliaoInfo;
import com.xiaomi.gamecenter.sdk.gam.ScoresEntry;
import com.xiaomi.gamecenter.sdk.paysdk.MiPaySDKError;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public interface IGameCenterSDK extends IInterface {

    public static class Default implements IGameCenterSDK {
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public boolean ConnService(MiAppInfo miAppInfo, String str) throws RemoteException {
            return false;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int ConnServiceNew(MiAppInfo miAppInfo, String str) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse acceptAllMessage() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse acceptMessage(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiAdcError adcPay(MiBuyInfo miBuyInfo) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int appExit() throws RemoteException {
            return 0;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int authAccount(boolean z) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public boolean canPayForWX(Bundle bundle) throws RemoteException {
            return false;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse checkJoinedUnion(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse checkMiTalkStatus() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse checkVipIsScubscribed(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse deleteMe() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void disableAnti(String str, boolean z) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void disableHeartBeatReport(String str, boolean z) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public ServiceInfo exchangeInfo(SdkJarInfo sdkJarInfo) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int faceDetect() throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void foregroundChange(String str, String str2, boolean z, boolean z2) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public String getDeviceID() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public String getFuid(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public ErrorInfo getLastConnectError(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MilinkAccountProps getMilinkProps(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public RemoteViews getRemoteViews(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse getUnionList() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse getVipList() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public LoginResult iaaLogin(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiPaySDKError inAppPay(MiAppInfo miAppInfo, MiBuyInfo miBuyInfo) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int initForIap(String str) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public Bundle isMiAccountLogin() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse joinUnion(String str, String str2) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void lifecycleCallback(LifecycleInfo lifecycleInfo) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse loadGameFriends() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse loadGameInfo() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse loadGameMe() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse loadGameMessage() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse loadLeaderBoard(String str, int i, int i2) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse loadLotteryPrize() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse messageBlock(boolean z) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int miCardPay(CardBuyInfo cardBuyInfo, String str, Bundle bundle) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiAccountInfo miGetAccountInfo(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public LoginResult miLogin(String str, String str2, Bundle bundle) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void miLogout(String str) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int miPayForWX(MiBuyInfo miBuyInfo) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public String miUniLogin(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int miUniPay(MiBuyInfo miBuyInfo, String str, String str2) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int miUniPayOffline(MiBuyInfoOffline miBuyInfoOffline, String str, Bundle bundle, String str2) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int miUniPayOnline(MiBuyInfoOnline miBuyInfoOnline, String str, Bundle bundle, String str2) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int miUniPayV2(String str) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int miWindow() throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void onAppExit() throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void openAppReport(MiAppInfo miAppInfo, String str) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void openAppReportForInit(MiAppInfo miAppInfo, String str) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void openMiTalkUpdateSite() throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void registCallback(IServiceCallback iServiceCallback, String str) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse sendGameMessage(String str, boolean z, String str2, String str3, int i, byte[] bArr, GamMetaInfo[] gamMetaInfoArr) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse sendInviteMessage(String str, boolean z, String str2, GamMetaInfo[] gamMetaInfoArr, MiliaoInfo miliaoInfo) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse sendInviteMessageNew(String str, String str2, String str3, MiliaoInfo miliaoInfo) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void sendLogToService(String str) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse sendTextMsgToFriend() throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public int setFloatWindowShow(String str, String str2, boolean z) throws RemoteException {
            return 0;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse shareToMiTalkForImgAndUrl(String str, String str2, String str3, String str4, MiliaoInfo miliaoInfo) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse shareToMiliao(MiliaoInfo miliaoInfo, String str, String str2, String str3) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse shareToMiliaoForLargeImg(String str, String str2, MiliaoInfo miliaoInfo) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse subscribeVip(String str) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse syncResult(String str, int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse syncResults(ScoresEntry[] scoresEntryArr, int i, byte[] bArr, byte[] bArr2) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public void unregistCallBack(IServiceCallback iServiceCallback, String str) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse updateMe(int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse updateResult(String str, int i, int i2, byte[] bArr, byte[] bArr2, String str2, int i3, String str3) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse updateResults(ScoresEntry[] scoresEntryArr, int i, byte[] bArr, byte[] bArr2, String str, int i2, String str2) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public MiGamMessageResponse useHeart(int i, boolean z) throws RemoteException {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
        public String userAntiInfo() throws RemoteException {
            return null;
        }
    }

    public static abstract class Stub extends Binder implements IGameCenterSDK {
        private static final String DESCRIPTOR = "com.xiaomi.gamecenter.sdk.IGameCenterSDK";
        static final int TRANSACTION_ConnService = 1;
        static final int TRANSACTION_ConnServiceNew = 49;
        static final int TRANSACTION_acceptAllMessage = 21;
        static final int TRANSACTION_acceptMessage = 20;
        static final int TRANSACTION_adcPay = 62;
        static final int TRANSACTION_appExit = 47;
        static final int TRANSACTION_authAccount = 52;
        static final int TRANSACTION_canPayForWX = 51;
        static final int TRANSACTION_checkJoinedUnion = 38;
        static final int TRANSACTION_checkMiTalkStatus = 36;
        static final int TRANSACTION_checkVipIsScubscribed = 40;
        static final int TRANSACTION_deleteMe = 28;
        static final int TRANSACTION_disableAnti = 58;
        static final int TRANSACTION_disableHeartBeatReport = 61;
        static final int TRANSACTION_exchangeInfo = 54;
        static final int TRANSACTION_faceDetect = 71;
        static final int TRANSACTION_foregroundChange = 65;
        static final int TRANSACTION_getDeviceID = 53;
        static final int TRANSACTION_getFuid = 56;
        static final int TRANSACTION_getLastConnectError = 60;
        static final int TRANSACTION_getMilinkProps = 57;
        static final int TRANSACTION_getRemoteViews = 12;
        static final int TRANSACTION_getUnionList = 42;
        static final int TRANSACTION_getVipList = 43;
        static final int TRANSACTION_iaaLogin = 63;
        static final int TRANSACTION_inAppPay = 66;
        static final int TRANSACTION_initForIap = 67;
        static final int TRANSACTION_isMiAccountLogin = 48;
        static final int TRANSACTION_joinUnion = 37;
        static final int TRANSACTION_lifecycleCallback = 55;
        static final int TRANSACTION_loadGameFriends = 16;
        static final int TRANSACTION_loadGameInfo = 14;
        static final int TRANSACTION_loadGameMe = 15;
        static final int TRANSACTION_loadGameMessage = 19;
        static final int TRANSACTION_loadLeaderBoard = 25;
        static final int TRANSACTION_loadLotteryPrize = 29;
        static final int TRANSACTION_messageBlock = 26;
        static final int TRANSACTION_miCardPay = 6;
        static final int TRANSACTION_miGetAccountInfo = 7;
        static final int TRANSACTION_miLogin = 2;
        static final int TRANSACTION_miLogout = 3;
        static final int TRANSACTION_miPayForWX = 50;
        static final int TRANSACTION_miUniLogin = 68;
        static final int TRANSACTION_miUniPay = 13;
        static final int TRANSACTION_miUniPayOffline = 4;
        static final int TRANSACTION_miUniPayOnline = 5;
        static final int TRANSACTION_miUniPayV2 = 69;
        static final int TRANSACTION_miWindow = 11;
        static final int TRANSACTION_onAppExit = 70;
        static final int TRANSACTION_openAppReport = 10;
        static final int TRANSACTION_openAppReportForInit = 46;
        static final int TRANSACTION_openMiTalkUpdateSite = 44;
        static final int TRANSACTION_registCallback = 8;
        static final int TRANSACTION_sendGameMessage = 18;
        static final int TRANSACTION_sendInviteMessage = 27;
        static final int TRANSACTION_sendInviteMessageNew = 35;
        static final int TRANSACTION_sendLogToService = 31;
        static final int TRANSACTION_sendTextMsgToFriend = 41;
        static final int TRANSACTION_setFloatWindowShow = 59;
        static final int TRANSACTION_shareToMiTalkForImgAndUrl = 45;
        static final int TRANSACTION_shareToMiliao = 30;
        static final int TRANSACTION_shareToMiliaoForLargeImg = 34;
        static final int TRANSACTION_subscribeVip = 39;
        static final int TRANSACTION_syncResult = 32;
        static final int TRANSACTION_syncResults = 33;
        static final int TRANSACTION_unregistCallBack = 9;
        static final int TRANSACTION_updateMe = 17;
        static final int TRANSACTION_updateResult = 23;
        static final int TRANSACTION_updateResults = 24;
        static final int TRANSACTION_useHeart = 22;
        static final int TRANSACTION_userAntiInfo = 64;
        public static ChangeQuickRedirect changeQuickRedirect;

        public static class Proxy implements IGameCenterSDK {
            public static IGameCenterSDK a;
            public static ChangeQuickRedirect changeQuickRedirect;
            private IBinder b;

            Proxy(IBinder iBinder) {
                this.b = iBinder;
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public boolean ConnService(MiAppInfo miAppInfo, String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miAppInfo, str}, this, changeQuickRedirect, false, 37, new Class[]{MiAppInfo.class, String.class}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miAppInfo != null) {
                        parcelObtain.writeInt(1);
                        miAppInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    if (!this.b.transact(1, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().ConnService(miAppInfo, str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int ConnServiceNew(MiAppInfo miAppInfo, String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miAppInfo, str}, this, changeQuickRedirect, false, 85, new Class[]{MiAppInfo.class, String.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miAppInfo != null) {
                        parcelObtain.writeInt(1);
                        miAppInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    if (!this.b.transact(49, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().ConnServiceNew(miAppInfo, str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public String a() {
                return Stub.DESCRIPTOR;
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse acceptAllMessage() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 57, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(21, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().acceptAllMessage();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse acceptMessage(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 56, new Class[]{String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(20, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().acceptMessage(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiAdcError adcPay(MiBuyInfo miBuyInfo) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miBuyInfo}, this, changeQuickRedirect, false, 98, new Class[]{MiBuyInfo.class}, MiAdcError.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiAdcError) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miBuyInfo != null) {
                        parcelObtain.writeInt(1);
                        miBuyInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(62, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().adcPay(miBuyInfo);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiAdcError.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int appExit() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 83, new Class[0], Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(47, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().appExit();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.b;
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int authAccount(boolean z) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 88, new Class[]{Boolean.TYPE}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeInt(z ? 1 : 0);
                    if (!this.b.transact(52, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().authAccount(z);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public boolean canPayForWX(Bundle bundle) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 87, new Class[]{Bundle.class}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(51, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().canPayForWX(bundle);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse checkJoinedUnion(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 74, new Class[]{String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(38, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().checkJoinedUnion(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse checkMiTalkStatus() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 72, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(36, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().checkMiTalkStatus();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse checkVipIsScubscribed(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 76, new Class[]{String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(40, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().checkVipIsScubscribed(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse deleteMe() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 64, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(28, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().deleteMe();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void disableAnti(String str, boolean z) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 94, new Class[]{String.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(z ? 1 : 0);
                    if (this.b.transact(58, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().disableAnti(str, z);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void disableHeartBeatReport(String str, boolean z) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 97, new Class[]{String.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(z ? 1 : 0);
                    if (this.b.transact(61, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().disableHeartBeatReport(str, z);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public ServiceInfo exchangeInfo(SdkJarInfo sdkJarInfo) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{sdkJarInfo}, this, changeQuickRedirect, false, 90, new Class[]{SdkJarInfo.class}, ServiceInfo.class);
                if (patchProxyResultProxy.isSupported) {
                    return (ServiceInfo) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (sdkJarInfo != null) {
                        parcelObtain.writeInt(1);
                        sdkJarInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(Stub.TRANSACTION_exchangeInfo, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().exchangeInfo(sdkJarInfo);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? ServiceInfo.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int faceDetect() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 107, new Class[0], Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(71, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().faceDetect();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void foregroundChange(String str, String str2, boolean z, boolean z2) throws RemoteException {
                Object[] objArr = {str, str2, new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
                ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
                Class cls = Boolean.TYPE;
                if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 101, new Class[]{String.class, String.class, cls, cls}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeInt(z ? 1 : 0);
                    parcelObtain.writeInt(z2 ? 1 : 0);
                    if (this.b.transact(65, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().foregroundChange(str, str2, z, z2);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public String getDeviceID() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 89, new Class[0], String.class);
                if (patchProxyResultProxy.isSupported) {
                    return (String) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(53, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().getDeviceID();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public String getFuid(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 92, new Class[]{String.class}, String.class);
                if (patchProxyResultProxy.isSupported) {
                    return (String) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(56, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().getFuid(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public ErrorInfo getLastConnectError(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 96, new Class[]{String.class}, ErrorInfo.class);
                if (patchProxyResultProxy.isSupported) {
                    return (ErrorInfo) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(60, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().getLastConnectError(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? ErrorInfo.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MilinkAccountProps getMilinkProps(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 93, new Class[]{String.class}, MilinkAccountProps.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MilinkAccountProps) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(57, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().getMilinkProps(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MilinkAccountProps.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public RemoteViews getRemoteViews(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 48, new Class[]{String.class}, RemoteViews.class);
                if (patchProxyResultProxy.isSupported) {
                    return (RemoteViews) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(12, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().getRemoteViews(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? (RemoteViews) RemoteViews.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse getUnionList() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 78, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(42, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().getUnionList();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse getVipList() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 79, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(43, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().getVipList();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public LoginResult iaaLogin(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 99, new Class[]{String.class}, LoginResult.class);
                if (patchProxyResultProxy.isSupported) {
                    return (LoginResult) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(63, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().iaaLogin(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? LoginResult.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiPaySDKError inAppPay(MiAppInfo miAppInfo, MiBuyInfo miBuyInfo) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miAppInfo, miBuyInfo}, this, changeQuickRedirect, false, 102, new Class[]{MiAppInfo.class, MiBuyInfo.class}, MiPaySDKError.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiPaySDKError) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miAppInfo != null) {
                        parcelObtain.writeInt(1);
                        miAppInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (miBuyInfo != null) {
                        parcelObtain.writeInt(1);
                        miBuyInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(66, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().inAppPay(miAppInfo, miBuyInfo);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiPaySDKError.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int initForIap(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 103, new Class[]{String.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(67, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().initForIap(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public Bundle isMiAccountLogin() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 84, new Class[0], Bundle.class);
                if (patchProxyResultProxy.isSupported) {
                    return (Bundle) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(48, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().isMiAccountLogin();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse joinUnion(String str, String str2) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 73, new Class[]{String.class, String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    if (!this.b.transact(37, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().joinUnion(str, str2);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void lifecycleCallback(LifecycleInfo lifecycleInfo) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{lifecycleInfo}, this, changeQuickRedirect, false, 91, new Class[]{LifecycleInfo.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (lifecycleInfo != null) {
                        parcelObtain.writeInt(1);
                        lifecycleInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (this.b.transact(55, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().lifecycleCallback(lifecycleInfo);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse loadGameFriends() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 52, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(16, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().loadGameFriends();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse loadGameInfo() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 50, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(14, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().loadGameInfo();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse loadGameMe() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 51, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(15, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().loadGameMe();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse loadGameMessage() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 55, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(19, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().loadGameMessage();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse loadLeaderBoard(String str, int i, int i2) throws RemoteException {
                Object[] objArr = {str, new Integer(i), new Integer(i2)};
                ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
                Class cls = Integer.TYPE;
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 61, new Class[]{String.class, cls, cls}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    if (!this.b.transact(25, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().loadLeaderBoard(str, i, i2);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse loadLotteryPrize() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 65, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(29, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().loadLotteryPrize();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse messageBlock(boolean z) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 62, new Class[]{Boolean.TYPE}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeInt(z ? 1 : 0);
                    if (!this.b.transact(26, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().messageBlock(z);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int miCardPay(CardBuyInfo cardBuyInfo, String str, Bundle bundle) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{cardBuyInfo, str, bundle}, this, changeQuickRedirect, false, 42, new Class[]{CardBuyInfo.class, String.class, Bundle.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (cardBuyInfo != null) {
                        parcelObtain.writeInt(1);
                        cardBuyInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(6, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miCardPay(cardBuyInfo, str, bundle);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiAccountInfo miGetAccountInfo(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 43, new Class[]{String.class}, MiAccountInfo.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiAccountInfo) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(7, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miGetAccountInfo(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiAccountInfo.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public LoginResult miLogin(String str, String str2, Bundle bundle) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, bundle}, this, changeQuickRedirect, false, 38, new Class[]{String.class, String.class, Bundle.class}, LoginResult.class);
                if (patchProxyResultProxy.isSupported) {
                    return (LoginResult) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(2, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miLogin(str, str2, bundle);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? LoginResult.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void miLogout(String str) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 39, new Class[]{String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (this.b.transact(3, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().miLogout(str);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int miPayForWX(MiBuyInfo miBuyInfo) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miBuyInfo}, this, changeQuickRedirect, false, 86, new Class[]{MiBuyInfo.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miBuyInfo != null) {
                        parcelObtain.writeInt(1);
                        miBuyInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(50, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miPayForWX(miBuyInfo);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public String miUniLogin(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 104, new Class[]{String.class}, String.class);
                if (patchProxyResultProxy.isSupported) {
                    return (String) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(68, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miUniLogin(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int miUniPay(MiBuyInfo miBuyInfo, String str, String str2) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miBuyInfo, str, str2}, this, changeQuickRedirect, false, 49, new Class[]{MiBuyInfo.class, String.class, String.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miBuyInfo != null) {
                        parcelObtain.writeInt(1);
                        miBuyInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    if (!this.b.transact(13, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miUniPay(miBuyInfo, str, str2);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int miUniPayOffline(MiBuyInfoOffline miBuyInfoOffline, String str, Bundle bundle, String str2) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miBuyInfoOffline, str, bundle, str2}, this, changeQuickRedirect, false, 40, new Class[]{MiBuyInfoOffline.class, String.class, Bundle.class, String.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miBuyInfoOffline != null) {
                        parcelObtain.writeInt(1);
                        miBuyInfoOffline.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str2);
                    if (!this.b.transact(4, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miUniPayOffline(miBuyInfoOffline, str, bundle, str2);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int miUniPayOnline(MiBuyInfoOnline miBuyInfoOnline, String str, Bundle bundle, String str2) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miBuyInfoOnline, str, bundle, str2}, this, changeQuickRedirect, false, 41, new Class[]{MiBuyInfoOnline.class, String.class, Bundle.class, String.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miBuyInfoOnline != null) {
                        parcelObtain.writeInt(1);
                        miBuyInfoOnline.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str2);
                    if (!this.b.transact(5, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miUniPayOnline(miBuyInfoOnline, str, bundle, str2);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int miUniPayV2(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 105, new Class[]{String.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(69, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miUniPayV2(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int miWindow() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 47, new Class[0], Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(11, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().miWindow();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void onAppExit() throws RemoteException {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 106, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (this.b.transact(70, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().onAppExit();
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void openAppReport(MiAppInfo miAppInfo, String str) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{miAppInfo, str}, this, changeQuickRedirect, false, 46, new Class[]{MiAppInfo.class, String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miAppInfo != null) {
                        parcelObtain.writeInt(1);
                        miAppInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    if (this.b.transact(10, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().openAppReport(miAppInfo, str);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void openAppReportForInit(MiAppInfo miAppInfo, String str) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{miAppInfo, str}, this, changeQuickRedirect, false, 82, new Class[]{MiAppInfo.class, String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miAppInfo != null) {
                        parcelObtain.writeInt(1);
                        miAppInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    if (this.b.transact(46, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().openAppReportForInit(miAppInfo, str);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void openMiTalkUpdateSite() throws RemoteException {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 80, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (this.b.transact(44, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().openMiTalkUpdateSite();
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void registCallback(IServiceCallback iServiceCallback, String str) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{iServiceCallback, str}, this, changeQuickRedirect, false, 44, new Class[]{IServiceCallback.class, String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeStrongBinder(iServiceCallback != null ? iServiceCallback.asBinder() : null);
                    parcelObtain.writeString(str);
                    if (this.b.transact(8, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().registCallback(iServiceCallback, str);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse sendGameMessage(String str, boolean z, String str2, String str3, int i, byte[] bArr, GamMetaInfo[] gamMetaInfoArr) throws Throwable {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0), str2, str3, new Integer(i), bArr, gamMetaInfoArr}, this, changeQuickRedirect, false, Stub.TRANSACTION_exchangeInfo, new Class[]{String.class, Boolean.TYPE, String.class, String.class, Integer.TYPE, byte[].class, GamMetaInfo[].class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(z ? 1 : 0);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeTypedArray(gamMetaInfoArr, 0);
                    try {
                        if (!this.b.transact(18, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                            MiGamMessageResponse miGamMessageResponseSendGameMessage = Stub.getDefaultImpl().sendGameMessage(str, z, str2, str3, i, bArr, gamMetaInfoArr);
                            parcelObtain2.recycle();
                            parcelObtain.recycle();
                            return miGamMessageResponseSendGameMessage;
                        }
                        parcelObtain2.readException();
                        MiGamMessageResponse miGamMessageResponseCreateFromParcel = parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        return miGamMessageResponseCreateFromParcel;
                    } catch (Throwable th) {
                        th = th;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse sendInviteMessage(String str, boolean z, String str2, GamMetaInfo[] gamMetaInfoArr, MiliaoInfo miliaoInfo) throws Throwable {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0), str2, gamMetaInfoArr, miliaoInfo}, this, changeQuickRedirect, false, 63, new Class[]{String.class, Boolean.TYPE, String.class, GamMetaInfo[].class, MiliaoInfo.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(z ? 1 : 0);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeTypedArray(gamMetaInfoArr, 0);
                    if (miliaoInfo != null) {
                        parcelObtain.writeInt(1);
                        miliaoInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    try {
                        if (!this.b.transact(27, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                            MiGamMessageResponse miGamMessageResponseSendInviteMessage = Stub.getDefaultImpl().sendInviteMessage(str, z, str2, gamMetaInfoArr, miliaoInfo);
                            parcelObtain2.recycle();
                            parcelObtain.recycle();
                            return miGamMessageResponseSendInviteMessage;
                        }
                        parcelObtain2.readException();
                        MiGamMessageResponse miGamMessageResponseCreateFromParcel = parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        return miGamMessageResponseCreateFromParcel;
                    } catch (Throwable th) {
                        th = th;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse sendInviteMessageNew(String str, String str2, String str3, MiliaoInfo miliaoInfo) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, str3, miliaoInfo}, this, changeQuickRedirect, false, 71, new Class[]{String.class, String.class, String.class, MiliaoInfo.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    if (miliaoInfo != null) {
                        parcelObtain.writeInt(1);
                        miliaoInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(35, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().sendInviteMessageNew(str, str2, str3, miliaoInfo);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void sendLogToService(String str) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 67, new Class[]{String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (this.b.transact(31, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().sendLogToService(str);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse sendTextMsgToFriend() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 77, new Class[0], MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(41, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().sendTextMsgToFriend();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public int setFloatWindowShow(String str, String str2, boolean z) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 95, new Class[]{String.class, String.class, Boolean.TYPE}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeInt(z ? 1 : 0);
                    if (!this.b.transact(59, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().setFloatWindowShow(str, str2, z);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse shareToMiTalkForImgAndUrl(String str, String str2, String str3, String str4, MiliaoInfo miliaoInfo) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, str3, str4, miliaoInfo}, this, changeQuickRedirect, false, 81, new Class[]{String.class, String.class, String.class, String.class, MiliaoInfo.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    parcelObtain.writeString(str4);
                    if (miliaoInfo != null) {
                        parcelObtain.writeInt(1);
                        miliaoInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(45, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().shareToMiTalkForImgAndUrl(str, str2, str3, str4, miliaoInfo);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse shareToMiliao(MiliaoInfo miliaoInfo, String str, String str2, String str3) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miliaoInfo, str, str2, str3}, this, changeQuickRedirect, false, 66, new Class[]{MiliaoInfo.class, String.class, String.class, String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (miliaoInfo != null) {
                        parcelObtain.writeInt(1);
                        miliaoInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    if (!this.b.transact(30, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().shareToMiliao(miliaoInfo, str, str2, str3);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse shareToMiliaoForLargeImg(String str, String str2, MiliaoInfo miliaoInfo) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, miliaoInfo}, this, changeQuickRedirect, false, 70, new Class[]{String.class, String.class, MiliaoInfo.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    if (miliaoInfo != null) {
                        parcelObtain.writeInt(1);
                        miliaoInfo.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(34, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().shareToMiliaoForLargeImg(str, str2, miliaoInfo);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse subscribeVip(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 75, new Class[]{String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(39, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().subscribeVip(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse syncResult(String str, int i, int i2, byte[] bArr, byte[] bArr2) throws Throwable {
                Object[] objArr = {str, new Integer(i), new Integer(i2), bArr, bArr2};
                ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
                Class cls = Integer.TYPE;
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 68, new Class[]{String.class, cls, cls, byte[].class, byte[].class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeByteArray(bArr2);
                    try {
                        if (!this.b.transact(32, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                            MiGamMessageResponse miGamMessageResponseSyncResult = Stub.getDefaultImpl().syncResult(str, i, i2, bArr, bArr2);
                            parcelObtain2.recycle();
                            parcelObtain.recycle();
                            return miGamMessageResponseSyncResult;
                        }
                        parcelObtain2.readException();
                        MiGamMessageResponse miGamMessageResponseCreateFromParcel = parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        return miGamMessageResponseCreateFromParcel;
                    } catch (Throwable th) {
                        th = th;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse syncResults(ScoresEntry[] scoresEntryArr, int i, byte[] bArr, byte[] bArr2) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{scoresEntryArr, new Integer(i), bArr, bArr2}, this, changeQuickRedirect, false, 69, new Class[]{ScoresEntry[].class, Integer.TYPE, byte[].class, byte[].class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeTypedArray(scoresEntryArr, 0);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeByteArray(bArr2);
                    if (!this.b.transact(33, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().syncResults(scoresEntryArr, i, bArr, bArr2);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public void unregistCallBack(IServiceCallback iServiceCallback, String str) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{iServiceCallback, str}, this, changeQuickRedirect, false, 45, new Class[]{IServiceCallback.class, String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeStrongBinder(iServiceCallback != null ? iServiceCallback.asBinder() : null);
                    parcelObtain.writeString(str);
                    if (this.b.transact(9, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().unregistCallBack(iServiceCallback, str);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse updateMe(int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException {
                Object[] objArr = {new Integer(i), new Integer(i2), bArr, bArr2};
                ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
                Class cls = Integer.TYPE;
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 53, new Class[]{cls, cls, byte[].class, byte[].class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeByteArray(bArr2);
                    if (!this.b.transact(17, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().updateMe(i, i2, bArr, bArr2);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse updateResult(String str, int i, int i2, byte[] bArr, byte[] bArr2, String str2, int i3, String str3) throws Throwable {
                Object[] objArr = {str, new Integer(i), new Integer(i2), bArr, bArr2, str2, new Integer(i3), str3};
                ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
                Class cls = Integer.TYPE;
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 59, new Class[]{String.class, cls, cls, byte[].class, byte[].class, String.class, cls, String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeByteArray(bArr2);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeInt(i3);
                    parcelObtain.writeString(str3);
                    try {
                        if (!this.b.transact(23, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                            MiGamMessageResponse miGamMessageResponseUpdateResult = Stub.getDefaultImpl().updateResult(str, i, i2, bArr, bArr2, str2, i3, str3);
                            parcelObtain2.recycle();
                            parcelObtain.recycle();
                            return miGamMessageResponseUpdateResult;
                        }
                        parcelObtain2.readException();
                        MiGamMessageResponse miGamMessageResponseCreateFromParcel = parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        return miGamMessageResponseCreateFromParcel;
                    } catch (Throwable th) {
                        th = th;
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse updateResults(ScoresEntry[] scoresEntryArr, int i, byte[] bArr, byte[] bArr2, String str, int i2, String str2) throws Throwable {
                Object[] objArr = {scoresEntryArr, new Integer(i), bArr, bArr2, str, new Integer(i2), str2};
                ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
                Class cls = Integer.TYPE;
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 60, new Class[]{ScoresEntry[].class, cls, byte[].class, byte[].class, String.class, cls, String.class}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeTypedArray(scoresEntryArr, 0);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeByteArray(bArr2);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeString(str2);
                } catch (Throwable th) {
                    th = th;
                }
                try {
                    if (!this.b.transact(24, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        MiGamMessageResponse miGamMessageResponseUpdateResults = Stub.getDefaultImpl().updateResults(scoresEntryArr, i, bArr, bArr2, str, i2, str2);
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                        return miGamMessageResponseUpdateResults;
                    }
                    parcelObtain2.readException();
                    MiGamMessageResponse miGamMessageResponseCreateFromParcel = parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    return miGamMessageResponseCreateFromParcel;
                } catch (Throwable th2) {
                    th = th2;
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    throw th;
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public MiGamMessageResponse useHeart(int i, boolean z) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 58, new Class[]{Integer.TYPE, Boolean.TYPE}, MiGamMessageResponse.class);
                if (patchProxyResultProxy.isSupported) {
                    return (MiGamMessageResponse) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(z ? 1 : 0);
                    if (!this.b.transact(22, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().useHeart(i, z);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0 ? MiGamMessageResponse.CREATOR.createFromParcel(parcelObtain2) : null;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IGameCenterSDK
            public String userAntiInfo() throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 100, new Class[0], String.class);
                if (patchProxyResultProxy.isSupported) {
                    return (String) patchProxyResultProxy.result;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    if (!this.b.transact(64, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().userAntiInfo();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, DESCRIPTOR);
        }

        public static IGameCenterSDK asInterface(IBinder iBinder) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{iBinder}, null, changeQuickRedirect, true, 34, new Class[]{IBinder.class}, IGameCenterSDK.class);
            if (patchProxyResultProxy.isSupported) {
                return (IGameCenterSDK) patchProxyResultProxy.result;
            }
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IGameCenterSDK)) ? new Proxy(iBinder) : (IGameCenterSDK) iInterfaceQueryLocalInterface;
        }

        public static IGameCenterSDK getDefaultImpl() {
            return Proxy.a;
        }

        public static boolean setDefaultImpl(IGameCenterSDK iGameCenterSDK) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{iGameCenterSDK}, null, changeQuickRedirect, true, 36, new Class[]{IGameCenterSDK.class}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (Proxy.a != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (iGameCenterSDK == null) {
                return false;
            }
            Proxy.a = iGameCenterSDK;
            return true;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            Object[] objArr = {new Integer(i), parcel, parcel2, new Integer(i2)};
            ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
            Class cls = Integer.TYPE;
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 35, new Class[]{cls, Parcel.class, Parcel.class, cls}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (i == 1598968902) {
                parcel2.writeString(DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    parcel.enforceInterface(DESCRIPTOR);
                    boolean zConnService = ConnService(parcel.readInt() != 0 ? MiAppInfo.CREATOR.createFromParcel(parcel) : null, parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(zConnService ? 1 : 0);
                    return true;
                case 2:
                    parcel.enforceInterface(DESCRIPTOR);
                    LoginResult loginResultMiLogin = miLogin(parcel.readString(), parcel.readString(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (loginResultMiLogin != null) {
                        parcel2.writeInt(1);
                        loginResultMiLogin.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 3:
                    parcel.enforceInterface(DESCRIPTOR);
                    miLogout(parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 4:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iMiUniPayOffline = miUniPayOffline(parcel.readInt() != 0 ? MiBuyInfoOffline.CREATOR.createFromParcel(parcel) : null, parcel.readString(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null, parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(iMiUniPayOffline);
                    return true;
                case 5:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iMiUniPayOnline = miUniPayOnline(parcel.readInt() != 0 ? MiBuyInfoOnline.CREATOR.createFromParcel(parcel) : null, parcel.readString(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null, parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(iMiUniPayOnline);
                    return true;
                case 6:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iMiCardPay = miCardPay(parcel.readInt() != 0 ? CardBuyInfo.CREATOR.createFromParcel(parcel) : null, parcel.readString(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    parcel2.writeInt(iMiCardPay);
                    return true;
                case 7:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiAccountInfo miAccountInfoMiGetAccountInfo = miGetAccountInfo(parcel.readString());
                    parcel2.writeNoException();
                    if (miAccountInfoMiGetAccountInfo != null) {
                        parcel2.writeInt(1);
                        miAccountInfoMiGetAccountInfo.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 8:
                    parcel.enforceInterface(DESCRIPTOR);
                    registCallback(IServiceCallback.Stub.asInterface(parcel.readStrongBinder()), parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 9:
                    parcel.enforceInterface(DESCRIPTOR);
                    unregistCallBack(IServiceCallback.Stub.asInterface(parcel.readStrongBinder()), parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 10:
                    parcel.enforceInterface(DESCRIPTOR);
                    openAppReport(parcel.readInt() != 0 ? MiAppInfo.CREATOR.createFromParcel(parcel) : null, parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 11:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iMiWindow = miWindow();
                    parcel2.writeNoException();
                    parcel2.writeInt(iMiWindow);
                    return true;
                case 12:
                    parcel.enforceInterface(DESCRIPTOR);
                    RemoteViews remoteViews = getRemoteViews(parcel.readString());
                    parcel2.writeNoException();
                    if (remoteViews != null) {
                        parcel2.writeInt(1);
                        remoteViews.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 13:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iMiUniPay = miUniPay(parcel.readInt() != 0 ? MiBuyInfo.CREATOR.createFromParcel(parcel) : null, parcel.readString(), parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(iMiUniPay);
                    return true;
                case 14:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseLoadGameInfo = loadGameInfo();
                    parcel2.writeNoException();
                    if (miGamMessageResponseLoadGameInfo != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseLoadGameInfo.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 15:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseLoadGameMe = loadGameMe();
                    parcel2.writeNoException();
                    if (miGamMessageResponseLoadGameMe != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseLoadGameMe.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 16:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseLoadGameFriends = loadGameFriends();
                    parcel2.writeNoException();
                    if (miGamMessageResponseLoadGameFriends != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseLoadGameFriends.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 17:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseUpdateMe = updateMe(parcel.readInt(), parcel.readInt(), parcel.createByteArray(), parcel.createByteArray());
                    parcel2.writeNoException();
                    if (miGamMessageResponseUpdateMe != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseUpdateMe.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 18:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseSendGameMessage = sendGameMessage(parcel.readString(), parcel.readInt() != 0, parcel.readString(), parcel.readString(), parcel.readInt(), parcel.createByteArray(), (GamMetaInfo[]) parcel.createTypedArray(GamMetaInfo.CREATOR));
                    parcel2.writeNoException();
                    if (miGamMessageResponseSendGameMessage != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseSendGameMessage.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 19:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseLoadGameMessage = loadGameMessage();
                    parcel2.writeNoException();
                    if (miGamMessageResponseLoadGameMessage != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseLoadGameMessage.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 20:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseAcceptMessage = acceptMessage(parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseAcceptMessage != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseAcceptMessage.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 21:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseAcceptAllMessage = acceptAllMessage();
                    parcel2.writeNoException();
                    if (miGamMessageResponseAcceptAllMessage != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseAcceptAllMessage.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 22:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseUseHeart = useHeart(parcel.readInt(), parcel.readInt() != 0);
                    parcel2.writeNoException();
                    if (miGamMessageResponseUseHeart != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseUseHeart.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 23:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseUpdateResult = updateResult(parcel.readString(), parcel.readInt(), parcel.readInt(), parcel.createByteArray(), parcel.createByteArray(), parcel.readString(), parcel.readInt(), parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseUpdateResult != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseUpdateResult.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 24:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseUpdateResults = updateResults((ScoresEntry[]) parcel.createTypedArray(ScoresEntry.CREATOR), parcel.readInt(), parcel.createByteArray(), parcel.createByteArray(), parcel.readString(), parcel.readInt(), parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseUpdateResults != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseUpdateResults.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 25:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseLoadLeaderBoard = loadLeaderBoard(parcel.readString(), parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    if (miGamMessageResponseLoadLeaderBoard != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseLoadLeaderBoard.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 26:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseMessageBlock = messageBlock(parcel.readInt() != 0);
                    parcel2.writeNoException();
                    if (miGamMessageResponseMessageBlock != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseMessageBlock.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 27:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseSendInviteMessage = sendInviteMessage(parcel.readString(), parcel.readInt() != 0, parcel.readString(), (GamMetaInfo[]) parcel.createTypedArray(GamMetaInfo.CREATOR), parcel.readInt() != 0 ? MiliaoInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (miGamMessageResponseSendInviteMessage != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseSendInviteMessage.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 28:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseDeleteMe = deleteMe();
                    parcel2.writeNoException();
                    if (miGamMessageResponseDeleteMe != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseDeleteMe.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 29:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseLoadLotteryPrize = loadLotteryPrize();
                    parcel2.writeNoException();
                    if (miGamMessageResponseLoadLotteryPrize != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseLoadLotteryPrize.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 30:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseShareToMiliao = shareToMiliao(parcel.readInt() != 0 ? MiliaoInfo.CREATOR.createFromParcel(parcel) : null, parcel.readString(), parcel.readString(), parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseShareToMiliao != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseShareToMiliao.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 31:
                    parcel.enforceInterface(DESCRIPTOR);
                    sendLogToService(parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 32:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseSyncResult = syncResult(parcel.readString(), parcel.readInt(), parcel.readInt(), parcel.createByteArray(), parcel.createByteArray());
                    parcel2.writeNoException();
                    if (miGamMessageResponseSyncResult != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseSyncResult.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 33:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseSyncResults = syncResults((ScoresEntry[]) parcel.createTypedArray(ScoresEntry.CREATOR), parcel.readInt(), parcel.createByteArray(), parcel.createByteArray());
                    parcel2.writeNoException();
                    if (miGamMessageResponseSyncResults != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseSyncResults.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 34:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseShareToMiliaoForLargeImg = shareToMiliaoForLargeImg(parcel.readString(), parcel.readString(), parcel.readInt() != 0 ? MiliaoInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (miGamMessageResponseShareToMiliaoForLargeImg != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseShareToMiliaoForLargeImg.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 35:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseSendInviteMessageNew = sendInviteMessageNew(parcel.readString(), parcel.readString(), parcel.readString(), parcel.readInt() != 0 ? MiliaoInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (miGamMessageResponseSendInviteMessageNew != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseSendInviteMessageNew.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 36:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseCheckMiTalkStatus = checkMiTalkStatus();
                    parcel2.writeNoException();
                    if (miGamMessageResponseCheckMiTalkStatus != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseCheckMiTalkStatus.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 37:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseJoinUnion = joinUnion(parcel.readString(), parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseJoinUnion != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseJoinUnion.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 38:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseCheckJoinedUnion = checkJoinedUnion(parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseCheckJoinedUnion != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseCheckJoinedUnion.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 39:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseSubscribeVip = subscribeVip(parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseSubscribeVip != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseSubscribeVip.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 40:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseCheckVipIsScubscribed = checkVipIsScubscribed(parcel.readString());
                    parcel2.writeNoException();
                    if (miGamMessageResponseCheckVipIsScubscribed != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseCheckVipIsScubscribed.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 41:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseSendTextMsgToFriend = sendTextMsgToFriend();
                    parcel2.writeNoException();
                    if (miGamMessageResponseSendTextMsgToFriend != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseSendTextMsgToFriend.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 42:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse unionList = getUnionList();
                    parcel2.writeNoException();
                    if (unionList != null) {
                        parcel2.writeInt(1);
                        unionList.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 43:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse vipList = getVipList();
                    parcel2.writeNoException();
                    if (vipList != null) {
                        parcel2.writeInt(1);
                        vipList.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 44:
                    parcel.enforceInterface(DESCRIPTOR);
                    openMiTalkUpdateSite();
                    parcel2.writeNoException();
                    return true;
                case 45:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiGamMessageResponse miGamMessageResponseShareToMiTalkForImgAndUrl = shareToMiTalkForImgAndUrl(parcel.readString(), parcel.readString(), parcel.readString(), parcel.readString(), parcel.readInt() != 0 ? MiliaoInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (miGamMessageResponseShareToMiTalkForImgAndUrl != null) {
                        parcel2.writeInt(1);
                        miGamMessageResponseShareToMiTalkForImgAndUrl.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 46:
                    parcel.enforceInterface(DESCRIPTOR);
                    openAppReportForInit(parcel.readInt() != 0 ? MiAppInfo.CREATOR.createFromParcel(parcel) : null, parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 47:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iAppExit = appExit();
                    parcel2.writeNoException();
                    parcel2.writeInt(iAppExit);
                    return true;
                case 48:
                    parcel.enforceInterface(DESCRIPTOR);
                    Bundle bundleIsMiAccountLogin = isMiAccountLogin();
                    parcel2.writeNoException();
                    if (bundleIsMiAccountLogin != null) {
                        parcel2.writeInt(1);
                        bundleIsMiAccountLogin.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 49:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iConnServiceNew = ConnServiceNew(parcel.readInt() != 0 ? MiAppInfo.CREATOR.createFromParcel(parcel) : null, parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(iConnServiceNew);
                    return true;
                case 50:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iMiPayForWX = miPayForWX(parcel.readInt() != 0 ? MiBuyInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    parcel2.writeInt(iMiPayForWX);
                    return true;
                case 51:
                    parcel.enforceInterface(DESCRIPTOR);
                    boolean zCanPayForWX = canPayForWX(parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    parcel2.writeInt(zCanPayForWX ? 1 : 0);
                    return true;
                case 52:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iAuthAccount = authAccount(parcel.readInt() != 0);
                    parcel2.writeNoException();
                    parcel2.writeInt(iAuthAccount);
                    return true;
                case 53:
                    parcel.enforceInterface(DESCRIPTOR);
                    String deviceID = getDeviceID();
                    parcel2.writeNoException();
                    parcel2.writeString(deviceID);
                    return true;
                case TRANSACTION_exchangeInfo /* 54 */:
                    parcel.enforceInterface(DESCRIPTOR);
                    ServiceInfo serviceInfoExchangeInfo = exchangeInfo(parcel.readInt() != 0 ? SdkJarInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (serviceInfoExchangeInfo != null) {
                        parcel2.writeInt(1);
                        serviceInfoExchangeInfo.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 55:
                    parcel.enforceInterface(DESCRIPTOR);
                    lifecycleCallback(parcel.readInt() != 0 ? LifecycleInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    return true;
                case 56:
                    parcel.enforceInterface(DESCRIPTOR);
                    String fuid = getFuid(parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeString(fuid);
                    return true;
                case 57:
                    parcel.enforceInterface(DESCRIPTOR);
                    MilinkAccountProps milinkProps = getMilinkProps(parcel.readString());
                    parcel2.writeNoException();
                    if (milinkProps != null) {
                        parcel2.writeInt(1);
                        milinkProps.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 58:
                    parcel.enforceInterface(DESCRIPTOR);
                    disableAnti(parcel.readString(), parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 59:
                    parcel.enforceInterface(DESCRIPTOR);
                    int floatWindowShow = setFloatWindowShow(parcel.readString(), parcel.readString(), parcel.readInt() != 0);
                    parcel2.writeNoException();
                    parcel2.writeInt(floatWindowShow);
                    return true;
                case 60:
                    parcel.enforceInterface(DESCRIPTOR);
                    ErrorInfo lastConnectError = getLastConnectError(parcel.readString());
                    parcel2.writeNoException();
                    if (lastConnectError != null) {
                        parcel2.writeInt(1);
                        lastConnectError.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 61:
                    parcel.enforceInterface(DESCRIPTOR);
                    disableHeartBeatReport(parcel.readString(), parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 62:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiAdcError miAdcErrorAdcPay = adcPay(parcel.readInt() != 0 ? MiBuyInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (miAdcErrorAdcPay != null) {
                        parcel2.writeInt(1);
                        miAdcErrorAdcPay.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 63:
                    parcel.enforceInterface(DESCRIPTOR);
                    LoginResult loginResultIaaLogin = iaaLogin(parcel.readString());
                    parcel2.writeNoException();
                    if (loginResultIaaLogin != null) {
                        parcel2.writeInt(1);
                        loginResultIaaLogin.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 64:
                    parcel.enforceInterface(DESCRIPTOR);
                    String strUserAntiInfo = userAntiInfo();
                    parcel2.writeNoException();
                    parcel2.writeString(strUserAntiInfo);
                    return true;
                case 65:
                    parcel.enforceInterface(DESCRIPTOR);
                    foregroundChange(parcel.readString(), parcel.readString(), parcel.readInt() != 0, parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 66:
                    parcel.enforceInterface(DESCRIPTOR);
                    MiPaySDKError miPaySDKErrorInAppPay = inAppPay(parcel.readInt() != 0 ? MiAppInfo.CREATOR.createFromParcel(parcel) : null, parcel.readInt() != 0 ? MiBuyInfo.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    if (miPaySDKErrorInAppPay != null) {
                        parcel2.writeInt(1);
                        miPaySDKErrorInAppPay.writeToParcel(parcel2, 1);
                    } else {
                        parcel2.writeInt(0);
                    }
                    return true;
                case 67:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iInitForIap = initForIap(parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(iInitForIap);
                    return true;
                case 68:
                    parcel.enforceInterface(DESCRIPTOR);
                    String strMiUniLogin = miUniLogin(parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeString(strMiUniLogin);
                    return true;
                case 69:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iMiUniPayV2 = miUniPayV2(parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(iMiUniPayV2);
                    return true;
                case 70:
                    parcel.enforceInterface(DESCRIPTOR);
                    onAppExit();
                    parcel2.writeNoException();
                    return true;
                case 71:
                    parcel.enforceInterface(DESCRIPTOR);
                    int iFaceDetect = faceDetect();
                    parcel2.writeNoException();
                    parcel2.writeInt(iFaceDetect);
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }
    }

    boolean ConnService(MiAppInfo miAppInfo, String str) throws RemoteException;

    int ConnServiceNew(MiAppInfo miAppInfo, String str) throws RemoteException;

    MiGamMessageResponse acceptAllMessage() throws RemoteException;

    MiGamMessageResponse acceptMessage(String str) throws RemoteException;

    MiAdcError adcPay(MiBuyInfo miBuyInfo) throws RemoteException;

    int appExit() throws RemoteException;

    int authAccount(boolean z) throws RemoteException;

    boolean canPayForWX(Bundle bundle) throws RemoteException;

    MiGamMessageResponse checkJoinedUnion(String str) throws RemoteException;

    MiGamMessageResponse checkMiTalkStatus() throws RemoteException;

    MiGamMessageResponse checkVipIsScubscribed(String str) throws RemoteException;

    MiGamMessageResponse deleteMe() throws RemoteException;

    void disableAnti(String str, boolean z) throws RemoteException;

    void disableHeartBeatReport(String str, boolean z) throws RemoteException;

    ServiceInfo exchangeInfo(SdkJarInfo sdkJarInfo) throws RemoteException;

    int faceDetect() throws RemoteException;

    void foregroundChange(String str, String str2, boolean z, boolean z2) throws RemoteException;

    String getDeviceID() throws RemoteException;

    String getFuid(String str) throws RemoteException;

    ErrorInfo getLastConnectError(String str) throws RemoteException;

    MilinkAccountProps getMilinkProps(String str) throws RemoteException;

    RemoteViews getRemoteViews(String str) throws RemoteException;

    MiGamMessageResponse getUnionList() throws RemoteException;

    MiGamMessageResponse getVipList() throws RemoteException;

    LoginResult iaaLogin(String str) throws RemoteException;

    MiPaySDKError inAppPay(MiAppInfo miAppInfo, MiBuyInfo miBuyInfo) throws RemoteException;

    int initForIap(String str) throws RemoteException;

    Bundle isMiAccountLogin() throws RemoteException;

    MiGamMessageResponse joinUnion(String str, String str2) throws RemoteException;

    void lifecycleCallback(LifecycleInfo lifecycleInfo) throws RemoteException;

    MiGamMessageResponse loadGameFriends() throws RemoteException;

    MiGamMessageResponse loadGameInfo() throws RemoteException;

    MiGamMessageResponse loadGameMe() throws RemoteException;

    MiGamMessageResponse loadGameMessage() throws RemoteException;

    MiGamMessageResponse loadLeaderBoard(String str, int i, int i2) throws RemoteException;

    MiGamMessageResponse loadLotteryPrize() throws RemoteException;

    MiGamMessageResponse messageBlock(boolean z) throws RemoteException;

    int miCardPay(CardBuyInfo cardBuyInfo, String str, Bundle bundle) throws RemoteException;

    MiAccountInfo miGetAccountInfo(String str) throws RemoteException;

    LoginResult miLogin(String str, String str2, Bundle bundle) throws RemoteException;

    void miLogout(String str) throws RemoteException;

    int miPayForWX(MiBuyInfo miBuyInfo) throws RemoteException;

    String miUniLogin(String str) throws RemoteException;

    int miUniPay(MiBuyInfo miBuyInfo, String str, String str2) throws RemoteException;

    int miUniPayOffline(MiBuyInfoOffline miBuyInfoOffline, String str, Bundle bundle, String str2) throws RemoteException;

    int miUniPayOnline(MiBuyInfoOnline miBuyInfoOnline, String str, Bundle bundle, String str2) throws RemoteException;

    int miUniPayV2(String str) throws RemoteException;

    int miWindow() throws RemoteException;

    void onAppExit() throws RemoteException;

    void openAppReport(MiAppInfo miAppInfo, String str) throws RemoteException;

    void openAppReportForInit(MiAppInfo miAppInfo, String str) throws RemoteException;

    void openMiTalkUpdateSite() throws RemoteException;

    void registCallback(IServiceCallback iServiceCallback, String str) throws RemoteException;

    MiGamMessageResponse sendGameMessage(String str, boolean z, String str2, String str3, int i, byte[] bArr, GamMetaInfo[] gamMetaInfoArr) throws RemoteException;

    MiGamMessageResponse sendInviteMessage(String str, boolean z, String str2, GamMetaInfo[] gamMetaInfoArr, MiliaoInfo miliaoInfo) throws RemoteException;

    MiGamMessageResponse sendInviteMessageNew(String str, String str2, String str3, MiliaoInfo miliaoInfo) throws RemoteException;

    void sendLogToService(String str) throws RemoteException;

    MiGamMessageResponse sendTextMsgToFriend() throws RemoteException;

    int setFloatWindowShow(String str, String str2, boolean z) throws RemoteException;

    MiGamMessageResponse shareToMiTalkForImgAndUrl(String str, String str2, String str3, String str4, MiliaoInfo miliaoInfo) throws RemoteException;

    MiGamMessageResponse shareToMiliao(MiliaoInfo miliaoInfo, String str, String str2, String str3) throws RemoteException;

    MiGamMessageResponse shareToMiliaoForLargeImg(String str, String str2, MiliaoInfo miliaoInfo) throws RemoteException;

    MiGamMessageResponse subscribeVip(String str) throws RemoteException;

    MiGamMessageResponse syncResult(String str, int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException;

    MiGamMessageResponse syncResults(ScoresEntry[] scoresEntryArr, int i, byte[] bArr, byte[] bArr2) throws RemoteException;

    void unregistCallBack(IServiceCallback iServiceCallback, String str) throws RemoteException;

    MiGamMessageResponse updateMe(int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException;

    MiGamMessageResponse updateResult(String str, int i, int i2, byte[] bArr, byte[] bArr2, String str2, int i3, String str3) throws RemoteException;

    MiGamMessageResponse updateResults(ScoresEntry[] scoresEntryArr, int i, byte[] bArr, byte[] bArr2, String str, int i2, String str2) throws RemoteException;

    MiGamMessageResponse useHeart(int i, boolean z) throws RemoteException;

    String userAntiInfo() throws RemoteException;
}
