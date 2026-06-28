package com.xiaomi.onetrack.util;

import android.content.ContentResolver;
import android.content.Context;
import android.os.Build;
import android.os.Process;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.api.am;
import java.lang.reflect.Method;
import java.util.Locale;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes3.dex */
public class r {
    public static final int a = 33;
    public static final int b = 29;
    public static final int c = 25;
    public static final int d = 24;
    public static final int e = 23;
    public static final int f = 22;
    public static final int g = 21;
    public static final int h = 19;
    public static final int i = 17;
    public static final int j = 28;
    public static final int k = 2;
    public static final int l = 4;
    private static final String m = "OsUtil";
    private static Class n = null;
    private static Method o = null;
    private static Boolean p = null;
    private static final String q = "";
    private static Method r;
    private static boolean s;
    private static String t;
    private static boolean u;
    private static int v;
    private static boolean w;
    private static String x;

    static {
        try {
            r = Class.forName("android.os.SystemProperties").getMethod(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, String.class);
        } catch (Throwable th) {
            q.b(m, "sGetProp init failed ex: " + th.getMessage());
        }
    }

    public static void a() {
        if (w) {
            return;
        }
        w = true;
        try {
            n = Class.forName("miui.os.Build");
        } catch (Throwable th) {
            q.b(m, "sMiuiBuild init failed ex: " + th.getMessage());
        }
        try {
            Method declaredMethod = Class.forName("android.provider.MiuiSettings$Secure").getDeclaredMethod("isUserExperienceProgramEnable", ContentResolver.class);
            o = declaredMethod;
            declaredMethod.setAccessible(true);
        } catch (Throwable th2) {
            q.b(m, "sMiuiUEPMethod init failed ex: " + th2.getMessage());
        }
    }

    private static String c(String str) {
        try {
            Method method = r;
            if (method != null) {
                return String.valueOf(method.invoke(null, str));
            }
        } catch (Throwable th) {
            q.b(m, "getProp failed ex: " + th.getMessage());
        }
        return null;
    }

    public static boolean b() {
        Boolean bool = p;
        if (bool != null) {
            return bool.booleanValue();
        }
        if (!TextUtils.isEmpty(c("ro.miui.ui.version.code"))) {
            p = true;
        } else {
            p = false;
        }
        return p.booleanValue();
    }

    public static String c() {
        return a(TimeZone.getDefault().getOffset(System.currentTimeMillis()));
    }

    public static String a(int i2) {
        char c2;
        try {
            int i3 = i2 / 60000;
            if (i3 < 0) {
                i3 = -i3;
                c2 = '-';
            } else {
                c2 = '+';
            }
            StringBuilder sb = new StringBuilder(9);
            sb.append("GMT");
            sb.append(c2);
            a(sb, i3 / 60);
            sb.append(':');
            a(sb, i3 % 60);
            return sb.toString();
        } catch (Exception unused) {
            return "";
        }
    }

    private static void a(StringBuilder sb, int i2) {
        String string = Integer.toString(i2);
        for (int i3 = 0; i3 < 2 - string.length(); i3++) {
            sb.append('0');
        }
        sb.append(string);
    }

    public static String d() {
        if (!TextUtils.isEmpty(x)) {
            return x;
        }
        Class cls = n;
        if (cls != null) {
            try {
                if (((Boolean) cls.getField("IS_ALPHA_BUILD").get(null)).booleanValue()) {
                    x = "A";
                    return "A";
                }
                boolean zContains = Build.VERSION.INCREMENTAL.contains(".DEV");
                boolean zContains2 = Build.VERSION.INCREMENTAL.contains(".BETA");
                boolean zBooleanValue = ((Boolean) n.getField("IS_DEVELOPMENT_VERSION").get(null)).booleanValue();
                if (((Boolean) n.getField("IS_STABLE_VERSION").get(null)).booleanValue()) {
                    x = "S";
                    return "S";
                }
                if (zBooleanValue && zContains2) {
                    x = am.a;
                    return am.a;
                }
                if (zBooleanValue && zContains) {
                    x = "X";
                    return "X";
                }
                if (zBooleanValue) {
                    x = "D";
                    return "D";
                }
                return "";
            } catch (Exception e2) {
                Log.e(q.a(m), "getRomBuildCode failed: " + e2.getMessage());
                return "";
            }
        }
        return "";
    }

    public static boolean a(Context context) {
        if (o == null) {
            try {
                if (b()) {
                    int i2 = Settings.Secure.getInt(context.getContentResolver(), "upload_log_pref", -1);
                    q.a(m, "isUserExperiencePlanEnabled upload_log_value: " + i2);
                    if (i2 != 1 && i2 == 0) {
                        return false;
                    }
                }
                return true;
            } catch (Throwable th) {
                q.a(m, "Settings failed: " + th.toString());
            }
        }
        try {
            return ((Boolean) o.invoke(null, context.getContentResolver())).booleanValue();
        } catch (Throwable th2) {
            Log.d(m, "isUserExperiencePlanEnabled failed: " + th2.getMessage());
            return true;
        }
    }

