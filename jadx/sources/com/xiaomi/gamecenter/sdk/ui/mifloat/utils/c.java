package com.xiaomi.gamecenter.sdk.ui.mifloat.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuInfo;
import com.xiaomi.gamecenter.sdk.utils.DisplayUtils;
import com.xiaomi.gamecenter.sdk.utils.j;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    public static final String a = "mifloat_menu_";
    private static final String b = Logger.DEF_TAG + ".MiFloatUtils";
    private static final String c = "misdk_float_";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "x_";
    private static final String e = "y_";
    private static final String f = "hide_mifloat";
    private static final String g = "is_hide_prompt";

    private c() {
    }

    public static MiFloatMenuInfo a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1621, new Class[]{String.class}, MiFloatMenuInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiFloatMenuInfo) patchProxyResultProxy.result;
        }
        String strA = j.c().a(a + str);
        if (TextUtils.isEmpty(strA)) {
            return null;
        }
        try {
            String str2 = new String(com.xiaomi.gamecenter.sdk.utils.a.a(strA), "UTF-8");
            JSONObject jSONObject = new JSONObject(str2);
            Logger.d(b, "Menu Info decode=".concat(str2));
            return MiFloatMenuInfo.a(jSONObject);
        } catch (Exception unused) {
            return null;
        }
    }

    public static MiFloatPosition a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1611, new Class[]{Context.class}, MiFloatPosition.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiFloatPosition) patchProxyResultProxy.result;
        }
        SharedPreferences sharedPreferencesI = i(context);
        int i = context.getResources().getConfiguration().orientation;
        int i2 = sharedPreferencesI.getInt(d + i, 0);
        int iA = sharedPreferencesI.getInt(e + i, 0);
        if (iA == 0) {
            iA = DisplayUtils.a(context, 60.0f);
        }
        MiFloatPosition miFloatPosition = new MiFloatPosition();
        miFloatPosition.a(i2);
        miFloatPosition.b(iA);
        Logger.d(b, "loadPosition " + miFloatPosition);
        return miFloatPosition;
    }

    public static void a(Context context, MiFloatPosition miFloatPosition) {
        if (PatchProxy.proxy(new Object[]{context, miFloatPosition}, null, changeQuickRedirect, true, 1610, new Class[]{Context.class, MiFloatPosition.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = i(context).edit();
        int i = context.getResources().getConfiguration().orientation;
        editorEdit.putInt(d + i, miFloatPosition.a());
        editorEdit.putInt(e + i, miFloatPosition.b());
        Logger.d(b, "savePositon " + miFloatPosition);
        editorEdit.commit();
    }

    public static void a(String str, String str2) throws Throwable {
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 1620, new Class[]{String.class, String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str)) {
            return;
        }
        Logger.d(b, "Menu Info encode=" + str2);
        j.c().b(a + str, str2);
        j.c().a();
    }

    public static void b(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1612, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = i(context).edit();
        int i = context.getResources().getConfiguration().orientation;
        editorEdit.remove(d + i);
        editorEdit.remove(e + i);
        editorEdit.commit();
    }

    public static void c(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1613, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = i(context).edit();
        editorEdit.putBoolean(f, true);
        editorEdit.commit();
    }

    public static void d(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1614, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = i(context).edit();
        editorEdit.remove(f);
        editorEdit.commit();
    }

    public static boolean e(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1615, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : i(context).getBoolean(f, false);
    }

    public static void f(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1616, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = i(context).edit();
        editorEdit.putBoolean(g, true);
        editorEdit.commit();
    }

    public static boolean g(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1617, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : i(context).getBoolean(g, false);
    }

    public static void h(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1618, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        SharedPreferences.Editor editorEdit = i(context).edit();
        editorEdit.remove(g);
        editorEdit.commit();
    }

    private static SharedPreferences i(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1619, new Class[]{Context.class}, SharedPreferences.class);
        return patchProxyResultProxy.isSupported ? (SharedPreferences) patchProxyResultProxy.result : context.getSharedPreferences(c, 0);
    }
}
