package com.xiaomi.gamecenter.sdk;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class ChannelPreference {
    public static final String a = "channel";
    public static final String b = "imei";
    private static final String c = "pref_first_channel";
    public static ChangeQuickRedirect changeQuickRedirect;

    private static SharedPreferences a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 3, new Class[]{Context.class}, SharedPreferences.class);
        return patchProxyResultProxy.isSupported ? (SharedPreferences) patchProxyResultProxy.result : context.getSharedPreferences(c, 4);
    }

    public static String a(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 2, new Class[]{Context.class, String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : (context == null || TextUtils.isEmpty(str)) ? "" : a(context).getString(str, "");
    }

    public static void a(Context context, String str, String str2) {
        if (PatchProxy.proxy(new Object[]{context, str, str2}, null, changeQuickRedirect, true, 1, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported || context == null || TextUtils.isEmpty(str)) {
            return;
        }
        if (a.equals(str)) {
            if (!TextUtils.isEmpty(a(context, str)) || TextUtils.isEmpty(str2)) {
                return;
            }
            if (!"meng_100_1_android".equals(str2) && str2.startsWith("meng_100_")) {
                return;
            }
        }
        SharedPreferences.Editor editorEdit = a(context).edit();
        editorEdit.putString(str, str2);
        editorEdit.apply();
    }
}
