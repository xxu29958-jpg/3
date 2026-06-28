package com.xiaomi.gamecenter.sdk;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import android.util.Log;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.IGameCenterSDK;
import com.xiaomi.gamecenter.sdk.IServiceCallback;
import com.xiaomi.gamecenter.sdk.entry.ErrorInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.thread.AppExecutors;
import com.xiaomi.onetrack.util.aa;
import cz.msebera.android.httpclient.HttpStatus;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public class SDKConnection implements Handler.Callback {
    private static final String a = Logger.DEF_TAG + ".SDKConnection";
    private static final SDKConnection b = new SDKConnection();
    private static final int c = 1;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final int d = 2;
    private static final int e = 3;
    private static final int f = 4;
    private static final int g = 5;
    private static final int h = 6;
    private static final int i = 7;
    private static final int j = 8;
    private static final int k = 9;
    private static final long l = 4000;
    private static final long m = 4000;
    private static final long n = 5000;
    private volatile IGameCenterSDK o;
    private volatile CountDownLatch p;
    private Handler q;
    private Context r;
    private MiAppInfo s;
    private String t;
    private Callback u;
    private Intent v;
    private boolean w;
    private boolean x;
    private boolean y;
    private boolean z = false;
    private final IServiceCallback A = new IServiceCallback.Stub() { // from class: com.xiaomi.gamecenter.sdk.SDKConnection.1
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // com.xiaomi.gamecenter.sdk.IServiceCallback
        public void startActivity(String str, String str2, Bundle bundle) throws RemoteException {
            String str3;
            String str4;
            if (PatchProxy.proxy(new Object[]{str, str2, bundle}, this, changeQuickRedirect, false, 322, new Class[]{String.class, String.class, Bundle.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.d(SDKConnection.a, "startActivity: " + bundle);
            Logger.d(SDKConnection.a, "startActivity className: " + str2);
            Activity activityB = ServiceClient.b();
            Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
            bundle.setClassLoader(MiAppEntry.class.getClassLoader());
            intent.putExtras(bundle);
            intent.setClassName(str, str2);
            if (activityB != null) {
                activityB.startActivity(intent);
                str3 = SDKConnection.a;
                str4 = "startActivity_end";
            } else {
                intent.addFlags(268435456);
                SDKConnection.this.r.startActivity(intent);
                str3 = SDKConnection.a;
                str4 = "SDKConnection_startActivity_in_new_task_end";
            }
            Logger.i(str3, str4);
        }

        @Override // com.xiaomi.gamecenter.sdk.IServiceCallback
        public int startActivityForResult(String str, String str2, Bundle bundle) throws RemoteException {
            Exception exc;
            int i2 = 1;
            int i3 = 2;
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, bundle}, this, changeQuickRedirect, false, 323, new Class[]{String.class, String.class, Bundle.class}, Integer.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Integer) patchProxyResultProxy.result).intValue();
            }
            try {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fU).build());
                Logger.d(SDKConnection.a, "startActivityForResult: " + bundle);
                Logger.d(SDKConnection.a, "startActivityForResult className: " + str2);
                Activity activityB = ServiceClient.b();
                Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
                bundle.setClassLoader(MiAppEntry.class.getClassLoader());
                intent.putExtras(bundle);
                intent.setClassName(str, str2);
                if (activityB != null) {
                    activityB.startActivity(intent);
                    try {
                        Logger.i(SDKConnection.a, "startActivityForResult_end");
                        i3 = 1;
                    } catch (Exception e2) {
                        exc = e2;
                        Logger.i(SDKConnection.a, "startActivityForResult_error_ex:" + Log.getStackTraceString(exc));
                        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fX).build());
                        return i2;
                    }
                } else {
                    intent.addFlags(268435456);
                    SDKConnection.this.r.startActivity(intent);
                    try {
                        Logger.i(SDKConnection.a, "SDKConnection_startActivityForResult_in_new_task_end");
                    } catch (Exception e3) {
                        exc = e3;
                        i2 = i3;
                        Logger.i(SDKConnection.a, "startActivityForResult_error_ex:" + Log.getStackTraceString(exc));
                        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fX).build());
                        return i2;
                    }
                }
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i3 == 1 ? SDefine.fV : SDefine.fW).build());
                return i3;
            } catch (Exception e4) {
                exc = e4;
                i2 = -1;
            }
        }
    };
    private final ServiceConnection B = new ServiceConnection() { // from class: com.xiaomi.gamecenter.sdk.SDKConnection.2
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // android.content.ServiceConnection
        public void onBindingDied(ComponentName componentName) {
            if (PatchProxy.proxy(new Object[]{componentName}, this, changeQuickRedirect, false, 326, new Class[]{ComponentName.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.e(SDKConnection.a, "Service_onBindingDied");
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            if (PatchProxy.proxy(new Object[]{componentName, iBinder}, this, changeQuickRedirect, false, 325, new Class[]{ComponentName.class, IBinder.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.e(SDKConnection.a, "Service_Connected");
            SDKConnection.this.j();
            if (SDKConnection.this.w) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fQ).build());
                SDKConnection.this.w = false;
            }
            final IGameCenterSDK iGameCenterSDKAsInterface = IGameCenterSDK.Stub.asInterface(iBinder);
            if (iGameCenterSDKAsInterface != null) {
                AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.SDKConnection.2.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        ErrorInfo lastConnectError;
                        AnonymousClass2 anonymousClass2;
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 327, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        int iConnServiceNew = -1;
                        try {
                            try {
                                MiAppInfo.sServiceVerCode = SDKConnection.a(SDKConnection.this.r, Client.l);
                                iConnServiceNew = iGameCenterSDKAsInterface.ConnServiceNew(SDKConnection.this.s, SDKConnection.this.t);
                                if (iConnServiceNew == 0) {
                                    iGameCenterSDKAsInterface.registCallback(SDKConnection.this.A, SDKConnection.this.t);
                                    SDKConnection.this.o = iGameCenterSDKAsInterface;
                                } else if (iConnServiceNew == 2) {
                                    lastConnectError = iGameCenterSDKAsInterface.getLastConnectError(SDKConnection.this.s.getAppId());
                                    if (lastConnectError != null) {
                                        anonymousClass2 = AnonymousClass2.this;
                                        SDKConnection.this.a(lastConnectError);
                                    } else {
                                        SDKConnection.this.k();
                                    }
                                } else {
                                    lastConnectError = iGameCenterSDKAsInterface.getLastConnectError(SDKConnection.this.s.getAppId());
                                    if (lastConnectError != null) {
                                        anonymousClass2 = AnonymousClass2.this;
                                        SDKConnection.this.a(lastConnectError);
                                    } else {
                                        SDKConnection.this.l();
                                    }
                                }
                                Logger.i(SDKConnection.a, "Service_Connected_Result=" + iConnServiceNew);
                                if (SDKConnection.this.p != null) {
                                    SDKConnection.this.p.countDown();
                                }
                                if (iConnServiceNew != 0) {
                                    SDKConnection.g(SDKConnection.this);
                                }
                            } catch (Exception e2) {
                                Logger.e(SDKConnection.a, Logger.getStackTraceString(e2));
                                if (SDKConnection.this.p != null) {
                                    SDKConnection.this.p.countDown();
                                }
                                if (iConnServiceNew != 0) {
                                    SDKConnection.g(SDKConnection.this);
                                }
                            }
                        } catch (Throwable th) {
                            if (SDKConnection.this.p != null) {
                                SDKConnection.this.p.countDown();
                            }
                            if (iConnServiceNew != 0) {
                                SDKConnection.g(SDKConnection.this);
                            }
                            throw th;
                        }
                    }
                });
                return;
            }
            Logger.i(SDKConnection.a, "Service_Connected_SDK_is_null");
            if (SDKConnection.this.p != null) {
                SDKConnection.this.p.countDown();
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            if (PatchProxy.proxy(new Object[]{componentName}, this, changeQuickRedirect, false, 324, new Class[]{ComponentName.class}, Void.TYPE).isSupported) {
                return;
            }
            SDKConnection.this.j();
            SDKConnection.this.o = null;
            Logger.e(SDKConnection.a, "Service_DisConnected");
        }
    };

    public interface Callback {
        void connected(IGameCenterSDK iGameCenterSDK);

        void onConnectFailed(boolean z);

        void onSignFailed();

        void onTimeout();

        void onTimeoutCanceled();
    }

    SDKConnection() {
    }

    public static int a(boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, HttpStatus.SC_MULTIPLE_CHOICES, new Class[]{Boolean.TYPE}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : b(z) != null ? 0 : -2;
    }

    static long a(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 299, new Class[]{Context.class, String.class}, Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        try {
            return Build.VERSION.SDK_INT >= 28 ? context.getPackageManager().getPackageInfo(str, 0).getLongVersionCode() : r9.versionCode;
        } catch (Exception unused) {
            return 0L;
        }
    }

    public static SDKConnection a() {
        return b;
    }

    public static boolean a(Activity activity) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity}, null, changeQuickRedirect, true, 319, new Class[]{Activity.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        Intent intent = new Intent();
        try {
            intent.setComponent(new ComponentName(Client.l, "com.xiaomi.gamecenter.sdk.ui.EntryActivity"));
            intent.setAction("com.xiaomi.gamecenter.sdk.service.START");
            activity.startActivity(intent);
            Thread.sleep(500L);
            return true;
        } catch (Exception e2) {
            Logger.e(Logger.DEF_TAG, "startActivity_fail_ex:" + Log.getStackTraceString(e2));
            return false;
        }
    }

    public static int b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 301, new Class[0], Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : b(false) != null ? 0 : -2;
    }

    public static IGameCenterSDK b(boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, HttpStatus.SC_NOT_MODIFIED, new Class[]{Boolean.TYPE}, IGameCenterSDK.class);
        return patchProxyResultProxy.isSupported ? (IGameCenterSDK) patchProxyResultProxy.result : a().a(z, false, false);
    }

    public static int c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 302, new Class[0], Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : e() != null ? 0 : -2;
    }

    public static IGameCenterSDK d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 303, new Class[0], IGameCenterSDK.class);
        return patchProxyResultProxy.isSupported ? (IGameCenterSDK) patchProxyResultProxy.result : a().a(false, false, false);
    }

    public static IGameCenterSDK e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, HttpStatus.SC_USE_PROXY, new Class[0], IGameCenterSDK.class);
        return patchProxyResultProxy.isSupported ? (IGameCenterSDK) patchProxyResultProxy.result : a().a(false, true, true);
    }

    static /* synthetic */ void g(SDKConnection sDKConnection) {
        if (PatchProxy.proxy(new Object[]{sDKConnection}, null, changeQuickRedirect, true, 320, new Class[]{SDKConnection.class}, Void.TYPE).isSupported) {
            return;
        }
        sDKConnection.p();
    }

    static /* synthetic */ void h(SDKConnection sDKConnection) {
        if (PatchProxy.proxy(new Object[]{sDKConnection}, null, changeQuickRedirect, true, 321, new Class[]{SDKConnection.class}, Void.TYPE).isSupported) {
            return;
        }
        sDKConnection.o();
    }

    private void n() {
        Handler handler;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, HttpStatus.SC_TEMPORARY_REDIRECT, new Class[0], Void.TYPE).isSupported || (handler = this.q) == null) {
            return;
        }
        handler.removeMessages(7);
        this.q.sendEmptyMessageDelayed(7, n);
    }

    private void o() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 309, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        String str = a;
        Logger.e(str, "disconnect begin to wait");
        synchronized (SDKConnection.class) {
            Logger.e(str, "disconnect wait end");
            if (this.o == null) {
                return;
            }
            this.q.removeCallbacksAndMessages(null);
            try {
                this.r.unbindService(this.B);
            } catch (Throwable th) {
                Logger.e(a, "disconnect unbindService error:" + th.getMessage());
            }
            try {
                this.o.unregistCallBack(this.A, this.t);
            } catch (Throwable th2) {
                Logger.e(a, "disconnect unregistCallBack error:" + th2.getMessage());
            }
            this.o = null;
            Intent intent = new Intent(Client.l);
            intent.setPackage(Client.l);
            boolean zStopService = this.r.stopService(intent);
            String str2 = a;
            Logger.e(str2, "disconnect:" + zStopService);
            Logger.e(str2, "disconnect end");
        }
    }

    private void p() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 310, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            this.r.unbindService(this.B);
        } catch (IllegalArgumentException e2) {
            Logger.e(">>>>", "tryUnbindService:" + Log.getStackTraceString(e2));
        }
    }

    public IGameCenterSDK a(boolean z, boolean z2, boolean z3) {
        StringBuilder sb;
        Object[] objArr = {new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0), new Byte(z3 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Boolean.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 306, new Class[]{cls, cls, cls}, IGameCenterSDK.class);
        if (patchProxyResultProxy.isSupported) {
            return (IGameCenterSDK) patchProxyResultProxy.result;
        }
        String str = a;
        if (z3) {
            sb = new StringBuilder("getSdk_report=");
            sb.append(z2);
            sb.append("|silent=");
            sb.append(z);
            Logger.e(str, sb.toString());
        } else {
            sb = new StringBuilder("getSdk_report=");
            sb.append(z2);
            sb.append("|silent=");
            sb.append(z);
            Logger.i(str, sb.toString());
        }
        synchronized (SDKConnection.class) {
            if (z3) {
                Logger.e(a, "getSdk_internal_report=" + z2);
            } else {
                Logger.i(a, "getSdk_internal_report=" + z2);
            }
            this.w = z2;
            this.x = z;
            this.y = z3;
            if (this.q == null) {
                this.q = new Handler(Looper.getMainLooper(), this);
            }
            if (this.o != null) {
                Logger.i(a, "getSdk_sdk_exist");
                n();
                return this.o;
            }
            if (this.r == null) {
                throw new IllegalArgumentException("must call SDKConnection.getInstance().setAppContext(Context context);");
            }
            if (this.w) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fL).build());
            }
            Intent intent = new Intent(Client.l);
            this.v = intent;
            intent.setPackage(Client.l);
            g();
            boolean zBindService = this.r.bindService(this.v, this.B, 1);
            String str2 = a;
            Logger.i(str2, "getSdk_bindService_return:" + zBindService);
            if (this.w) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(zBindService ? SDefine.fM : SDefine.fN).build());
            }
            try {
                if (this.o == null) {
                    Logger.i(str2, "getSdk_start_to_wait");
                    this.p = new CountDownLatch(1);
                    this.p.await(8500L, TimeUnit.MILLISECONDS);
                }
            } catch (InterruptedException | NullPointerException e2) {
                Logger.i(a, "getSdk_await_error:" + e2.getMessage());
            }
            String str3 = a;
            Logger.i(str3, "getSdk_wait_end");
            if (this.o != null) {
                Logger.i(str3, "sdk_connect_success");
                j();
                Callback callback = this.u;
                if (callback != null) {
                    callback.connected(this.o);
                }
            } else {
                Logger.i(str3, "sdk_connect_fail");
            }
            if (this.o == null || z) {
                Handler handler = this.q;
                if (handler != null && !z) {
                    handler.sendEmptyMessage(6);
                }
            } else {
                j();
                n();
            }
            this.p = null;
            return this.o;
        }
    }

    public void a(Context context, MiAppInfo miAppInfo, int i2, Callback callback) {
        if (PatchProxy.proxy(new Object[]{context, miAppInfo, new Integer(i2), callback}, this, changeQuickRedirect, false, 298, new Class[]{Context.class, MiAppInfo.class, Integer.TYPE, Callback.class}, Void.TYPE).isSupported) {
            return;
        }
        this.r = context.getApplicationContext();
        this.s = miAppInfo;
        this.t = String.valueOf(i2);
        this.u = callback;
    }

    public void a(ErrorInfo errorInfo) {
        if (PatchProxy.proxy(new Object[]{errorInfo}, this, changeQuickRedirect, false, 317, new Class[]{ErrorInfo.class}, Void.TYPE).isSupported || this.q == null) {
            return;
        }
        Message message = new Message();
        message.what = 8;
        message.obj = errorInfo;
        this.q.sendMessage(message);
    }

    public void c(boolean z) {
        this.z = z;
    }

    public void f() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 308, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            if (b(true) != null) {
                b(false).ConnServiceNew(this.s, this.t);
            }
        } catch (Exception unused) {
        }
    }

    public void g() {
        Handler handler;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 311, new Class[0], Void.TYPE).isSupported || (handler = this.q) == null) {
            return;
        }
        handler.sendMessageDelayed(handler.obtainMessage(9), 4000L);
    }

    public void h() {
        Handler handler;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 312, new Class[0], Void.TYPE).isSupported || (handler = this.q) == null) {
            return;
        }
        handler.removeMessages(9);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        Context context;
        String str;
        Toast toastMakeText;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 318, new Class[]{Message.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        switch (message.what) {
            case 1:
                Logger.e(a, "CONNECT_TIME_OUT");
                boolean z = (this.x || this.u == null) ? false : true;
                if (this.w) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fP).build());
                    this.w = false;
                }
                if (this.p != null) {
                    this.p.countDown();
                }
                if (this.o != null) {
                    return true;
                }
                if (z) {
                    this.u.onTimeout();
                }
                return false;
            case 2:
                Callback callback = this.u;
                if (callback != null) {
                    callback.onTimeoutCanceled();
                }
                return false;
            case 3:
                context = this.r;
                str = "网络错误，请检查网络设置";
                toastMakeText = Toast.makeText(context, str, 1);
                toastMakeText.show();
                return false;
            case 4:
                Callback callback2 = this.u;
                if (callback2 != null) {
                    callback2.onSignFailed();
                }
                return false;
            case 5:
                boolean z2 = (this.x || this.u == null) ? false : true;
                boolean z3 = this.y;
                if (this.p != null) {
                    this.p.countDown();
                }
                if (this.o != null) {
                    return true;
                }
                if (z2) {
                    this.u.onConnectFailed(z3);
                }
                return false;
            case 6:
                context = this.r;
                str = "《游戏服务》连接失败，请重试";
                toastMakeText = Toast.makeText(context, str, 1);
                toastMakeText.show();
                return false;
            case 7:
                if (this.z) {
                    AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.SDKConnection.3
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // java.lang.Runnable
                        public void run() {
                            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 328, new Class[0], Void.TYPE).isSupported) {
                                return;
                            }
                            SDKConnection.h(SDKConnection.this);
                        }
                    });
                } else {
                    n();
                }
                return false;
            case 8:
                ErrorInfo errorInfo = (ErrorInfo) message.obj;
                toastMakeText = Toast.makeText(this.r, "《游戏服务》连接失败，错误代码：" + errorInfo.getErrorCode() + aa.b + errorInfo.getMsg(), 1);
                toastMakeText.show();
                return false;
            case 9:
                if (this.o != null) {
                    if (this.p != null) {
                        this.p.countDown();
                    }
                    return true;
                }
                i();
                boolean zBindService = this.r.bindService(this.v, this.B, 1);
                String str2 = a;
                Logger.i(str2, "retry_bindService_return:" + zBindService);
                if (this.w) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(zBindService ? SDefine.fO : SDefine.fT).build());
                }
                if (!zBindService) {
                    j();
                    Logger.e(str2, "CONNECT_RETRY_FAIL");
                    Handler handler = this.q;
                    handler.sendMessage(handler.obtainMessage(5));
                }
                return false;
            default:
                return false;
        }
    }

    public void i() {
        Handler handler;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 313, new Class[0], Void.TYPE).isSupported || (handler = this.q) == null) {
            return;
        }
        handler.sendMessageDelayed(handler.obtainMessage(1), 4000L);
    }

    public void j() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 314, new Class[0], Void.TYPE).isSupported || this.q == null) {
            return;
        }
        h();
        this.q.removeMessages(1);
        Handler handler = this.q;
        handler.sendMessageAtFrontOfQueue(handler.obtainMessage(2));
    }

    public void k() {
        Handler handler;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 315, new Class[0], Void.TYPE).isSupported || (handler = this.q) == null) {
            return;
        }
        handler.sendEmptyMessage(3);
    }

    public void l() {
        Handler handler;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 316, new Class[0], Void.TYPE).isSupported || (handler = this.q) == null) {
            return;
        }
        handler.sendEmptyMessage(4);
    }
}
