package com.xiaomi.gamecenter.sdk.id;

import android.app.Application;
import android.content.Context;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class XMPassportSettings {
    private static String a;
    private static String b;
    private static volatile String c;
    public static ChangeQuickRedirect changeQuickRedirect;
    private static volatile String d;
    private static boolean e;
    private static volatile Application f;
    private static Object g = new Object();

    public static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 853, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (f != null) {
            a = a(f, a);
        }
        return a;
    }

    public static String a(Context context, String str) {
        String strA;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 857, new Class[]{Context.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (AppInfoUserAgentUtil.a(str)) {
            return str;
        }
        synchronized (g) {
            strA = new AppInfoUserAgentUtil(context, str).a();
        }
        return strA;
    }

    public static synchronized void a(Application application) {
        if (PatchProxy.proxy(new Object[]{application}, null, changeQuickRedirect, true, 855, new Class[]{Application.class}, Void.TYPE).isSupported) {
            return;
        }
        if (application == null) {
            throw new IllegalArgumentException("application == null");
        }
        f = application;
    }

    public static void a(String str) {
        a = str;
    }

    public static void a(boolean z) {
        e = z;
    }

    public static String b() {
        return b;
    }

    public static synchronized void b(Application application) {
        if (PatchProxy.proxy(new Object[]{application}, null, changeQuickRedirect, true, 856, new Class[]{Application.class}, Void.TYPE).isSupported) {
            return;
        }
        if (application == null) {
            throw new IllegalArgumentException("application == null");
        }
        if (f == null) {
            f = application;
        }
    }

    public static void b(String str) {
        b = str;
    }

    public static synchronized String c() {
        return c;
    }

    public static synchronized void c(String str) {
        c = str;
    }

    public static synchronized String d() {
        return d;
    }

    public static synchronized void d(String str) {
        d = str;
    }

    public static synchronized Application e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 854, new Class[0], Application.class);
        if (patchProxyResultProxy.isSupported) {
            return (Application) patchProxyResultProxy.result;
        }
        if (e && f == null) {
            throw new IllegalStateException("getApplicationContext should be called after setApplicationContext() or ensureApplicationContext()");
        }
        return f;
    }
}
