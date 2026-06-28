package com.xiaomi.gamecenter.sdk;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.WindowManager;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.utils.MD5;
import com.xiaomi.gamecenter.sdk.utils.OSUtils;
import java.util.TimeZone;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class GeneralStatInfo {
    private static String a;
    private static String b;
    private static String c;
    public static ChangeQuickRedirect changeQuickRedirect;
    private static String d;
    private static String e;
    private static String f;
    private static String g;
    private static long h;

    public static String a() {
        return g;
    }

    public static void a(long j) {
        h = j;
    }

    public static void a(Context context) {
        String str;
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 33, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        try {
            a = Build.MODEL;
            b = Build.VERSION.RELEASE;
            OSUtils.ROM romA = OSUtils.a();
            StringBuilder sb = new StringBuilder();
            sb.append(romA.name());
            String str2 = "";
            if (romA.getBaseVersion() < 0) {
                str = "";
            } else {
                str = "|" + romA.getBaseVersion();
            }
            sb.append(str);
            if (romA.getVersion() != null) {
                str2 = "|" + romA.getVersion();
            }
            sb.append(str2);
            c = sb.toString();
            d = context.getResources().getConfiguration().locale.getLanguage();
            TimeZone.getDefault();
            e = Client.i(context);
            WindowManager windowManager = (WindowManager) context.getSystemService("window");
            DisplayMetrics displayMetrics = new DisplayMetrics();
            windowManager.getDefaultDisplay().getMetrics(displayMetrics);
            int i = displayMetrics.widthPixels;
            String str3 = displayMetrics.heightPixels + "x" + i;
            String str4 = Build.SERIAL;
            String strA = !TextUtils.isEmpty(str4) ? MD5.a(str4) : null;
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("resolution", str3);
                jSONObject.put("packageName", context.getPackageName());
                jSONObject.put("serialMd5", strA);
            } catch (JSONException unused) {
            }
            f = jSONObject.toString();
            g = UUID.randomUUID().toString();
        } catch (Throwable unused2) {
        }
    }

    public static long b() {
        return h;
    }

    public static String c() {
        return f;
    }

    public static String d() {
        return e;
    }

    public static String e() {
        return a;
    }

    public static String f() {
        return b;
    }

    public static String g() {
        return c;
    }

    public static String h() {
        return d;
    }
}
