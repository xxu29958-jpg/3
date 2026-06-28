package com.xiaomi.gamecenter.sdk;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Process;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.ServiceClient;
import com.xiaomi.gamecenter.sdk.account.MilinkAccountProps;
import com.xiaomi.gamecenter.sdk.anti.AppAntiStateChangeListener;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.basetool.EmptyDeviceId;
import com.xiaomi.gamecenter.sdk.entry.AccountStatus;
import com.xiaomi.gamecenter.sdk.entry.Image;
import com.xiaomi.gamecenter.sdk.entry.LoginType;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfo;
import com.xiaomi.gamecenter.sdk.entry.MiReportOrder;
import com.xiaomi.gamecenter.sdk.entry.MiRoleInfo;
import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.jar.watcher.SDKActivityLifeCycleManager;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.LogConfig;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.log.d;
import com.xiaomi.gamecenter.sdk.milink.ReqReportOrder;
import com.xiaomi.gamecenter.sdk.notice.NoticeManager;
import com.xiaomi.gamecenter.sdk.notice.RequestListener;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.pay.PaySDK;
import com.xiaomi.gamecenter.sdk.pay.QueryOrderCallback;
import com.xiaomi.gamecenter.sdk.pay.QueryOrderStatusTask;
import com.xiaomi.gamecenter.sdk.pay.ReportCode;
import com.xiaomi.gamecenter.sdk.protocol.MessageFactory;
import com.xiaomi.gamecenter.sdk.protocol.ReqSdkInit;
import com.xiaomi.gamecenter.sdk.protocol.login.FaultInfo;
import com.xiaomi.gamecenter.sdk.protocol.login.MessageRequest_GetFaultNotice;
import com.xiaomi.gamecenter.sdk.protocol.result.NoticeConfig;
import com.xiaomi.gamecenter.sdk.protocol.result.SdkInitResult;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.Constants;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.role.RoleUploadManager;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackEventBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackManager;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.thread.AppExecutors;
import com.xiaomi.gamecenter.sdk.ui.BaseMiActivity;
import com.xiaomi.gamecenter.sdk.ui.ForceInterceptActivity;
import com.xiaomi.gamecenter.sdk.ui.UiUtils;
import com.xiaomi.gamecenter.sdk.ui.fault.ViewFaultNoticeActivity;
import com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager;
import com.xiaomi.gamecenter.sdk.ui.mifloat.message.MiMsgEntity;
import com.xiaomi.gamecenter.sdk.ui.mifloat.message.MiMsgManager;
import com.xiaomi.gamecenter.sdk.ui.mifloat.message.SDKMessageManager;
import com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils;
import com.xiaomi.gamecenter.sdk.utils.AsyncInitUtils;
import com.xiaomi.gamecenter.sdk.utils.BaseUtils;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.OSUtils;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import com.xiaomi.gamecenter.sdk.utils.RunEnvironmentCheck;
import com.xiaomi.gamecenter.sdk.utils.e;
import com.xiaomi.gamecenter.sdk.utils.g;
import com.xiaomi.gamecenter.sdk.utils.i;
import com.xiaomi.gamecenter.sdk.utils.j;
import com.xiaomi.gamecenter.sdk.verifyid.MessageVerifyId;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyActionType;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyID;
import com.xiaomi.onetrack.OneTrack;
import cz.msebera.android.httpclient.HttpStatus;
import java.io.File;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.UUID;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class MiCommplatform {
    private static final int APPID_ERROR = 4;
    private static final int EXIT_CHECK = 6;
    private static final int NO_NETWORK = 5;
    private static final int SERVICE_ERROR_APP_INFO_NULL = 2;
    private static final int SERVICE_ERROR_FAIL = 3;
    private static final int SERVICE_ERROR_NET_ERROR = 1;
    private static SdkAccountAdapter accountAdapter;
    public static MiAppInfo appInfo;
    public static ChangeQuickRedirect changeQuickRedirect;
    private static SdkInitResult.CrashNotice crashNotice;
    public static WeakReference<Activity> foregroundActivity;
    private static Context sApplication;
    private static volatile MiCommplatform sInstance;
    private static OnLoginProcessListener sOnLoginProcessListener;
    private com.xiaomi.gamecenter.sdk.jar.watcher.a lifeCycleCallback;
    public static final String TAG = Logger.DEF_TAG + ".MiCommplatform";
    public static final Object serviceLock = new Object();
    static boolean IS_LOGGED_IN = false;
    static boolean LOGIN_BY_JAR = false;
    private static boolean sCheckSDKElements = true;
    private static long sLastClickTime = 0;
    private static boolean sCheckApplicationTrace = true;
    public static Handler MainHandler = new Handler(Looper.getMainLooper()) { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.1
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // android.os.Handler
        public void dispatchMessage(Message message) {
            Context context;
            String str;
            if (PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 194, new Class[]{Message.class}, Void.TYPE).isSupported) {
                return;
            }
            switch (message.what) {
                case 1:
                    context = MiCommplatform.sApplication;
                    str = "网络错误，无法登录，请检查网络设置";
                    break;
                case 2:
                    context = MiCommplatform.sApplication;
                    str = "《游戏服务》连接失败，应用信息为空，请重试";
                    break;
                case 3:
                    context = MiCommplatform.sApplication;
                    str = "《游戏服务》连接失败，无法登录，请重试";
                    break;
                case 4:
                    Toast.makeText(MiCommplatform.sApplication, "APPID 错误初始化失败", 1).show();
                    throw new NullPointerException("APPID_ERROR APPID:" + message.obj);
                case 5:
                    context = MiCommplatform.sApplication;
                    str = "没有网络，操作失败，请检查网络设置";
                    break;
                case 6:
                    context = MiCommplatform.sApplication;
                    str = "再按一次将会退出";
                    break;
                default:
                    super.dispatchMessage(message);
                    return;
            }
            Toast.makeText(context, str, 1).show();
        }
    };
    public boolean mTouch = false;
    public volatile int lastLoginStep = -1;
    public long lastLoginTime = -1;
    private boolean mRepeatTouchReported = false;
    private boolean dispatchedAgreementResult = false;
    private CountDownLatch initLatch = new CountDownLatch(1);

    public class LoginRunnable implements Runnable {
        public static ChangeQuickRedirect changeQuickRedirect;
        private final WeakReference<Activity> b;
        private final String c;
        private final long d;

        public LoginRunnable(Activity activity, String str, long j) {
            Logger.e(MiCommplatform.TAG, "LoginRunnable init");
            this.b = new WeakReference<>(activity);
            this.c = str;
            this.d = j;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 238, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            Logger.e(MiCommplatform.TAG, "LoginRunnable run");
            MiCommplatform.this.lastLoginStep = 2;
            try {
                MiFloatManager.getInstance().k();
            } catch (Exception e) {
                Logger.e(MiCommplatform.TAG, "miLogin_dismissOverlay_fail_ex:" + Logger.getStackTraceString(e));
            }
            MiCommplatform.this.lastLoginStep = 3;
            if (MiCommplatform.this.initLatch.getCount() != 0) {
                while (!MiCommplatform.this.initLatch.await(100L, TimeUnit.MILLISECONDS)) {
                    try {
                        Thread.sleep(50L);
                    } catch (InterruptedException e2) {
                        Logger.e(MiCommplatform.TAG, "miLogin error:" + e2.getMessage());
                    }
                }
            }
            MiCommplatform.access$1100(this.b.get(), this.c, this.d);
        }
    }

    private MiCommplatform(Context context, MiAppInfo miAppInfo, OnInitProcessListener onInitProcessListener) {
        OnInitProcessListener onInitProcessListener2 = (OnInitProcessListener) i.a(onInitProcessListener);
        Logger.d("start init");
        sApplication = context.getApplicationContext();
        e.a().a(sApplication);
        initActivityLifeCycle();
        initServiceClient();
        b.a().a(getApplicationContext());
        d.a().a(context);
        accountAdapter = new SdkAccountAdapter(sApplication);
        MiAntiSDK.a(sApplication, BuildConfig.m, new AppAntiStateChangeListener.a() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.10
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.anti.AppAntiStateChangeListener.a
            public boolean a() {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.iW, new Class[0], Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                final boolean[] zArr = {false};
                final CountDownLatch countDownLatch = new CountDownLatch(1);
                VerifyID.a(MiCommplatform.getApplicationContext(), VerifyActionType.i, 404, new OnRealNameVerifyProcessListener() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.10.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                    public void closeProgress() {
                    }

                    @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                    public void onFailure() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.iY, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        countDownLatch.countDown();
                    }

                    @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                    public void onSuccess() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.iX, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        zArr[0] = true;
                        countDownLatch.countDown();
                    }
                });
                try {
                    countDownLatch.await();
                } catch (InterruptedException unused) {
                }
                return zArr[0];
            }
        });
        try {
            Image.init(sApplication);
        } catch (Throwable th) {
            Logger.e(TAG, "Image.init error:" + th.getMessage());
        }
        if (onInitProcessListener2 != null) {
            onInitProcessListener2.onMiSplashEnd();
            onInitProcessListener2.finishInitProcess(null, -1);
        }
        Logger.d("init end");
        Logger.e("checksdkvc", "sdk vc:SDK_MI_SP_3.4.7_12864,build time:20251030214516,commitidc0da35f8cd33162a988b8178aeea014ac117d2c1");
        if (acceptedAcceptUserPrivacy(context)) {
            onUserAgreed(context);
        }
    }

    @Deprecated
    static void Init(Context context, MiAppInfo miAppInfo, OnInitProcessListener onInitProcessListener) {
        synchronized (MiCommplatform.class) {
            if (sInstance == null) {
                sInstance = new MiCommplatform(context, miAppInfo, onInitProcessListener);
            } else {
                onInitProcessListener.onMiSplashEnd();
                onInitProcessListener.finishInitProcess(null, -1);
            }
        }
    }

    private boolean acceptedAcceptUserPrivacy(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, ResultCode.k, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : context.getSharedPreferences("mioauth_sp", 0).getBoolean("acceptedAcceptUserPrivacy", false);
    }

    static /* synthetic */ void access$1100(Activity activity, String str, long j) {
        if (PatchProxy.proxy(new Object[]{activity, str, new Long(j)}, null, changeQuickRedirect, true, ResultCode.H, new Class[]{Activity.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        loginInternal(activity, str, j);
    }

    static /* synthetic */ void access$1200(Activity activity, SdkInitResult.CrashNotice crashNotice2) {
        if (PatchProxy.proxy(new Object[]{activity, crashNotice2}, null, changeQuickRedirect, true, ResultCode.I, new Class[]{Activity.class, SdkInitResult.CrashNotice.class}, Void.TYPE).isSupported) {
            return;
        }
        startForceInterceptActivity(activity, crashNotice2);
    }

    static /* synthetic */ void access$200(Context context, Class cls, SdkInitResult.CrashNotice crashNotice2) {
        if (PatchProxy.proxy(new Object[]{context, cls, crashNotice2}, null, changeQuickRedirect, true, ResultCode.z, new Class[]{Context.class, Class.class, SdkInitResult.CrashNotice.class}, Void.TYPE).isSupported) {
            return;
        }
        bring2Front(context, cls, crashNotice2);
    }

    static /* synthetic */ void access$300(MiCommplatform miCommplatform) {
        if (PatchProxy.proxy(new Object[]{miCommplatform}, null, changeQuickRedirect, true, ResultCode.A, new Class[]{MiCommplatform.class}, Void.TYPE).isSupported) {
            return;
        }
        miCommplatform.checkSdkElements();
    }

    static /* synthetic */ void access$400(MiCommplatform miCommplatform) {
        if (PatchProxy.proxy(new Object[]{miCommplatform}, null, changeQuickRedirect, true, ResultCode.B, new Class[]{MiCommplatform.class}, Void.TYPE).isSupported) {
            return;
        }
        miCommplatform.initLoggerInfo();
    }

    static /* synthetic */ void access$500(MiCommplatform miCommplatform, Context context, MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{miCommplatform, context, miAppInfo}, null, changeQuickRedirect, true, ResultCode.C, new Class[]{MiCommplatform.class, Context.class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        miCommplatform.reqSdkInit(context, miAppInfo);
    }

    static /* synthetic */ void access$600() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, ResultCode.D, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        reportLive();
    }

    static /* synthetic */ void access$700(MiCommplatform miCommplatform, MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{miCommplatform, miAppInfo}, null, changeQuickRedirect, true, ResultCode.E, new Class[]{MiCommplatform.class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        miCommplatform.checkFaultNotice(miAppInfo);
    }

    static /* synthetic */ void access$800(MiCommplatform miCommplatform, Context context) {
        if (PatchProxy.proxy(new Object[]{miCommplatform, context}, null, changeQuickRedirect, true, ResultCode.F, new Class[]{MiCommplatform.class, Context.class}, Void.TYPE).isSupported) {
            return;
        }
        miCommplatform.initMessageListener(context);
    }

    static /* synthetic */ void access$900(MiCommplatform miCommplatform, Context context, MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{miCommplatform, context, miAppInfo}, null, changeQuickRedirect, true, ResultCode.G, new Class[]{MiCommplatform.class, Context.class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        miCommplatform.initAchievement(context, miAppInfo);
    }

    private boolean beforeLoginCheck(Activity activity) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 145, new Class[]{Activity.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        this.lastLoginStep = 0;
        this.lastLoginTime = System.currentTimeMillis();
        if (!this.dispatchedAgreementResult) {
            showUserAgreementDialog(activity);
            return false;
        }
        this.lastLoginStep = 1;
        if (g.b(activity)) {
            return true;
        }
        Logger.i(TAG, "network not enabled");
        try {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fs).build());
        } catch (Exception e) {
            Logger.i(TAG, "network not enabled trackNum error:" + e);
        }
        DialogUtils.a(activity);
        return false;
    }

    private static void bring2Front(Context context, Class<?> cls, SdkInitResult.CrashNotice crashNotice2) {
        if (PatchProxy.proxy(new Object[]{context, cls, crashNotice2}, null, changeQuickRedirect, true, ResultCode.m, new Class[]{Context.class, Class.class, SdkInitResult.CrashNotice.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(context, cls);
        intent.putExtra("crashNotice", crashNotice2);
        intent.addFlags(4194304);
        context.startActivity(intent);
    }

    private void checkFaultNotice(final MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{miAppInfo}, this, changeQuickRedirect, false, SDefine.gW, new Class[]{MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        BaseUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.15
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 232, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    MiAppEntry miAppEntry = new MiAppEntry(miAppInfo);
                    FaultInfo faultInfoA = new MessageRequest_GetFaultNotice(MiCommplatform.getApplicationContext(), miAppEntry).a();
                    Logger.d(MiCommplatform.TAG, "getFaultInfo " + faultInfoA);
                    if (faultInfoA != null && faultInfoA.a() == 0) {
                        Intent intent = new Intent(MiAntiSDK.f(), (Class<?>) ViewFaultNoticeActivity.class);
                        intent.putExtra(ViewFaultNoticeActivity.k, faultInfoA);
                        intent.putExtra(BaseMiActivity.a, miAppEntry);
                        MiAntiSDK.f().startActivity(intent);
                        return;
                    }
                    NoticeManager.a().a(MiCommplatform.sApplication, new RequestListener() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.15.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // com.xiaomi.gamecenter.sdk.notice.RequestListener
                        public void a() {
                            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 233, new Class[0], Void.TYPE).isSupported) {
                                return;
                            }
                            Logger.d(MiCommplatform.TAG, "request notice success");
                        }

                        @Override // com.xiaomi.gamecenter.sdk.notice.RequestListener
                        public void a(String str) {
                            if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 234, new Class[]{String.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            Logger.d(MiCommplatform.TAG, "request notice error: " + str);
                        }
                    });
                } catch (Exception e) {
                    Logger.e(MiCommplatform.TAG, "checkFaultNotice error:" + e.getMessage());
                }
            }
        });
    }

    private void checkSdkElements() {
        if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.gU, new Class[0], Void.TYPE).isSupported && sCheckSDKElements) {
            AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.14
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 231, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    RunEnvironmentCheck.a(MiCommplatform.sApplication);
                    RunEnvironmentCheck.b(MiCommplatform.sApplication);
                }
            });
        }
    }

    public static boolean checkServiceVersion() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 156, new Class[0], Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : Client.c(getApplicationContext()) >= PluginVersionCode.a();
    }

    private void createMiAppInfo(Context context) {
        ApplicationInfo applicationInfo;
        MiAppInfo miAppInfo;
        String strValueOf;
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, SDefine.gT, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        IllegalArgumentException illegalArgumentException = new IllegalArgumentException("AndroidManifest.xml中\nmiGameAppId和miGameAppKey必须加上前缀mi_,例如\n        <meta-data\n            android:name=\"miGameAppId\"\n            android:value=\"mi_288xxxxxxxxxxxxxxxx\" />");
        try {
            applicationInfo = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128);
        } catch (PackageManager.NameNotFoundException e) {
            Logger.e(TAG, "createMiAppInfo error:" + e.getMessage());
            applicationInfo = null;
        }
        if (applicationInfo == null || applicationInfo.metaData == null) {
            throw illegalArgumentException;
        }
        String string = applicationInfo.metaData.getString("miGameAppId");
        String string2 = applicationInfo.metaData.getString("miGameAppKey");
        if (string == null || string2 == null || !string.startsWith("mi_")) {
            throw illegalArgumentException;
        }
        String strSubstring = string.substring(3);
        if (!string2.startsWith("mi_")) {
            throw illegalArgumentException;
        }
        String strSubstring2 = string2.substring(3);
        MiAppInfo miAppInfo2 = new MiAppInfo();
        appInfo = miAppInfo2;
        miAppInfo2.setAppId(strSubstring);
        appInfo.setAppKey(strSubstring2);
        appInfo.setSdkVerName(BuildConfig.m);
        try {
            PackageInfo packageInfo = sApplication.getPackageManager().getPackageInfo(sApplication.getPackageName(), 0);
            appInfo.setGameVerName(packageInfo.versionName);
            if (Build.VERSION.SDK_INT >= 28) {
                miAppInfo = appInfo;
                strValueOf = String.valueOf(packageInfo.getLongVersionCode());
            } else {
                miAppInfo = appInfo;
                strValueOf = String.valueOf(packageInfo.versionCode);
            }
            miAppInfo.setGameVerCode(strValueOf);
        } catch (Throwable th) {
            Logger.e(TAG, "createMiAppInfo error:" + th.getMessage());
        }
    }

    private static boolean exitCheck() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 160, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - sLastClickTime <= com.alipay.sdk.m.u.b.a) {
            return true;
        }
        sLastClickTime = jCurrentTimeMillis;
        Handler handler = MainHandler;
        if (handler != null) {
            handler.sendEmptyMessage(6);
        }
        return false;
    }

    public static void finishLoginProcess(int i, MiAccountInfo miAccountInfo) {
        if (PatchProxy.proxy(new Object[]{new Integer(i), miAccountInfo}, null, changeQuickRedirect, true, 148, new Class[]{Integer.TYPE, MiAccountInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        OnLoginProcessListener onLoginProcessListener = sOnLoginProcessListener;
        if (onLoginProcessListener == null) {
            Logger.e(TAG, "finishLoginProcess interrupt cause of sOnLoginProcessListener is null");
        } else {
            onLoginProcessListener.finishLoginProcess(i, miAccountInfo);
            sOnLoginProcessListener = null;
        }
    }

    public static Context getApplicationContext() {
        return sApplication;
    }

    static void getConfigFromServer() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, SDefine.gQ, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        if (HyUtils.e(sApplication) && checkServiceVersion() && HyUtils.b(sApplication)) {
            accountAdapter.a(AccountStatus.SERVICE);
            openAppForInit();
        } else {
            accountAdapter.a(AccountStatus.LOCAL);
            PaySDK.a(sApplication, appInfo.getAppId(), appInfo.getAppKey());
        }
        HyUtils.h = new ArrayList();
        HyUtils.h.add("ALIPAY");
        HyUtils.h.add("WXWAP");
    }

    public static MiCommplatform getInstance() {
        return sInstance;
    }

    public static String getSdkVersion() {
        return BuildConfig.m;
    }

    private void initAchievement(Context context, MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{context, miAppInfo}, this, changeQuickRedirect, false, ResultCode.o, new Class[]{Context.class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        String str = TAG;
        Log.i(str, "initAchievement initAchievement");
        try {
            Method declaredMethod = Class.forName("com.xiaomi.gamecenter.sdk.achievement.MiAchievement").getDeclaredMethod("init", Context.class, MiAppInfo.class);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(null, context, miAppInfo);
            Log.i(str, "initAchievement success");
        } catch (Throwable th) {
            Logger.e(TAG, "initAchievement error:" + th.getMessage());
        }
    }

    private void initActivityLifeCycle() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 128, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        SDKActivityLifeCycleManager.a().a(getApplicationContext());
        this.lifeCycleCallback = new com.xiaomi.gamecenter.sdk.jar.watcher.a() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.11
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.jar.watcher.a
            public void a() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 217, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiAntiSDK.a((Activity) null);
                SDKMessageManager.a().b();
                MiFloatManager.getInstance().a();
                com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().b();
            }

            @Override // com.xiaomi.gamecenter.sdk.jar.watcher.a
            public void a(Activity activity) {
                if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 215, new Class[]{Activity.class}, Void.TYPE).isSupported) {
                    return;
                }
                MiFloatManager.getInstance().a(activity);
                MiMsgManager.a().a(activity);
                MiCommplatform.foregroundActivity = new WeakReference<>(activity);
                if (activity.getLocalClassName().equals("com.xiaomi.gamecenter.sdk.ui.ForceInterceptActivity") || MiCommplatform.crashNotice == null || MiCommplatform.crashNotice.a() != 1) {
                    return;
                }
                MiCommplatform.access$200(activity, ForceInterceptActivity.class, MiCommplatform.crashNotice);
            }

            @Override // com.xiaomi.gamecenter.sdk.jar.watcher.a
            public void a(String str) {
            }

            @Override // com.xiaomi.gamecenter.sdk.jar.watcher.a
            public void b(Activity activity) {
                if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 216, new Class[]{Activity.class}, Void.TYPE).isSupported) {
                    return;
                }
                b.a().b();
                MiFloatManager.getInstance().j();
            }

            @Override // com.xiaomi.gamecenter.sdk.jar.watcher.a
            public void b(String str) {
            }
        };
        SDKActivityLifeCycleManager.a().a(this.lifeCycleCallback);
    }

    private void initLoggerInfo() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 130, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        LogConfig.Builder.a(getApplicationContext()).a(appInfo.getAppId()).b(BuildConfig.m).c("MIO_MI_SP");
    }

    private void initMessageListener(final Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 162, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        SDKMessageManager.a().a(new com.xiaomi.gamecenter.sdk.ui.mifloat.message.b() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.5
            public static ChangeQuickRedirect changeQuickRedirect;
            private boolean c = false;

            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.message.b
            public void a() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 203, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(MiCommplatform.TAG, "onAccountError");
                MiCommplatform.MainHandler.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.5.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, HttpStatus.SC_MULTI_STATUS, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        try {
                            UiUtils.a(context, ResourceUtils.a(context, "mifloat_account_error"), 1);
                        } catch (Exception e) {
                            Logger.e(MiCommplatform.TAG, "onAccountError error:" + e.getMessage());
                        }
                    }
                });
            }

            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.message.b
            public void a(MiMsgEntity miMsgEntity) {
                if (PatchProxy.proxy(new Object[]{miMsgEntity}, this, changeQuickRedirect, false, 204, new Class[]{MiMsgEntity.class}, Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(MiCommplatform.TAG, "onReceive " + miMsgEntity);
                if (miMsgEntity == null) {
                    return;
                }
                try {
                    if (miMsgEntity.getMarqueeMsg() != null && !this.c) {
                        MiMsgManager.a().c();
                        MiMsgManager.a().a(miMsgEntity.getMarqueeMsg());
                    }
                    if (miMsgEntity.isMifloatPoint()) {
                        MiFloatManager.getInstance().h();
                    } else {
                        MiFloatManager.getInstance().i();
                    }
                    com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().a(miMsgEntity);
                } catch (Exception e) {
                    Logger.e(MiCommplatform.TAG, "onReceive error:" + Logger.getStackTraceString(e));
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.message.b
            public void b() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 205, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(MiCommplatform.TAG, "onPageClose");
                try {
                    this.c = false;
                    MiFloatManager.getInstance().c();
                    com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(MiCommplatform.sApplication);
                } catch (Exception e) {
                    Logger.e(MiCommplatform.TAG, "onPageClose error:" + Logger.getStackTraceString(e));
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.message.b
            public void c() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, HttpStatus.SC_PARTIAL_CONTENT, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(MiCommplatform.TAG, "onPageOpen");
                try {
                    this.c = true;
                    MiFloatManager.getInstance().j();
                    MiFloatManager.getInstance().e();
                } catch (Exception e) {
                    Logger.e(MiCommplatform.TAG, "onPageOpen error:" + Logger.getStackTraceString(e));
                }
            }
        });
    }

    private void initServiceClient() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 129, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        ServiceClient.a(new ServiceClient.Client() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.12
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.ServiceClient.Client
            public void action(Context context, String str, String str2) {
                if (PatchProxy.proxy(new Object[]{context, str, str2}, this, changeQuickRedirect, false, SDefine.ja, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported) {
                    return;
                }
                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(context, str, str2);
            }

            @Override // com.xiaomi.gamecenter.sdk.ServiceClient.Client
            public void finishAllActivities() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.iZ, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SDKActivityLifeCycleManager.a().d();
            }

            @Override // com.xiaomi.gamecenter.sdk.ServiceClient.Client
            public Activity getForeGroundActivity() {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 219, new Class[0], Activity.class);
                if (patchProxyResultProxy.isSupported) {
                    return (Activity) patchProxyResultProxy.result;
                }
                Activity activityF = MiAntiSDK.f();
                if (activityF == null) {
                    return null;
                }
                boolean zIsDestroyed = activityF.isDestroyed();
                if (activityF.isFinishing() || zIsDestroyed) {
                    return null;
                }
                return activityF;
            }

            @Override // com.xiaomi.gamecenter.sdk.ServiceClient.Client
            public long getServiceVersionCode() {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 218, new Class[0], Long.TYPE);
                return patchProxyResultProxy.isSupported ? ((Long) patchProxyResultProxy.result).longValue() : Client.c(MiCommplatform.getApplicationContext());
            }

            @Override // com.xiaomi.gamecenter.sdk.ServiceClient.Client
            public void startAntiByService(String str) {
                OneTrackNumBean.Builder builderNum;
                if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.jb, new Class[]{String.class}, Void.TYPE).isSupported) {
                    return;
                }
                try {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fi).build());
                    if (TextUtils.isEmpty(str)) {
                        return;
                    }
                    Logger.d(MiCommplatform.TAG, "ServiceClient_startAntiByService_info:" + str);
                    MessageVerifyId messageVerifyId = new MessageVerifyId(new JSONObject(str));
                    Logger.d(MiCommplatform.TAG, "ServiceClient_startAntiByService_messageVerifyId:" + messageVerifyId);
                    if (messageVerifyId.a() == 407) {
                        MiAntiSDK.a(new GameInfo(MiCommplatform.appInfo.getAppId(), MiCommplatform.sApplication.getPackageName(), false, false));
                        UserInfo userInfo = new UserInfo(String.valueOf(SDKAccountUtil.e()), MiCommplatform.appInfo.getAppId(), messageVerifyId.i());
                        userInfo.a(messageVerifyId.h());
                        if (messageVerifyId.b()) {
                            userInfo.b(true);
                        } else {
                            userInfo.b(false);
                        }
                        MiAntiSDK.a(userInfo);
                        MiAntiSDK.b(MiCommplatform.sApplication.getPackageName());
                        builderNum = new OneTrackNumBean.Builder().num(SDefine.fj);
                    } else {
                        builderNum = new OneTrackNumBean.Builder().num(SDefine.fk);
                    }
                    DataCollectFactory.trackNum(builderNum.build());
                } catch (Throwable th) {
                    Logger.d(MiCommplatform.TAG, "ServiceClient_startAntiByService_ex" + Logger.getStackTraceString(th));
                }
            }
        });
    }

    private static Application invokeApplication() throws IllegalAccessException, NoSuchMethodException, ClassNotFoundException, InvocationTargetException {
        Method method;
        Object objInvoke;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, SDefine.gV, new Class[0], Application.class);
        if (patchProxyResultProxy.isSupported) {
            objInvoke = patchProxyResultProxy.result;
        } else {
            Class<?> cls = Class.forName("android.app.ActivityThread");
            if (cls == null || (method = cls.getMethod("currentApplication", null)) == null) {
                return null;
            }
            objInvoke = method.invoke(null, null);
        }
        return (Application) objInvoke;
    }

    public static boolean isIsLoggedIn() {
        return IS_LOGGED_IN;
    }

    static boolean isSdkServiceExist(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 161, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : HyUtils.e(context);
    }

    static /* synthetic */ void lambda$miFaceDetect$4(OnFaceDetectListener onFaceDetectListener, int i) {
        if (PatchProxy.proxy(new Object[]{onFaceDetectListener, new Integer(i)}, null, changeQuickRedirect, true, ResultCode.u, new Class[]{OnFaceDetectListener.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        onFaceDetectListener.finishProcess(i);
    }

    private static void loginInternal(Activity activity, String str, long j) {
        if (PatchProxy.proxy(new Object[]{activity, str, new Long(j)}, null, changeQuickRedirect, true, 147, new Class[]{Activity.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        getInstance().lastLoginStep = 4;
        if (!LOGIN_BY_JAR && HyUtils.e(sApplication) && HyUtils.b(sApplication)) {
            String str2 = TAG;
            Logger.e(str2, "游戏服务存在_start_version=" + Client.f(activity));
            if (accountAdapter.a()) {
                accountAdapter.a(AccountStatus.SERVICE);
                Logger.i(str2, "openAppForInit_start");
                openAppForInit();
            }
        } else {
            Logger.e(TAG, "游戏服务不存在_start");
            if (accountAdapter.b()) {
                accountAdapter.a(AccountStatus.LOCAL);
                PaySDK.a(sApplication, appInfo.getAppId(), appInfo.getAppKey());
            }
        }
        HyUtils.i = new ArrayList();
        HyUtils.i.add("QQ");
        HyUtils.i.add("MI");
        getInstance().lastLoginStep = 5;
        SDKAccountUtil.a().a(activity, LoginType.LOGIN, str, j);
    }

    private boolean loginStepCheck(OnLoginProcessListener onLoginProcessListener) {
        boolean z = false;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{onLoginProcessListener}, this, changeQuickRedirect, false, 144, new Class[]{OnLoginProcessListener.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (this.lastLoginStep == -1) {
            return false;
        }
        if (this.lastLoginStep == 11 && SDKActivityLifeCycleManager.a().e()) {
            z = true;
        }
        Logger.i(TAG, "last_login_not_finished lastLoginStep is " + this.lastLoginStep + "| lastLoginTime:" + this.lastLoginTime);
        if (!this.mRepeatTouchReported) {
            this.mRepeatTouchReported = true;
            try {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(z ? SDefine.fu : SDefine.fv).step(String.valueOf(this.lastLoginStep)).extra(String.valueOf(this.lastLoginTime)).build());
            } catch (Exception e) {
                Logger.i(TAG, "last_login_not_finished trackNum error:" + e);
            }
        }
        onLoginProcessListener.finishLoginProcess(-18006, null);
        return true;
    }

    private static void openApp(final MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{miAppInfo}, null, changeQuickRedirect, true, 149, new Class[]{MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.17
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 237, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    if (SDKConnection.a(true) != 0) {
                        return;
                    }
                    SDKConnection.b(true).openAppReportForInit(miAppInfo, MiCommplatform.sApplication.getPackageName());
                } catch (RemoteException e) {
                    Logger.e(MiCommplatform.TAG, "openApp error:" + e.getMessage());
                }
            }
        });
    }

    private static void openAppForInit() {
        if (!PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, SDefine.gX, new Class[0], Void.TYPE).isSupported && HyUtils.e(sApplication)) {
            try {
                if (Client.c(getApplicationContext()) < 43070) {
                    return;
                }
                openApp(appInfo);
            } catch (Exception e) {
                Logger.e(TAG, "openAppForInit error:" + e.getMessage());
            }
        }
    }

    private void postRefreshService() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 164, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.7
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 209, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                synchronized (MiCommplatform.serviceLock) {
                    Logger.e(MiCommplatform.TAG, "start postRefreshService");
                    b.a().a(SDKConnection.b(true));
                    Logger.e(MiCommplatform.TAG, "end postRefreshService");
                }
            }
        });
    }

    private void reportFaceDetectNum(int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, ResultCode.s, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
    }

    private static void reportKeyPath(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 158, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gB).build());
    }

    private static void reportLive() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 125, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dw).build());
        DataCollectFactory.trackLive();
        reportKeyPath("SDK_MI_SP_3.4.7_20251030214516_c0da35f8cd33162a988b8178aeea014ac117d2c1");
    }

    private void reqSdkInit(final Context context, final MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{context, miAppInfo}, this, changeQuickRedirect, false, 163, new Class[]{Context.class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m73lambda$reqSdkInit$2$comxiaomigamecentersdkMiCommplatform(miAppInfo);
            }
        });
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m74lambda$reqSdkInit$3$comxiaomigamecentersdkMiCommplatform(miAppInfo, context);
            }
        });
    }

    private void setAcceptedAcceptUserPrivacy(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, ResultCode.l, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("mioauth_sp", 0).edit();
        editorEdit.putBoolean("acceptedAcceptUserPrivacy", true);
        editorEdit.apply();
    }

    private void setAchievementFuid(Long l) {
        if (PatchProxy.proxy(new Object[]{l}, this, changeQuickRedirect, false, ResultCode.p, new Class[]{Long.class}, Void.TYPE).isSupported) {
            return;
        }
        String str = TAG;
        Log.i(str, "setAchievementFuid start");
        try {
            Class<?> cls = Class.forName("com.xiaomi.gamecenter.sdk.achievement.MiAchievementManager");
            Method declaredMethod = cls.getDeclaredMethod("getInstance", null);
            declaredMethod.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(null, null);
            Field declaredField = cls.getDeclaredField(OneTrackParams.CommonParams.FUID);
            declaredField.setAccessible(true);
            declaredField.set(objInvoke, l);
            Log.i(str, "setAchievementFuid success");
        } catch (Throwable th) {
            Logger.e(TAG, "setAchievementFuid error:" + th.getMessage());
        }
    }

    public static void setCheckSDKElements(boolean z) {
        sCheckSDKElements = z;
    }

    private static void setFloatOnTop() {
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.b = true;
    }

    public static void setNeedCheckPayment(boolean z) {
        RunEnvironmentCheck.a = z;
    }

    static void setsCheckApplicationTrace(boolean z) {
        sCheckApplicationTrace = z;
    }

    private static void showCrashDialog(final Activity activity, final SdkInitResult.CrashNotice crashNotice2) {
        if (PatchProxy.proxy(new Object[]{activity, crashNotice2}, null, changeQuickRedirect, true, 165, new Class[]{Activity.class, SdkInitResult.CrashNotice.class}, Void.TYPE).isSupported) {
            return;
        }
        activity.runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.8
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.iU, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiCommplatform.access$1200(activity, crashNotice2);
            }
        });
    }

    private void showUserAgreementDialog(final Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 146, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        activity.runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.16
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 235, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                AlertDialog.Builder builder = new AlertDialog.Builder(activity);
                builder.setTitle("SDK接入错误");
                builder.setMessage("游戏首次启动需要有隐私协议告知用户搜集相关信息的用途(开发者自己实现)，并且在用户同意后调用MiCommplatform.getInstance().onUserAgreed(Activity);通知SDK用户已经授权");
                builder.setPositiveButton("查看", new DialogInterface.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.16.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                        if (PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i)}, this, changeQuickRedirect, false, 236, new Class[]{DialogInterface.class, Integer.TYPE}, Void.TYPE).isSupported) {
                            return;
                        }
                        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(activity, "http://www.gov.cn/xinwen/2020-07/30/content_5531076.htm", "");
                        dialogInterface.dismiss();
                    }
                });
                builder.create().show();
            }
        });
    }

    private static void startForceInterceptActivity(Activity activity, SdkInitResult.CrashNotice crashNotice2) {
        if (PatchProxy.proxy(new Object[]{activity, crashNotice2}, null, changeQuickRedirect, true, 166, new Class[]{Activity.class, SdkInitResult.CrashNotice.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(activity, (Class<?>) ForceInterceptActivity.class);
        intent.putExtra("crashNotice", crashNotice2);
        activity.startActivity(intent);
    }

    public boolean checkBonus(Activity activity, final RewardListener rewardListener) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity, rewardListener}, this, changeQuickRedirect, false, 159, new Class[]{Activity.class, RewardListener.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        String packageName = activity.getPackageName();
        if (!activity.getClass().getName().equals(RunEnvironmentCheck.a(activity, packageName))) {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dU).build());
            throw new IllegalStateException("Your activity is not entry activity");
        }
        Intent intent = activity.getIntent();
        if (intent != null && rewardListener != null) {
            final String stringExtra = intent.getStringExtra("com.xiaomi.gamecenter.launcher_from");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dQ).step(stringExtra).build());
            try {
                final PackageInfo packageInfo = activity.getPackageManager().getPackageInfo(packageName, 0);
                if (packageInfo == null) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dV).build());
                    return false;
                }
                HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.4
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 202, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        try {
                            JSONObject jSONObject = new JSONObject(MessageFactory.a(MiCommplatform.sApplication, MiCommplatform.appInfo.getAppId(), stringExtra, packageInfo.versionCode, packageInfo.versionName));
                            int iOptInt = jSONObject.optInt("errcode");
                            String strOptString = jSONObject.optString("downloadFrom");
                            String strOptString2 = jSONObject.optString("launchFrom");
                            boolean zOptBoolean = jSONObject.optBoolean("isReward", false);
                            if (200 == iOptInt) {
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dR).step(String.valueOf(zOptBoolean)).build());
                                rewardListener.onSuccess(strOptString, strOptString2, zOptBoolean);
                            } else {
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dS).step(String.valueOf(iOptInt)).build());
                                rewardListener.onError(iOptInt);
                            }
                        } catch (Exception e) {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dT).step(e.getMessage()).build());
                            Logger.e(MiCommplatform.TAG, "checkBonus error:" + e.getMessage());
                        }
                    }
                });
                return true;
            } catch (PackageManager.NameNotFoundException e) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dT).step(e.getMessage()).build());
                Logger.e(TAG, "checkBonus error:" + e.getMessage());
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dV).build());
            }
        }
        return false;
    }

    public boolean checkUserChanged(final Activity activity, int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity, new Integer(i)}, this, changeQuickRedirect, false, ReportCode.d, new Class[]{Activity.class, Integer.TYPE}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (i != -51 || !HyUtils.d(activity)) {
            return false;
        }
        appInfo.setAccount(null);
        activity.runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, ResultCode.J, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiCommplatform.getInstance().setTouch(false);
                AlertDialog.Builder builder = new AlertDialog.Builder(activity);
                View viewInflate = LayoutInflater.from(activity).inflate(ResourceUtils.f(activity, "mio_dialog_login_error"), (ViewGroup) null);
                Button button = (Button) viewInflate.findViewById(ResourceUtils.d(activity, "btn_close"));
                Button button2 = (Button) viewInflate.findViewById(ResourceUtils.d(activity, "btn"));
                AlertDialog alertDialogCreate = builder.create();
                alertDialogCreate.show();
                alertDialogCreate.getWindow().setContentView(viewInflate);
                alertDialogCreate.getWindow().setGravity(17);
                alertDialogCreate.setCancelable(false);
                alertDialogCreate.setCanceledOnTouchOutside(false);
                button2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.2.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, ResultCode.K, new Class[]{View.class}, Void.TYPE).isSupported) {
                            return;
                        }
                        Process.killProcess(Process.myPid());
                    }
                });
                button.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.2.2
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 197, new Class[]{View.class}, Void.TYPE).isSupported) {
                            return;
                        }
                        Process.killProcess(Process.myPid());
                    }
                });
            }
        });
        return true;
    }

    public void disableOaidCollection(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 140, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Client.a(false);
        OneTrack.setGlobalBasicModeEnable(true);
    }

    public void disableSensorCollection(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 142, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Client.b(false);
    }

    public void enableOaidCollection(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 139, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Client.a(true);
        OneTrack.setGlobalBasicModeEnable(false);
        Client.b();
    }

    public void enableSensorCollection(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 141, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Client.b(true);
    }

    public String generateCpOrderId() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, ReportCode.b, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : getMD5(UUID.randomUUID().toString().getBytes());
    }

    SdkAccountAdapter getAccountAdapter() {
        return accountAdapter;
    }

    String getFuidFromService() throws RemoteException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 167, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        String fuid = null;
        try {
            if (HyUtils.e(sApplication) && HyUtils.b(sApplication) && Client.c(getApplicationContext()) > 520000 && SDKConnection.a(true) == 0) {
                fuid = SDKConnection.b(true).getFuid(appInfo.getAppId());
            }
        } catch (Exception e) {
            Logger.e(TAG, "getFuidFromService error" + Logger.getStackTraceString(e));
        }
        Logger.d(TAG, "getFuidFromService " + fuid);
        return fuid;
    }

    String getMD5(byte[] bArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, this, changeQuickRedirect, false, ReportCode.c, new Class[]{byte[].class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (bArr == null) {
            return null;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(bArr);
            StringBuffer stringBuffer = new StringBuffer();
            byte[] bArrDigest = messageDigest.digest();
            for (int i = 0; i < bArrDigest.length; i++) {
                int i2 = bArrDigest[i];
                if (i2 < 0) {
                    i2 += 256;
                }
                if (i2 < 25) {
                    stringBuffer.append(SDefine.p);
                }
                stringBuffer.append(Integer.toHexString(i2));
            }
            return stringBuffer.toString().substring(5, 30);
        } catch (NoSuchAlgorithmException e) {
            Logger.e(TAG, "getMD5 error:" + e.getMessage());
            return null;
        }
    }

    public MiAccountInfo getMiAccountInfo() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 137, new Class[0], MiAccountInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiAccountInfo) patchProxyResultProxy.result;
        }
        MiAppInfo miAppInfo = appInfo;
        if (miAppInfo != null) {
            return miAppInfo.getAccount();
        }
        return null;
    }

    public MiAppInfo getMiAppInfo() {
        return appInfo;
    }

    MilinkAccountProps getMilinkAccountProps() throws RemoteException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, ResultCode.j, new Class[0], MilinkAccountProps.class);
        if (patchProxyResultProxy.isSupported) {
            return (MilinkAccountProps) patchProxyResultProxy.result;
        }
        MilinkAccountProps milinkProps = null;
        try {
            if (Client.c(getApplicationContext()) >= 590000 && SDKConnection.a(true) == 0) {
                milinkProps = SDKConnection.b(true).getMilinkProps(appInfo.getAppId());
            }
        } catch (Exception e) {
            Logger.e(TAG, "getMilinkProps error:" + e.getMessage());
        }
        Logger.e("getMilinkProps " + milinkProps);
        return milinkProps;
    }

    public String getVersion() {
        return PluginVersionCode.b;
    }

    /* JADX INFO: renamed from: lambda$miFaceDetect$5$com-xiaomi-gamecenter-sdk-MiCommplatform, reason: not valid java name */
    /* synthetic */ void m70lambda$miFaceDetect$5$comxiaomigamecentersdkMiCommplatform(final OnFaceDetectListener onFaceDetectListener) {
        Handler handler;
        Runnable runnable;
        if (PatchProxy.proxy(new Object[]{onFaceDetectListener}, this, changeQuickRedirect, false, ResultCode.t, new Class[]{OnFaceDetectListener.class}, Void.TYPE).isSupported) {
            return;
        }
        reportFaceDetectNum(5000);
        d.a().a(appInfo.getAppId(), "MiGameSDK_FaceDetect", "");
        final int i = SDefine.fY;
        try {
            try {
                Logger.i("MiGameSDK_FaceDetect", "开始调用人脸识别能力");
                long jA = ServiceClient.a();
                if (jA < 8800000) {
                    Logger.e("MiGameSDK_FaceDetect", "人脸识别能力调用失败：游戏服务版本过低或未安装");
                    i = 4006;
                } else if (jA <= 9900900 || jA >= 10000000) {
                    int iFaceDetect = SDKConnection.b(true).faceDetect();
                    if (iFaceDetect == 0) {
                        Logger.e("MiGameSDK_FaceDetect", "人脸识别能力调用失败：游戏服务连接异常");
                    } else {
                        i = iFaceDetect;
                    }
                } else {
                    Logger.e("MiGameSDK_FaceDetect", "人脸识别能力调用失败：游戏服务版本不支持");
                    i = SDefine.ga;
                }
            } catch (RemoteException e) {
                Logger.e("MiGameSDK_FaceDetect", "人脸识别调用发生异常 Exception = " + e);
                reportFaceDetectNum(ReportCode.O);
                if (MainHandler != null) {
                    Logger.i("MiGameSDK_FaceDetect", "人脸识别流程结束，返回码 " + SDefine.fY);
                    handler = MainHandler;
                    runnable = new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda5
                        @Override // java.lang.Runnable
                        public final void run() {
                            MiCommplatform.lambda$miFaceDetect$4(onFaceDetectListener, i);
                        }
                    };
                }
            }
            if (MainHandler != null) {
                Logger.i("MiGameSDK_FaceDetect", "人脸识别流程结束，返回码 " + i);
                handler = MainHandler;
                runnable = new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda5
                    @Override // java.lang.Runnable
                    public final void run() {
                        MiCommplatform.lambda$miFaceDetect$4(onFaceDetectListener, i);
                    }
                };
                handler.post(runnable);
            }
            d.a().a(appInfo.getAppId(), "MiGameSDK_FaceDetect");
            reportFaceDetectNum(ReportCode.N);
        } catch (Throwable th) {
            if (MainHandler != null) {
                Logger.i("MiGameSDK_FaceDetect", "人脸识别流程结束，返回码 " + SDefine.fY);
                MainHandler.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda5
                    @Override // java.lang.Runnable
                    public final void run() {
                        MiCommplatform.lambda$miFaceDetect$4(onFaceDetectListener, i);
                    }
                });
            }
            d.a().a(appInfo.getAppId(), "MiGameSDK_FaceDetect");
            reportFaceDetectNum(ReportCode.N);
            throw th;
        }
    }

    /* JADX INFO: renamed from: lambda$miLogin$0$com-xiaomi-gamecenter-sdk-MiCommplatform, reason: not valid java name */
    /* synthetic */ void m71lambda$miLogin$0$comxiaomigamecentersdkMiCommplatform(OnLoginProcessListener onLoginProcessListener, int i, MiAccountInfo miAccountInfo) {
        if (PatchProxy.proxy(new Object[]{onLoginProcessListener, new Integer(i), miAccountInfo}, this, changeQuickRedirect, false, ResultCode.y, new Class[]{OnLoginProcessListener.class, Integer.TYPE, MiAccountInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e(TAG, "finishLoginProcess code:" + i);
        try {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fw).trackId(String.valueOf(i)).build());
        } catch (Exception unused) {
        }
        SDKConnection.a().c(true);
        if (i == 0) {
            setAchievementFuid(SDKAccountUtil.e());
            RoleUploadManager.a().b();
        }
        if (onLoginProcessListener != null) {
            onLoginProcessListener.finishLoginProcess(i, miAccountInfo);
        }
        this.lastLoginStep = -1;
    }

    /* JADX INFO: renamed from: lambda$miLogin$1$com-xiaomi-gamecenter-sdk-MiCommplatform, reason: not valid java name */
    /* synthetic */ void m72lambda$miLogin$1$comxiaomigamecentersdkMiCommplatform() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, ResultCode.x, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        AsyncInitUtils.a(appInfo);
        if (HyUtils.e(sApplication)) {
            postRefreshService();
        }
    }

    /* JADX INFO: renamed from: lambda$reqSdkInit$2$com-xiaomi-gamecenter-sdk-MiCommplatform, reason: not valid java name */
    /* synthetic */ void m73lambda$reqSdkInit$2$comxiaomigamecentersdkMiCommplatform(MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{miAppInfo}, this, changeQuickRedirect, false, ResultCode.w, new Class[]{MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        AsyncInitUtils.a(miAppInfo);
        if (HyUtils.e(sApplication)) {
            postRefreshService();
        }
    }

    /* JADX INFO: renamed from: lambda$reqSdkInit$3$com-xiaomi-gamecenter-sdk-MiCommplatform, reason: not valid java name */
    /* synthetic */ void m74lambda$reqSdkInit$3$comxiaomigamecentersdkMiCommplatform(MiAppInfo miAppInfo, final Context context) {
        Handler handler;
        if (PatchProxy.proxy(new Object[]{miAppInfo, context}, this, changeQuickRedirect, false, ResultCode.v, new Class[]{MiAppInfo.class, Context.class}, Void.TYPE).isSupported) {
            return;
        }
        try {
            JSONObject jSONObjectA = new ReqSdkInit(context, new MiAppEntry(miAppInfo)).a();
            if (jSONObjectA == null) {
                return;
            }
            SdkInitResult sdkInitResult = new SdkInitResult(jSONObjectA);
            Logger.d(TAG, "reqSdkInit rsp : " + jSONObjectA.toString());
            if (sdkInitResult.a() != 200) {
                if (sdkInitResult.a() != 1549 || (handler = MainHandler) == null) {
                    return;
                }
                handler.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.6
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 208, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        Toast.makeText(context, "AppId错误！！！", 0).show();
                    }
                });
                return;
            }
            AsyncInitUtils.a(jSONObjectA, miAppInfo);
            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().b(jSONObjectA.optString("dispalyToolBar"));
            if (HyUtils.e(sApplication)) {
                postRefreshService();
            }
            SdkInitResult.CrashNotice crashNoticeL = sdkInitResult.l();
            if (crashNoticeL != null && crashNoticeL.a() == 1) {
                Logger.i("需要强拦截");
                crashNotice = crashNoticeL;
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gC).build());
                Logger.i("需要强拦截" + foregroundActivity);
                WeakReference<Activity> weakReference = foregroundActivity;
                if (weakReference != null && weakReference.get() != null) {
                    showCrashDialog(foregroundActivity.get(), crashNoticeL);
                }
            }
            Logger.e("reqSdkInit rsp");
        } catch (Exception e) {
            Logger.e(TAG, "reqSdkInit error:" + Logger.getStackTraceString(e));
        }
    }

    public void miAppExit(final Activity activity, OnExitListner onExitListner) {
        if (PatchProxy.proxy(new Object[]{activity, onExitListner}, this, changeQuickRedirect, false, 157, new Class[]{Activity.class, OnExitListner.class}, Void.TYPE).isSupported) {
            return;
        }
        final OnExitListner onExitListner2 = (OnExitListner) i.a(onExitListner);
        SdkAccountAdapter sdkAccountAdapter = accountAdapter;
        if (sdkAccountAdapter == null) {
            if (exitCheck()) {
                IS_LOGGED_IN = false;
                MiAppInfo miAppInfo = appInfo;
                if (miAppInfo != null) {
                    miAppInfo.setAccount(null);
                }
                MiAntiSDK.g();
                onExitListner2.onExit(10001);
                MiFloatManager.getInstance().k();
                return;
            }
            return;
        }
        if (!sdkAccountAdapter.a()) {
            if (this.mTouch) {
                onExitListner2.onExit(-18006);
                return;
            } else {
                this.mTouch = true;
                HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.3
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 198, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        OSUtils.ROM romA = OSUtils.a();
                        if (!"MIUI".equalsIgnoreCase(romA.name()) && !"ColorOS".equalsIgnoreCase(romA.name())) {
                            SDKConnection.a(activity);
                        }
                        try {
                            if (SDKConnection.b() != 0) {
                                MiCommplatform.this.mTouch = false;
                                MiCommplatform.IS_LOGGED_IN = false;
                                if (MiCommplatform.appInfo != null) {
                                    MiCommplatform.appInfo.setAccount(null);
                                }
                                MiCommplatform.MainHandler.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.3.1
                                    public static ChangeQuickRedirect changeQuickRedirect;

                                    @Override // java.lang.Runnable
                                    public void run() {
                                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 199, new Class[0], Void.TYPE).isSupported) {
                                            return;
                                        }
                                        MiAntiSDK.g();
                                        MiFloatManager.getInstance().k();
                                        onExitListner2.onExit(10001);
                                    }
                                });
                                return;
                            }
                            if (SDKConnection.b() == 0) {
                                final int iAppExit = SDKConnection.b(true).appExit();
                                MiCommplatform.MainHandler.postDelayed(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.3.2
                                    public static ChangeQuickRedirect changeQuickRedirect;

                                    @Override // java.lang.Runnable
                                    public void run() {
                                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 200, new Class[0], Void.TYPE).isSupported) {
                                            return;
                                        }
                                        if (iAppExit == 10001) {
                                            MiCommplatform.IS_LOGGED_IN = false;
                                            if (MiCommplatform.appInfo != null) {
                                                MiCommplatform.appInfo.setAccount(null);
                                            }
                                            MiAntiSDK.g();
                                        }
                                        onExitListner2.onExit(iAppExit);
                                        if (iAppExit != -1) {
                                            MiFloatManager.getInstance().k();
                                        }
                                    }
                                }, 200L);
                            } else {
                                MiCommplatform.IS_LOGGED_IN = false;
                                if (MiCommplatform.appInfo != null) {
                                    MiCommplatform.appInfo.setAccount(null);
                                }
                                MiCommplatform.MainHandler.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.3.3
                                    public static ChangeQuickRedirect changeQuickRedirect;

                                    @Override // java.lang.Runnable
                                    public void run() {
                                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 201, new Class[0], Void.TYPE).isSupported) {
                                            return;
                                        }
                                        MiAntiSDK.g();
                                        MiFloatManager.getInstance().k();
                                        onExitListner2.onExit(10001);
                                    }
                                });
                            }
                        } catch (RemoteException e) {
                            Logger.e(MiCommplatform.TAG, "miAppExit error:" + e.getMessage());
                        } finally {
                            MiCommplatform.this.mTouch = false;
                        }
                    }
                });
                return;
            }
        }
        if (exitCheck()) {
            IS_LOGGED_IN = false;
            MiAppInfo miAppInfo2 = appInfo;
            if (miAppInfo2 != null) {
                miAppInfo2.setAccount(null);
            }
            MiAntiSDK.g();
            onExitListner2.onExit(10001);
            MiFloatManager.getInstance().k();
        }
    }

    public void miFaceDetect(final OnFaceDetectListener onFaceDetectListener) {
        if (PatchProxy.proxy(new Object[]{onFaceDetectListener}, this, changeQuickRedirect, false, ResultCode.r, new Class[]{OnFaceDetectListener.class}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m70lambda$miFaceDetect$5$comxiaomigamecentersdkMiCommplatform(onFaceDetectListener);
            }
        });
    }

    public void miLogin(Activity activity, final OnLoginProcessListener onLoginProcessListener) {
        if (PatchProxy.proxy(new Object[]{activity, onLoginProcessListener}, this, changeQuickRedirect, false, 138, new Class[]{Activity.class, OnLoginProcessListener.class}, Void.TYPE).isSupported) {
            return;
        }
        if (!Client.p) {
            Client.p = true;
            OneTrack.setGlobalBasicModeEnable(false);
            Client.b();
        }
        if (SDKActivityLifeCycleManager.a().c()) {
            try {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ft).build());
            } catch (Exception unused) {
            }
            DialogUtils.a(activity, onLoginProcessListener);
        } else {
            if (loginStepCheck(onLoginProcessListener)) {
                return;
            }
            OnLoginProcessListener onLoginProcessListener2 = new OnLoginProcessListener() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda2
                @Override // com.xiaomi.gamecenter.sdk.OnLoginProcessListener
                public final void finishLoginProcess(int i, MiAccountInfo miAccountInfo) {
                    this.f$0.m71lambda$miLogin$0$comxiaomigamecentersdkMiCommplatform(onLoginProcessListener, i, miAccountInfo);
                }
            };
            BaseUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m72lambda$miLogin$1$comxiaomigamecentersdkMiCommplatform();
                }
            });
            sOnLoginProcessListener = (OnLoginProcessListener) i.a(onLoginProcessListener2, "login");
            miLoginAsync(activity, null);
        }
    }

    void miLoginAsync(Activity activity, String str) {
        if (PatchProxy.proxy(new Object[]{activity, str}, this, changeQuickRedirect, false, 143, new Class[]{Activity.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e(TAG, "start_login");
        MiAntiSDK.a(activity);
        if (beforeLoginCheck(activity)) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            this.mRepeatTouchReported = false;
            HyUtils.a().submit(new LoginRunnable(activity, str, jCurrentTimeMillis));
        }
    }

    public void miReportOrder(final MiReportOrder miReportOrder) {
        if (PatchProxy.proxy(new Object[]{miReportOrder}, this, changeQuickRedirect, false, ResultCode.n, new Class[]{MiReportOrder.class}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.9
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.iV, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(10000).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
                    ReqReportOrder.a(MiCommplatform.sApplication, miReportOrder, MiCommplatform.appInfo);
                } catch (Throwable th) {
                    Logger.e(MiCommplatform.TAG, "miReportOrder error:" + th.getMessage());
                }
            }
        });
    }

    public void miReportRoleInfo(MiRoleInfo miRoleInfo, OnReportListener onReportListener) {
        if (PatchProxy.proxy(new Object[]{miRoleInfo, onReportListener}, this, changeQuickRedirect, false, ResultCode.q, new Class[]{MiRoleInfo.class, OnReportListener.class}, Void.TYPE).isSupported || miRoleInfo == null) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eX).build());
        if (!miRoleInfo.isValid()) {
            Logger.i(TAG, "miReportRoleInfo_roleInfo_invalid_roleInfo:" + miRoleInfo);
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eY).build());
            onReportListener.onFailure(MiErrorCode.MI_ROLE_UPLOAD_ERROR_RELO_invalid);
            return;
        }
        if (getInstance().getMiAccountInfo() == null || appInfo == null) {
            Logger.i(TAG, "miReportRoleInfo_No_Account_Info");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eZ).build());
            onReportListener.onFailure(MiErrorCode.MI_ROLE_UPLOAD_ERROR_NO_ACCOUNT);
        } else if (!g.b(sApplication)) {
            Logger.i(TAG, "miReportRoleInfo_network_not_enabled");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fa).build());
            onReportListener.onFailure(MiErrorCode.MI_ROLE_UPLOAD_ERROR_NETWORK);
        } else {
            MiAppEntry miAppEntry = new MiAppEntry(appInfo);
            OnReportListener onReportListener2 = (OnReportListener) i.a(onReportListener);
            Logger.i(TAG, "miReportRoleInfo_upload_by_Jar");
            RoleUploadManager.a().a(miRoleInfo, onReportListener2, miAppEntry);
        }
    }

    public int miUniPay(Activity activity, MiBuyInfo miBuyInfo, OnPayProcessListener onPayProcessListener) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity, miBuyInfo, onPayProcessListener}, this, changeQuickRedirect, false, SDefine.gS, new Class[]{Activity.class, MiBuyInfo.class, OnPayProcessListener.class}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : miUniPay(activity, miBuyInfo, onPayProcessListener, null, null);
    }

    public int miUniPay(Activity activity, MiBuyInfo miBuyInfo, OnPayProcessListener onPayProcessListener, String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity, miBuyInfo, onPayProcessListener, str, str2}, this, changeQuickRedirect, false, 151, new Class[]{Activity.class, MiBuyInfo.class, OnPayProcessListener.class, String.class, String.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        OnPayProcessListener onPayProcessListener2 = (OnPayProcessListener) i.a(onPayProcessListener, "pay");
        String str3 = TAG;
        Logger.e(str3, "start_pay");
        if (!g.b(activity)) {
            Logger.i(str3, "network not enabled");
            Handler handler = MainHandler;
            if (handler != null) {
                handler.sendEmptyMessage(5);
            }
            onPayProcessListener2.finishPayProcess(-18003);
            return 0;
        }
        if (this.mTouch) {
            Logger.i(str3, "last pay not finished");
            onPayProcessListener2.finishPayProcess(-18006);
            return -1;
        }
        this.mTouch = true;
        SDKPaymentUtil.a(activity, miBuyInfo, onPayProcessListener2, appInfo);
        return 0;
    }

    public void onUserAgreed(final Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 131, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        if (this.dispatchedAgreementResult) {
            Logger.d(TAG, "dispatchedAgreementResult = true");
            return;
        }
        Log.e(TAG, "call onUserAgreed");
        this.dispatchedAgreementResult = true;
        createMiAppInfo(context);
        g.a(context);
        setAcceptedAcceptUserPrivacy(context);
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.13
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.jc, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    DebugUtils.a(context);
                    MiCommplatform.access$300(MiCommplatform.this);
                    try {
                        j.a(MiCommplatform.sApplication, new File(MiCommplatform.sApplication.getFilesDir(), "xiaomi.cfg"));
                    } catch (Throwable th) {
                        Logger.e(MiCommplatform.TAG, "onUserAgreed WaliPreference error:" + th.getMessage());
                    }
                    Client.a();
                    OneTrackManager.getInstance().init(context, MiCommplatform.appInfo.getAppId(), BuildConfig.m);
                    Client.a(context);
                    DataCollectFactory.init(MiCommplatform.sApplication, MiCommplatform.appInfo.getAppId(), BuildConfig.j, BuildConfig.m, BuildConfig.f, BuildConfig.h);
                    MiCommplatform.access$400(MiCommplatform.this);
                    SDKConnection.a().a(MiCommplatform.sApplication, MiCommplatform.appInfo, BuildConfig.f, b.a());
                    PackgeInfoHelper.a(MiCommplatform.sApplication);
                    com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().a(context, new MiAppEntry(MiCommplatform.appInfo));
                    GeneralStatInfo.a(MiCommplatform.sApplication);
                    if (Build.VERSION.SDK_INT != 24 && Build.VERSION.SDK_INT != 25) {
                        Logger.d(MiCommplatform.TAG, "init hotpatch");
                        a.a(context, MiCommplatform.appInfo.getAppId());
                    }
                    MiCommplatform.getConfigFromServer();
                    MiAntiSDK.a(new DeviceInfo(Client.d, Client.h, Client.c(), EmptyDeviceId.a(), Client.g));
                    MiAntiSDK.a(new GameInfo(MiCommplatform.appInfo.getAppId(), MiCommplatform.getApplicationContext().getPackageName(), false, false));
                    try {
                        MiCommplatform.access$500(MiCommplatform.this, MiCommplatform.sApplication, MiCommplatform.appInfo);
                    } catch (Exception e) {
                        Logger.e(MiCommplatform.TAG, "onUserAgreed reqSdkInit error:" + e.getMessage());
                    }
                    MiCommplatform.access$600();
                    com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(MiCommplatform.sApplication, new MiAppEntry(MiCommplatform.appInfo));
                    if (com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.b) {
                        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.jt).curpageEventName(SDefine.ju).build());
                        Log.i(Constants.FLOAT, "show top");
                    }
                    NoticeManager.a().a(MiCommplatform.sApplication, new com.xiaomi.gamecenter.sdk.ui.notice.listener.b() { // from class: com.xiaomi.gamecenter.sdk.MiCommplatform.13.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.b
                        public void a(NoticeConfig noticeConfig) {
                            String str;
                            int i;
                            if (PatchProxy.proxy(new Object[]{noticeConfig}, this, changeQuickRedirect, false, 225, new Class[]{NoticeConfig.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            int iB = DialogUtils.b(noticeConfig);
                            Logger.d(MiCommplatform.TAG, "onShow " + noticeConfig);
                            if (iB == 0) {
                                str = SDefine.jf;
                                i = 200;
                            } else if (iB == 1) {
                                str = SDefine.jg;
                                i = SDefine.iU;
                            } else if (iB != 2) {
                                str = null;
                                i = -1;
                            } else {
                                str = SDefine.jh;
                                i = SDefine.iZ;
                            }
                            DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.je).curpageId(noticeConfig.a()).curpageEventName(str).build());
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i).step(noticeConfig.a()).build());
                        }

                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.b
                        public void a(NoticeConfig noticeConfig, boolean z) {
                            if (PatchProxy.proxy(new Object[]{noticeConfig, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, SDefine.jd, new Class[]{NoticeConfig.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                                return;
                            }
                            DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.je).curpageId(noticeConfig.a()).curpageEventName(z ? SDefine.jk : SDefine.jj).build());
                            int iB = DialogUtils.b(noticeConfig);
                            int i = -1;
                            if (iB > -1) {
                                if (iB == 0) {
                                    i = 201;
                                } else if (iB == 2) {
                                    i = SDefine.ja;
                                } else if (iB == 1) {
                                    i = SDefine.iV;
                                }
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i).step(noticeConfig.a()).build());
                            }
                        }

                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.b
                        public void b(NoticeConfig noticeConfig) {
                            if (PatchProxy.proxy(new Object[]{noticeConfig}, this, changeQuickRedirect, false, 226, new Class[]{NoticeConfig.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.je).curpageId(noticeConfig.a()).curpageEventName(SDefine.ji).build());
                            int iB = DialogUtils.b(noticeConfig);
                            int i = -1;
                            if (iB > -1) {
                                if (iB == 2) {
                                    i = SDefine.jc;
                                } else if (iB == 1) {
                                    i = SDefine.iX;
                                }
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i).step(noticeConfig.a()).build());
                            }
                        }

                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.b
                        public void b(NoticeConfig noticeConfig, boolean z) {
                            if (PatchProxy.proxy(new Object[]{noticeConfig, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 227, new Class[]{NoticeConfig.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                                return;
                            }
                            DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.je).curpageId(noticeConfig.a()).curpageEventName(z ? SDefine.jk : SDefine.jj).build());
                            int iB = DialogUtils.b(noticeConfig);
                            int i = -1;
                            if (iB > -1) {
                                if (iB == 0) {
                                    i = 202;
                                } else if (iB == 2) {
                                    i = SDefine.jb;
                                } else if (iB == 1) {
                                    i = SDefine.iW;
                                }
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i).step(noticeConfig.a()).build());
                            }
                        }

                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.b
                        public void c(NoticeConfig noticeConfig) {
                            if (PatchProxy.proxy(new Object[]{noticeConfig}, this, changeQuickRedirect, false, 228, new Class[]{NoticeConfig.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.jm).curpageId(noticeConfig.a()).build());
                        }

                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.b
                        public void d(NoticeConfig noticeConfig) {
                            if (PatchProxy.proxy(new Object[]{noticeConfig}, this, changeQuickRedirect, false, 229, new Class[]{NoticeConfig.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.jn).curpageId(noticeConfig.a()).build());
                        }

                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.b
                        public void e(NoticeConfig noticeConfig) {
                            if (PatchProxy.proxy(new Object[]{noticeConfig}, this, changeQuickRedirect, false, 230, new Class[]{NoticeConfig.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.jl).curpageId(noticeConfig.a()).build());
                        }
                    });
                    MiCommplatform.access$700(MiCommplatform.this, MiCommplatform.appInfo);
                    SDKMessageManager.a().a(context);
                    MiFloatManager.getInstance().a(context);
                    MiMsgManager.a().a(context);
                    MiCommplatform.access$800(MiCommplatform.this, context);
                    d.a().a(true);
                    Logger.e(MiCommplatform.TAG, "end onUserAgreed");
                    MiCommplatform.access$900(MiCommplatform.this, MiCommplatform.sApplication, MiCommplatform.appInfo);
                } finally {
                    try {
                    } finally {
                    }
                }
            }
        });
    }

    public void queryOrderStatus(String str, QueryOrderCallback queryOrderCallback) {
        if (PatchProxy.proxy(new Object[]{str, queryOrderCallback}, this, changeQuickRedirect, false, 152, new Class[]{String.class, QueryOrderCallback.class}, Void.TYPE).isSupported) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Toast.makeText(getApplicationContext(), "查询订单号不能为空", 0).show();
        } else {
            HyUtils.a().execute(new QueryOrderStatusTask(getApplicationContext(), str, queryOrderCallback));
        }
    }

    public void sendToastMsg() {
        Handler handler;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.gP, new Class[0], Void.TYPE).isSupported || (handler = MainHandler) == null) {
            return;
        }
        handler.sendEmptyMessage(1);
    }

    public void setTouch(boolean z) {
        this.mTouch = z;
    }
}
