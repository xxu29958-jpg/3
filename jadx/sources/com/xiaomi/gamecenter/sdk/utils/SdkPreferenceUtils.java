package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class SdkPreferenceUtils {
    public static final String a = "update_info_cache";
    public static final String b = "pref_update_info";
    private static final String c = "pref_sdk";
    public static ChangeQuickRedirect changeQuickRedirect;

    static /* synthetic */ SharedPreferences a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1976, new Class[]{Context.class}, SharedPreferences.class);
        return patchProxyResultProxy.isSupported ? (SharedPreferences) patchProxyResultProxy.result : b(context);
    }

    public static String a(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 1969, new Class[]{Context.class, String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : (context == null || TextUtils.isEmpty(str)) ? "" : b(context).getString(str, "");
    }

    public static String a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1973, new Class[]{String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : MiCommplatform.getApplicationContext().getSharedPreferences(b, 0).getString(str, null);
    }

    public static void a() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1974, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        MiCommplatform.getApplicationContext().getSharedPreferences(b, 0).edit().clear().apply();
    }

    public static void a(final Context context, final String str, final long j) {
        if (PatchProxy.proxy(new Object[]{context, str, new Long(j)}, null, changeQuickRedirect, true, 1970, new Class[]{Context.class, String.class, Long.TYPE}, Void.TYPE).isSupported || context == null || TextUtils.isEmpty(str)) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.SdkPreferenceUtils.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1978, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SharedPreferences.Editor editorEdit = SdkPreferenceUtils.a(context).edit();
                editorEdit.putLong(str, j);
                editorEdit.commit();
            }
        });
    }

    public static void a(final Context context, final String str, final String str2) {
        if (PatchProxy.proxy(new Object[]{context, str, str2}, null, changeQuickRedirect, true, 1968, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported || context == null || TextUtils.isEmpty(str)) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.SdkPreferenceUtils.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1977, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                SharedPreferences.Editor editorEdit = SdkPreferenceUtils.a(context).edit();
                editorEdit.putString(str, str2);
                editorEdit.commit();
            }
        });
    }

    public static void a(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 1975, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = MiCommplatform.getApplicationContext().getSharedPreferences(b, 0).edit();
        editorEdit.putString(str, str2);
        editorEdit.apply();
    }

    public static long b(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 1971, new Class[]{Context.class, String.class}, Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        if (context == null || TextUtils.isEmpty(str)) {
            return 0L;
        }
        return b(context).getLong(str, 0L);
    }

    private static SharedPreferences b(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1972, new Class[]{Context.class}, SharedPreferences.class);
        return patchProxyResultProxy.isSupported ? (SharedPreferences) patchProxyResultProxy.result : context.getSharedPreferences(c, 4);
    }
}
