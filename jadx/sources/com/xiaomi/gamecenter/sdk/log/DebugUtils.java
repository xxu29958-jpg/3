package com.xiaomi.gamecenter.sdk.log;

import android.content.ContentResolver;
import android.content.Context;
import android.content.SharedPreferences;
import android.provider.Settings;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;

/* JADX INFO: loaded from: classes3.dex */
public class DebugUtils {
    private static final String a = "set_sp";
    private static final String b = "new_test_key";
    private static boolean c;
    public static ChangeQuickRedirect changeQuickRedirect;
    private static boolean d;

    public static void a(Context context) {
        SharedPreferences sharedPreferences;
        boolean z = true;
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 885, new Class[]{Context.class}, Void.TYPE).isSupported || (sharedPreferences = context.getSharedPreferences(a, 0)) == null) {
            return;
        }
        try {
            int i = sharedPreferences.getInt(b, -1);
            if (i == -1) {
                ContentResolver contentResolver = context.getContentResolver();
                int i2 = contentResolver != null ? Settings.Global.getInt(contentResolver, "com.xiaomi.gamecenter.sdk.oauth.jar.debugmode", 0) : 0;
                if (i2 == 1 || i2 == 2) {
                    d = true;
                    if (i2 != 2) {
                        z = false;
                    }
                    c = z;
                }
                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                editorEdit.putInt(b, i2);
                editorEdit.apply();
            } else if (i == 1 || i == 2) {
                d = true;
                if (i != 2) {
                    z = false;
                }
                c = z;
            }
            Logger.setLog(d);
            Logger.e("check test : " + c);
            Logger.e("check log : " + a());
        } catch (Exception unused) {
        }
    }

    public static boolean a() {
        return d;
    }

    public static void b(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 886, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        d = true;
        Logger.setLog(true);
        Logger.e("check log : " + d);
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(a, 0).edit();
        editorEdit.putInt(b, 1);
        editorEdit.apply();
    }

    public static boolean b() {
        return c;
    }

    public static void c(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 887, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        c = true;
        Logger.e("check test : true");
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(a, 0).edit();
        editorEdit.putInt(b, 2);
        editorEdit.apply();
    }
}
