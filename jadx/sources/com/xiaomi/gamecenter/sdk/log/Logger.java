package com.xiaomi.gamecenter.sdk.log;

import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class Logger {
    public static String DEF_TAG = "MiGameSDK";
    public static ChangeQuickRedirect changeQuickRedirect;
    private static boolean log;

    private static void addRuntimeLog(String str, String str2, String str3) {
        if (PatchProxy.proxy(new Object[]{str, str2, str3}, null, changeQuickRedirect, true, 905, new Class[]{String.class, String.class, String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str3)) {
            return;
        }
        String str4 = new SimpleDateFormat("HH:mm:ss:SSS", Locale.getDefault()).format(new Date());
        d.a().b(LogConfig.b(), "", str4 + ":" + str + ":" + str2 + ":" + str3);
    }

    public static void d(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 901, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        d(DEF_TAG, str);
    }

    public static void d(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 900, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        if (log) {
            Log.d(str, str2);
        }
        addRuntimeLog(str, "", str2);
    }

    public static void e(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 903, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        e(DEF_TAG, str);
    }

    public static void e(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 902, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Log.e(str, str2);
        addRuntimeLog(str, "", str2);
    }

    public static String getStackTraceString(Throwable th) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{th}, null, changeQuickRedirect, true, 904, new Class[]{Throwable.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : Log.getStackTraceString(th);
    }

    public static void i(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 899, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        i(DEF_TAG, str);
    }

    public static void i(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 898, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        if (log) {
            Log.i(str, str2);
        }
        addRuntimeLog(str, "", str2);
    }

    public static void setLog(boolean z) {
        log = z;
    }
}
