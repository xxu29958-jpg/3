package com.xiaomi.gamecenter.sdk.anti;

import android.app.Activity;
import android.content.Context;
import com.xiaomi.gamecenter.sdk.anti.AppAntiStateChangeListener;
import com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.anti.core.BaseAppStateWatcherImp;
import com.xiaomi.gamecenter.sdk.anti.core.DefaultAppStateInterceptor;
import com.xiaomi.gamecenter.sdk.anti.core.d;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import cz.msebera.android.httpclient.HttpStatus;

/* JADX INFO: loaded from: classes3.dex */
public class MiAntiSDK {
    public static final String a = "MiAntiSDK";
    public static ChangeQuickRedirect changeQuickRedirect;

    public static void a() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 403, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        d.a().b();
    }

    public static void a(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, null, changeQuickRedirect, true, HttpStatus.SC_PRECONDITION_FAILED, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(activity);
    }

    public static void a(DeviceInfo deviceInfo) {
        if (PatchProxy.proxy(new Object[]{deviceInfo}, null, changeQuickRedirect, true, HttpStatus.SC_PROXY_AUTHENTICATION_REQUIRED, new Class[]{DeviceInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(deviceInfo);
    }

    public static void a(GameInfo gameInfo) {
        if (PatchProxy.proxy(new Object[]{gameInfo}, null, changeQuickRedirect, true, 404, new Class[]{GameInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(gameInfo);
    }

    public static void a(UserInfo userInfo) {
        if (PatchProxy.proxy(new Object[]{userInfo}, null, changeQuickRedirect, true, HttpStatus.SC_CONFLICT, new Class[]{UserInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(userInfo);
    }

    public static <T extends BaseAppStateWatcherImp> void a(T t) {
        if (PatchProxy.proxy(new Object[]{t}, null, changeQuickRedirect, true, HttpStatus.SC_REQUESTED_RANGE_NOT_SATISFIABLE, new Class[]{BaseAppStateWatcherImp.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(t);
    }

    public static <T extends DefaultAppStateInterceptor> void a(T t) {
        if (PatchProxy.proxy(new Object[]{t}, null, changeQuickRedirect, true, HttpStatus.SC_EXPECTATION_FAILED, new Class[]{DefaultAppStateInterceptor.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(t);
    }

    public static void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 400, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(str);
    }

    public static void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 402, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        d.a().a(z);
    }

    public static boolean a(Context context, String str, AppAntiStateChangeListener.a aVar) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str, aVar}, null, changeQuickRedirect, true, 399, new Class[]{Context.class, String.class, AppAntiStateChangeListener.a.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        a.a().a(context);
        return d.a().a(context, str, aVar);
    }

    public static GameInfo b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, HttpStatus.SC_METHOD_NOT_ALLOWED, new Class[0], GameInfo.class);
        return patchProxyResultProxy.isSupported ? (GameInfo) patchProxyResultProxy.result : d.a().h();
    }

    public static void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 401, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().b(str);
    }

    public static DeviceInfo c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, HttpStatus.SC_NOT_ACCEPTABLE, new Class[0], DeviceInfo.class);
        return patchProxyResultProxy.isSupported ? (DeviceInfo) patchProxyResultProxy.result : d.a().i();
    }

    public static void c(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, HttpStatus.SC_REQUEST_TOO_LONG, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().c(str);
    }

    public static UserInfo d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, HttpStatus.SC_REQUEST_TIMEOUT, new Class[0], UserInfo.class);
        return patchProxyResultProxy.isSupported ? (UserInfo) patchProxyResultProxy.result : d.a().k();
    }

    public static void d(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, HttpStatus.SC_REQUEST_URI_TOO_LONG, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        d.a().d(str);
    }

    public static String e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, HttpStatus.SC_GONE, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : d.a().d();
    }

    public static Activity f() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, HttpStatus.SC_LENGTH_REQUIRED, new Class[0], Activity.class);
        return patchProxyResultProxy.isSupported ? (Activity) patchProxyResultProxy.result : d.a().e();
    }

    public static void g() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, HttpStatus.SC_UNSUPPORTED_MEDIA_TYPE, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        d.a().c();
    }
}
