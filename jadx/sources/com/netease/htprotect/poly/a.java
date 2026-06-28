package com.netease.htprotect.poly;

import android.content.Context;
import android.text.TextUtils;
import com.netease.htprotect.HTPCallback;
import com.netease.htprotect.d.b;
import com.netease.mobsec.sdk.oaid.OaidHelper;
import com.netease.mobsec.vt.ViewTracker;
import com.netease.mobsec.xt.ClickHelper;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static volatile String a;
    private static volatile String b;
    private static volatile HTPCallback c;

    public static void c(final Context context) {
        new Thread(new Runnable() { // from class: com.netease.htprotect.poly.a.1
            @Override // java.lang.Runnable
            public final void run() {
                String unused = a.b = OaidHelper.getOaid(context);
                String unused2 = a.a = com.netease.htprotect.a.a.a(context);
            }
        }).start();
    }

    public static String d() {
        String str = a;
        return (TextUtils.isEmpty(str) || str.length() != 36) ? false : str.matches("^[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}$") ? a : "";
    }

    public static int e() {
        return ClickHelper.get().startHook();
    }

    public static String f() {
        return ClickHelper.get().getClickInfos();
    }

    public static byte[] g(byte[] bArr, String str, HashMap<String, String> map, int i, int i2) {
        return i == 1 ? b.a(bArr, str, map, i2) : b.b(bArr, str, map, i2);
    }

    public static byte[] h(String str, HashMap<String, String> map, int i, int i2) {
        return i == 1 ? b.a(str, map, i2) : b.b(str, map, i2);
    }

    public static String i() {
        String str = b;
        boolean z = false;
        if (!TextUtils.isEmpty(str) && str.length() >= 16 && !str.startsWith("00000000")) {
            z = true;
        }
        return z ? b : "";
    }

    public static String j() {
        return ViewTracker.getData();
    }

    public static void s(HTPCallback hTPCallback) {
        c = hTPCallback;
    }

    public static void y(int i, String str) {
        if (c != null) {
            c.onReceive(i, str);
        }
    }
}