    public static boolean a(String str) {
        if (OneTrack.isDisable() || OneTrack.isUseSystemNetTrafficOnly()) {
            q.c(str, "should not access network or location, cta");
            return true;
        }
        if (!i()) {
            q.c(str, "should not access network or location, not provisioned");
            return true;
        }
        if (com.xiaomi.onetrack.c.j.b()) {
            return false;
        }
        q.c(str, "should not access network or location, cta");
        return true;
    }

    public static String e() {
        return Build.VERSION.INCREMENTAL;
    }

    public static String f() {
        return ac.a("ro.mi.os.version.incremental", "");
    }

    private static String o() {
        try {
            String strA = ac.a("ro.miui.region", "");
            if (TextUtils.isEmpty(strA)) {
                strA = ac.a("ro.product.locale.region", "");
            }
            if (TextUtils.isEmpty(strA) && Build.VERSION.SDK_INT >= 24) {
                Object objInvoke = Class.forName("android.os.LocaleList").getMethod("getDefault", null).invoke(null, null);
                Object objInvoke2 = objInvoke.getClass().getMethod("size", null).invoke(objInvoke, null);
                if ((objInvoke2 instanceof Integer) && ((Integer) objInvoke2).intValue() > 0) {
                    Object objInvoke3 = objInvoke.getClass().getMethod(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, Integer.TYPE).invoke(objInvoke, 0);
                    Object objInvoke4 = objInvoke3.getClass().getMethod("getCountry", null).invoke(objInvoke3, null);
                    if (objInvoke4 instanceof String) {
                        strA = (String) objInvoke4;
                    }
                }
            }
            if (TextUtils.isEmpty(strA)) {
                strA = Locale.getDefault().getCountry();
            }
            if (!TextUtils.isEmpty(strA)) {
                return strA.trim();
            }
        } catch (Throwable th) {
            q.b(m, "getRegion Exception: " + th.getMessage());
        }
        return "";
    }

    public static String g() {
        return Build.VERSION.RELEASE;
    }

    public static int h() {
        Integer num;
        Throwable th;
        try {
            Method declaredMethod = Class.forName("android.os.UserHandle").getDeclaredMethod("getUserId", Integer.TYPE);
            declaredMethod.setAccessible(true);
            int iMyUid = Process.myUid();
            num = (Integer) declaredMethod.invoke(null, Integer.valueOf(iMyUid));
            try {
                q.a(m, String.format("getUserId, uid:%d, userId:%d", Integer.valueOf(iMyUid), num));
            } catch (Throwable th2) {
                th = th2;
                Log.e(q.a(m), "getUserId exception: " + th.getMessage());
            }
        } catch (Throwable th3) {
            num = null;
            th = th3;
        }
        if (num == null) {
            num = 0;
        }
        return num.intValue();
    }

    public static boolean i() {
        try {
            if (OneTrack.getForceDeviceProvisioned()) {
                q.c(m, "force setting device provisioned, don't read the system real attribute value");
                return true;
            }
            boolean z = Settings.Global.getInt(com.xiaomi.onetrack.f.a.b().getContentResolver(), "device_provisioned", 0) != 0;
            if (!z) {
                q.c(m, "Provisioned: " + z);
            }
            return z;
        } catch (Throwable th) {
            q.b(m, "isDeviceProvisioned exception：" + th.getMessage());
            return true;
        }
    }

    public static boolean j() {
        Class cls = n;
        if (cls != null) {
            try {
                return ((Boolean) cls.getField("IS_INTERNATIONAL_BUILD").get(null)).booleanValue();
            } catch (Throwable unused) {
            }
        }
        if (TextUtils.isEmpty(o())) {
            return false;
        }
        return !TextUtils.equals("CN", r0.toUpperCase());
    }

    public static boolean k() {
        if (b() && !u) {
            return j();
        }
        String strO = t;
        if (TextUtils.isEmpty(strO)) {
            strO = o();
        }
        return (TextUtils.isEmpty(strO) || TextUtils.equals(strO, "CN")) ? false : true;
    }

    public static String l() {
        String strO = ((!b() || u) && !TextUtils.isEmpty(t)) ? t : o();
        return aa.b(strO) ? strO.toUpperCase() : strO;
    }

    public static void a(boolean z, String str, OneTrack.Mode mode) {
        int i2;
        if (mode == OneTrack.Mode.APP) {
            i2 = 3;
        } else if (mode == OneTrack.Mode.PLUGIN) {
            i2 = 2;
        } else {
            i2 = mode == OneTrack.Mode.SDK ? 1 : 0;
        }
        if (v <= i2) {
            s = z;
            t = str;
            v = i2;
        }
    }

    public static void a(boolean z) {
        u = z;
    }

    public static String m() {
        String strO = o();
        return aa.b(strO) ? strO.toUpperCase() : strO;
    }

    public static boolean b(String str) {
        if (!aa.b(str)) {
            str = l();
        }
        return a.o.contains(str.toUpperCase());
    }

    public static String n() {
        String strL = l();
        if (aa.b(strL)) {
            if ("IN".equalsIgnoreCase(strL)) {
                return "in";
            }
            if (a.n.contains(strL.toUpperCase())) {
                return "eu";
            }
            q.a(m, "current region：" + strL + "，no match ,select default sg");
        }
        return "sg";
    }
}
