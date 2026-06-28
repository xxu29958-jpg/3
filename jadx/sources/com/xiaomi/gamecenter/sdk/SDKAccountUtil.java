package com.xiaomi.gamecenter.sdk;

import android.app.Activity;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.RemoteException;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.account.MilinkAccountProps;
import com.xiaomi.gamecenter.sdk.anti.MiAntiConstants;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.entry.LoginResult;
import com.xiaomi.gamecenter.sdk.entry.LoginType;
import com.xiaomi.gamecenter.sdk.entry.MemInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.entry.SdkServiceUpgradeBean;
import com.xiaomi.gamecenter.sdk.entry.SdkServiceUpgradeConfig;
import com.xiaomi.gamecenter.sdk.entry.UserLevelAndVipInfo;
import com.xiaomi.gamecenter.sdk.entry.VipInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.MilinkAccount;
import com.xiaomi.gamecenter.sdk.milink.ReqForMemInfo;
import com.xiaomi.gamecenter.sdk.milink.ReqForVipInfo;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.protocol.MessageVerifyAntiState;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.OSUtils;
import com.xiaomi.gamecenter.sdk.utils.SocketTouch;
import java.lang.ref.WeakReference;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class SDKAccountUtil {
    public static String a;
    private static volatile SDKAccountUtil b;
    private static SdkServiceUpgradeBean c;
    public static ChangeQuickRedirect changeQuickRedirect;
    private boolean d = false;

    public class ServiceLoginRunnable implements Runnable {
        public static ChangeQuickRedirect changeQuickRedirect;
        private final WeakReference<Activity> b;
        private final LoginType c;
        private final String d;
        private final long e;

        public ServiceLoginRunnable(Activity activity, LoginType loginType, String str, long j) {
            this.b = new WeakReference<>(activity);
            this.c = loginType;
            this.d = str;
            this.e = j;
        }

        @Override // java.lang.Runnable
        public void run() {
            OneTrackNumBean.Builder builder;
            int i;
            OneTrackNumBean.Builder builderExStack;
            LoginResult loginResultMiLogin;
            final MiAccountInfo account;
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 296, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            if (this.b.get() == null) {
                Logger.e(Logger.DEF_TAG, "MiAccountLogin fail by activity is null");
                MiCommplatform.finishLoginProcess(-102, null);
                return;
            }
            try {
                MiCommplatform miCommplatform = MiCommplatform.getInstance();
                miCommplatform.lastLoginStep = 8;
                Logger.d(Logger.DEF_TAG, "start_login_by_service");
                long jCurrentTimeMillis = System.currentTimeMillis();
                MiCommplatform.IS_LOGGED_IN = false;
                OSUtils.ROM romA = OSUtils.a();
                if (!"MIUI".equalsIgnoreCase(romA.name()) && !"ColorOS".equalsIgnoreCase(romA.name()) && !SDKConnection.a(this.b.get())) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ge).build());
                }
                miCommplatform.lastLoginStep = 9;
                if (SDKConnection.c() != 0) {
                    long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
                    Logger.i(Logger.DEF_TAG, "MiAccountLogin_fail_cause_of_checkAndConnect connectTimeCost=" + jCurrentTimeMillis2);
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fY).extra(String.valueOf(jCurrentTimeMillis2)).build());
                    MiCommplatform.finishLoginProcess(-102, null);
                    MiFloatManager.getInstance().k();
                    return;
                }
                miCommplatform.lastLoginStep = 10;
                long jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis;
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dn).extra(String.valueOf(jCurrentTimeMillis3)).build());
                Logger.i(Logger.DEF_TAG, "connect is ok connectTimeCost=" + jCurrentTimeMillis3);
                Bundle bundle = new Bundle();
                bundle.putString("loginType", this.c.toString());
                if (!TextUtils.isEmpty(this.d)) {
                    bundle.putString("accountType", this.d);
                }
                bundle.putString("sdkVersion", BuildConfig.m);
                bundle.putLong("startTime", jCurrentTimeMillis);
                synchronized (MiCommplatform.serviceLock) {
                    miCommplatform.lastLoginStep = 11;
                    Logger.d(MiCommplatform.TAG, "start_miLogin");
                    loginResultMiLogin = SDKConnection.e().miLogin(miCommplatform.getVersion(), null, bundle);
                    Logger.d(MiCommplatform.TAG, "end_miLogin");
                    miCommplatform.lastLoginStep = 12;
                    if (loginResultMiLogin == null || loginResultMiLogin.getErrcode() == -116) {
                        account = null;
                    } else {
                        account = loginResultMiLogin.getAccount();
                        if (account != null) {
                            miCommplatform.getMiAppInfo().setAccount(account);
                        }
                    }
                }
                Logger.i("MiAccountLogin_LoginResult:" + loginResultMiLogin);
                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a(loginResultMiLogin);
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.f0do).build());
                if (loginResultMiLogin == null) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gd).build());
                    MiCommplatform.finishLoginProcess(-102, null);
                } else {
                    if (loginResultMiLogin.getErrcode() != -18008) {
                        if (loginResultMiLogin.getErrcode() == 0) {
                            String fuidFromService = miCommplatform.getFuidFromService();
                            com.xiaomi.gamecenter.sdk.anti.a.a().b();
                            DataCollectFactory.updateFuid(fuidFromService);
                            if (TextUtils.isEmpty(fuidFromService)) {
                                GeneralStatInfo.a(0L);
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(20).step(SDKAccountUtil.a(loginResultMiLogin)).fuid(fuidFromService).extra(String.valueOf(System.currentTimeMillis() - this.e)).build());
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.es).step(SDKAccountUtil.a(loginResultMiLogin)).fuid(fuidFromService).build());
                            } else {
                                try {
                                    GeneralStatInfo.a(Long.parseLong(fuidFromService));
                                } catch (Exception unused) {
                                    GeneralStatInfo.a(0L);
                                }
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(20).step(SDKAccountUtil.a(loginResultMiLogin)).fuid(fuidFromService).extra(String.valueOf(System.currentTimeMillis() - this.e)).build());
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.es).step(SDKAccountUtil.a(loginResultMiLogin)).fuid(fuidFromService).build());
                            }
                        } else {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ga).build());
                            MiFloatManager.getInstance().k();
                        }
                        if (loginResultMiLogin.getErrcode() == -116) {
                            StringBuilder sb = new StringBuilder(com.xiaomi.onetrack.g.a.d);
                            sb.append(loginResultMiLogin.getErrcode());
                            sb.append("platform_account_is_null:");
                            sb.append(miCommplatform.getMiAccountInfo() == null);
                            Logger.i("MIO-LoginInfo", sb.toString());
                            MiCommplatform.finishLoginProcess(loginResultMiLogin.getErrcode(), miCommplatform.getMiAccountInfo());
                            return;
                        }
                        if (account != null) {
                            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a((UserLevelAndVipInfo) null);
                            MilinkAccountProps milinkAccountProps = miCommplatform.getMilinkAccountProps();
                            if (milinkAccountProps != null) {
                                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a(milinkAccountProps);
                            }
                            HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.SDKAccountUtil.ServiceLoginRunnable.1
                                public static ChangeQuickRedirect changeQuickRedirect;

                                @Override // java.lang.Runnable
                                public void run() {
                                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 297, new Class[0], Void.TYPE).isSupported) {
                                        return;
                                    }
                                    SDKAccountUtil.b();
                                    SDKAccountUtil.a(account);
                                }
                            });
                            SDKAccountUtil.c();
                            MiCommplatform.IS_LOGGED_IN = true;
                            MiFloatManager.getInstance().l();
                        }
                        StringBuilder sb2 = new StringBuilder(com.xiaomi.onetrack.g.a.d);
                        sb2.append(loginResultMiLogin.getErrcode());
                        sb2.append("account_is_null:");
                        sb2.append(loginResultMiLogin.getAccount() == null);
                        Logger.i("MIO-LoginInfo", sb2.toString());
                        MiCommplatform.finishLoginProcess(loginResultMiLogin.getErrcode(), loginResultMiLogin.getAccount());
                        return;
                    }
                    miCommplatform.sendToastMsg();
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fZ).build());
                    MiCommplatform.finishLoginProcess(-102, null);
                }
                MiFloatManager.getInstance().k();
            } catch (Exception e) {
                Logger.e(Logger.DEF_TAG, "login_by_service_fail_cause_of:" + Logger.getStackTraceString(e));
                if (e instanceof DeadObjectException) {
                    builderExStack = new OneTrackNumBean.Builder().num(SDefine.fI);
                } else {
                    if (e instanceof RemoteException) {
                        builder = new OneTrackNumBean.Builder();
                        i = SDefine.fJ;
                    } else {
                        builder = new OneTrackNumBean.Builder();
                        i = SDefine.fK;
                    }
                    builderExStack = builder.num(i).exStack(Logger.getStackTraceString(e));
                }
                DataCollectFactory.trackNum(builderExStack.build());
                if (!MiCommplatform.isSdkServiceExist(MiCommplatform.getApplicationContext())) {
                    try {
                        if (this.b.get() == null) {
                            Logger.e("activityWeakReference is null");
                            return;
                        }
                        while (!this.b.get().hasWindowFocus()) {
                            try {
                                Thread.sleep(500L);
                            } catch (InterruptedException unused2) {
                            }
                        }
                        if (MiCommplatform.isSdkServiceExist(MiCommplatform.getApplicationContext())) {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dm).build());
                            SDKAccountUtil.a(SDKAccountUtil.this, this.b.get(), this.c, this.d, System.currentTimeMillis());
                            return;
                        } else {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gc).build());
                            MiCommplatform.finishLoginProcess(-102, null);
                            MiFloatManager.getInstance().k();
                            return;
                        }
                    } catch (Exception unused3) {
                        MiCommplatform.finishLoginProcess(-102, null);
                        MiFloatManager.getInstance().k();
                    }
                }
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gb).exStack(Logger.getStackTraceString(e)).build());
                MiCommplatform.finishLoginProcess(-102, null);
                MiFloatManager.getInstance().k();
            }
        }
    }

    private SDKAccountUtil() {
    }

    public static SDKAccountUtil a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 269, new Class[0], SDKAccountUtil.class);
        if (patchProxyResultProxy.isSupported) {
            return (SDKAccountUtil) patchProxyResultProxy.result;
        }
        if (b == null) {
            synchronized (SDKAccountUtil.class) {
                if (b == null) {
                    b = new SDKAccountUtil();
                }
            }
        }
        return b;
    }

    static /* synthetic */ String a(LoginResult loginResult) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{loginResult}, null, changeQuickRedirect, true, 283, new Class[]{LoginResult.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : b(loginResult);
    }

    private void a(final Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 272, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        if (this.d) {
            Logger.i(Logger.DEF_TAG, "单Jar登录命中退维策略");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.et).build());
            activity.runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.SDKAccountUtil$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    this.f$0.c(activity);
                }
            });
        } else {
            Logger.i(Logger.DEF_TAG, "单jar登录未开启退维策略");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eu).build());
            b(activity);
        }
    }

    static /* synthetic */ void a(SDKAccountUtil sDKAccountUtil, Activity activity) {
        if (PatchProxy.proxy(new Object[]{sDKAccountUtil, activity}, null, changeQuickRedirect, true, 285, new Class[]{SDKAccountUtil.class, Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        sDKAccountUtil.b(activity);
    }

    static /* synthetic */ void a(SDKAccountUtil sDKAccountUtil, Activity activity, LoginType loginType, String str, long j) {
        if (PatchProxy.proxy(new Object[]{sDKAccountUtil, activity, loginType, str, new Long(j)}, null, changeQuickRedirect, true, 284, new Class[]{SDKAccountUtil.class, Activity.class, LoginType.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        sDKAccountUtil.c(activity, loginType, str, j);
    }

    public static void a(MiAccountInfo miAccountInfo) {
        int iOptInt;
        boolean zOptBoolean;
        String strOptString;
        if (!PatchProxy.proxy(new Object[]{miAccountInfo}, null, changeQuickRedirect, true, 274, new Class[]{MiAccountInfo.class}, Void.TYPE).isSupported && Client.c(MiCommplatform.getApplicationContext()) < 7600000) {
            MilinkAccountProps milinkAccountPropsK = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().k();
            if (milinkAccountPropsK == null) {
                Logger.e("no milinkAccountProps found");
                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a((UserLevelAndVipInfo) null);
                return;
            }
            long jB = milinkAccountPropsK.b();
            if (jB <= 0) {
                Logger.e("no serviceToken found in service");
                return;
            }
            String strA = new MessageVerifyAntiState("login", MiCommplatform.appInfo.getAppId(), String.valueOf(jB), String.valueOf(miAccountInfo.getUid()), miAccountInfo.getSessionId()).a();
            Logger.d(strA);
            if (TextUtils.isEmpty(strA)) {
                iOptInt = -1;
                strOptString = "";
                zOptBoolean = false;
            } else {
                try {
                    JSONObject jSONObject = new JSONObject(strA);
                    iOptInt = jSONObject.optInt("errorCode");
                    zOptBoolean = jSONObject.optBoolean("isAdult");
                    strOptString = jSONObject.optString("pi");
                    Logger.e("verify errcode=====", String.valueOf(iOptInt));
                } catch (JSONException unused) {
                    return;
                }
            }
            if (iOptInt > 0) {
                String packageName = MiCommplatform.getApplicationContext().getPackageName();
                MiAntiSDK.a(new GameInfo(MiCommplatform.appInfo.getAppId(), packageName, iOptInt == 404, false));
                UserInfo userInfo = new UserInfo(String.valueOf(jB), String.valueOf(miAccountInfo.getUid()), miAccountInfo.getSessionId());
                userInfo.a(strOptString);
                if (zOptBoolean) {
                    userInfo.b(true);
                } else {
                    if (iOptInt != 407) {
                        if (iOptInt == 404 && MiAntiConstants.a) {
                            userInfo.a(true);
                        }
                        MiAntiSDK.a(packageName);
                    }
                    userInfo.b(false);
                }
                MiAntiSDK.a(userInfo);
                MiAntiSDK.a(packageName);
            }
        }
    }

    private static String b(LoginResult loginResult) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{loginResult}, null, changeQuickRedirect, true, 279, new Class[]{LoginResult.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : (loginResult == null || loginResult.getAccount() == null) ? "" : loginResult.getAccount().getUid();
    }

    public static void b() {
        String strC;
        long jB;
        String str;
        String str2;
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 273, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Logger.d("start refreshVipAndMember");
        try {
            boolean zB = MiCommplatform.getInstance().getAccountAdapter().b();
            if (zB) {
                MilinkAccountProps milinkAccountPropsK = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().k();
                if (milinkAccountPropsK == null) {
                    Logger.e("no milinkAccountProps found");
                    com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a((UserLevelAndVipInfo) null);
                    return;
                } else {
                    strC = milinkAccountPropsK.c();
                    jB = milinkAccountPropsK.b();
                }
            } else {
                MilinkAccount milinkAccountA = MilinkAccount.a(MiCommplatform.appInfo.getAppId());
                strC = milinkAccountA.d();
                jB = milinkAccountA.c();
            }
            VipInfo vipInfoA = ReqForVipInfo.a(jB, strC);
            if (vipInfoA != null) {
                str = "userLevelInfo:" + vipInfoA.toString();
            } else {
                str = "userLevelInfo is null";
            }
            Logger.i(str);
            MemInfo memInfoA = ReqForMemInfo.a(jB, strC);
            if (memInfoA != null) {
                str2 = "memInfo:" + memInfoA.toString();
            } else {
                str2 = "memInfo is null";
            }
            Logger.i(str2);
            Logger.e("end refreshVipAndMember request");
            if (jB != d()) {
                Logger.e("user changed, ignore");
            } else {
                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a(new UserLevelAndVipInfo(jB, zB, vipInfoA, memInfoA));
                com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().d();
            }
        } catch (Exception e) {
            Logger.e("refreshVipAndMember error " + e.getMessage());
        }
    }

    private void b(final Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 277, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d(Logger.DEF_TAG, "LocalOAuthLogin_Begin");
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dM).build());
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.SDKAccountUtil.3
            public static ChangeQuickRedirect changeQuickRedirect;

            /* JADX WARN: Removed duplicated region for block: B:36:0x019a  */
            /* JADX WARN: Removed duplicated region for block: B:37:0x01a1  */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public void run() {
                /*
                    Method dump skipped, instruction units count: 434
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.SDKAccountUtil.AnonymousClass3.run():void");
            }
        });
    }

    private void b(final Activity activity, final LoginType loginType, final String str, final long j) {
        if (PatchProxy.proxy(new Object[]{activity, loginType, str, new Long(j)}, this, changeQuickRedirect, false, 271, new Class[]{Activity.class, LoginType.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (!this.d || c == null || Client.c(activity) > c.getMinVersion()) {
            Logger.i(Logger.DEF_TAG, "service登录未命中退维策略");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eE).build());
            c(activity, loginType, str, j);
        } else {
            Logger.i(Logger.DEF_TAG, "service登录命中退维策略");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eD).build());
            activity.runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.SDKAccountUtil$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    this.f$0.d(activity, loginType, str, j);
                }
            });
        }
    }

    public static void c() {
        int i = 0;
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 275, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            int floatWindowShow = SDKConnection.b(true).setFloatWindowShow(MiCommplatform.appInfo.getAppId(), MiCommplatform.getInstance().getVersion(), com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.b);
            if (floatWindowShow != 0) {
                i = 2;
                if (floatWindowShow != 1 && floatWindowShow != 2 && floatWindowShow != 5) {
                    if (floatWindowShow == 3 || floatWindowShow == 4) {
                        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a = 1;
                        return;
                    }
                    return;
                }
            }
            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a = i;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(final Activity activity) throws Throwable {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 281, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a(activity, "fromJar", c.isJarForceUpdate(), c.getJarHintFrequency(), new HyUtils.a() { // from class: com.xiaomi.gamecenter.sdk.SDKAccountUtil.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void a() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 290, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiCommplatform.getInstance().lastLoginStep = 0;
                MiCommplatform.getInstance().miLogin(activity, null);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void b() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 291, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SDKAccountUtil.a(SDKAccountUtil.this, activity);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void c() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 292, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SDKAccountUtil.a(SDKAccountUtil.this, activity);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void d() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 293, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiCommplatform.finishLoginProcess(-102, null);
            }
        });
    }

    private void c(Activity activity, LoginType loginType, String str, long j) {
        if (PatchProxy.proxy(new Object[]{activity, loginType, str, new Long(j)}, this, changeQuickRedirect, false, 278, new Class[]{Activity.class, LoginType.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Logger.i(Logger.DEF_TAG, "MiAccountLogin_Begin");
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fH).build());
        HyUtils.a().submit(new ServiceLoginRunnable(activity, loginType, str, j));
    }

    public static long d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 276, new Class[0], Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        boolean zB = MiCommplatform.getInstance().getAccountAdapter().b();
        if (!zB) {
            return MilinkAccount.a(MiCommplatform.appInfo.getAppId()).c();
        }
        if (!zB) {
            return -1L;
        }
        MilinkAccountProps milinkAccountPropsK = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().k();
        if (milinkAccountPropsK != null) {
            return milinkAccountPropsK.b();
        }
        Logger.e("no milinkAccountProps found");
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a((UserLevelAndVipInfo) null);
        return -1L;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(final Activity activity, final LoginType loginType, final String str, final long j) throws Throwable {
        if (PatchProxy.proxy(new Object[]{activity, loginType, str, new Long(j)}, this, changeQuickRedirect, false, 282, new Class[]{Activity.class, LoginType.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a(activity, "fromService", c.isSdkForceUpdate(), c.getSdkHintFrequency(), new HyUtils.a() { // from class: com.xiaomi.gamecenter.sdk.SDKAccountUtil.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void a() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 286, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SDKAccountUtil.a(SDKAccountUtil.this, activity, loginType, str, j);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void b() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 287, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SDKAccountUtil.a(SDKAccountUtil.this, activity, loginType, str, j);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void c() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 288, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SDKAccountUtil.a(SDKAccountUtil.this, activity, loginType, str, j);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.a
            public void d() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 289, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiCommplatform.finishLoginProcess(-102, null);
            }
        });
    }

    public static Long e() {
        long jB;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 280, new Class[0], Long.class);
        if (patchProxyResultProxy.isSupported) {
            return (Long) patchProxyResultProxy.result;
        }
        Logger.e("start getCurrentAccountFuid");
        long j = -1;
        try {
            if (MiCommplatform.getInstance().getAccountAdapter().b()) {
                MilinkAccountProps milinkAccountPropsK = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().k();
                if (milinkAccountPropsK == null) {
                    Logger.e("no milinkAccountProps found");
                    return -1L;
                }
                jB = milinkAccountPropsK.b();
            } else {
                jB = MilinkAccount.a(MiCommplatform.appInfo.getAppId()).c();
            }
            j = jB;
        } catch (Exception e) {
            Logger.e("getCurrentAccountFuid error " + e.getMessage());
        }
        return Long.valueOf(j);
    }

    public void a(Activity activity, LoginType loginType, String str, long j) {
        if (PatchProxy.proxy(new Object[]{activity, loginType, str, new Long(j)}, this, changeQuickRedirect, false, 270, new Class[]{Activity.class, LoginType.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        a = SocketTouch.b();
        try {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(1).build());
        } catch (Exception unused) {
        }
        SdkAccountAdapter accountAdapter = MiCommplatform.getInstance().getAccountAdapter();
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().c();
        MiCommplatform.getInstance().getMiAppInfo().setAccount(null);
        SdkServiceUpgradeBean config = SdkServiceUpgradeConfig.getInstance().getConfig();
        c = config;
        if (config != null) {
            this.d = config.isForceUpdate();
        }
        if (accountAdapter.a()) {
            Logger.e("执行本地登录");
            MiCommplatform.getInstance().lastLoginStep = 6;
            a(activity);
        } else if (accountAdapter.b()) {
            Logger.e("执行游戏服务登录");
            MiCommplatform.getInstance().lastLoginStep = 7;
            b(activity, loginType, str, j);
        }
    }
}
