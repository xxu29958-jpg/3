package com.xiaomi.gamecenter.sdk;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.text.TextUtils;
import com.xiaomi.gamecenter.channel.v1reader.ChannelUtil;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.log.SocketTouch;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.thread.AppExecutors;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.MD5;
import com.xiaomi.gamecenter.sdk.utils.g;
import com.xiaomi.gamecenter.sdk.utils.j;
import com.xiaomi.onetrack.OnMainThreadException;
import java.io.UnsupportedEncodingException;
import java.util.UUID;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public class Client {
    public static String a = null;
    public static boolean b = false;
    public static String c = "";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static String d = "";
    public static String e = "";
    public static String f = "";
    public static String g = null;
    public static String h = "";
    public static String i = "";
    public static String j = "";
    public static String k = "UNKNOW";
    public static String l = "com.xiaomi.gamecenter.sdk.service";
    public static int m = 0;
    public static String n = "";
    public static int o = 0;
    public static boolean p = false;
    public static boolean q = false;
    public static boolean r = false;
    public static CountDownLatch s = null;
    public static String t = null;
    private static String u = null;
    private static final String v = "collect_oaid";
    private static final String w = "collect_sensor";
    private static String x;
    private static String y;

    private Client() {
    }

    public static int a(Context context, String str) {
        PackageInfo packageInfo;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 10, new Class[]{Context.class, String.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        try {
            packageInfo = context.getPackageManager().getPackageInfo(str, 64);
        } catch (PackageManager.NameNotFoundException unused) {
            packageInfo = null;
        }
        if (packageInfo != null) {
            return Build.VERSION.SDK_INT >= 28 ? (int) packageInfo.getLongVersionCode() : packageInfo.versionCode;
        }
        return 0;
    }

    public static PackageInfo a(Context context, String str, int i2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str, new Integer(i2)}, null, changeQuickRedirect, true, 21, new Class[]{Context.class, String.class, Integer.TYPE}, PackageInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (PackageInfo) patchProxyResultProxy.result;
        }
        try {
            return context.getPackageManager().getPackageInfo(str, i2);
        } catch (Exception unused) {
            return null;
        }
    }

    private static String a(NetworkInfo networkInfo) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{networkInfo}, null, changeQuickRedirect, true, 27, new Class[]{NetworkInfo.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (networkInfo == null || !networkInfo.isConnected()) {
            return "";
        }
        if (networkInfo.getType() == 1) {
            return "WIFI";
        }
        if (networkInfo.getType() != 0) {
            return "";
        }
        String subtypeName = networkInfo.getSubtypeName();
        Logger.e("cocos2d-x", "Network getSubtypeName : " + subtypeName);
        switch (networkInfo.getSubtype()) {
            case 1:
            case 2:
            case 4:
            case 7:
            case 11:
                return "2G";
            case 3:
            case 5:
            case 6:
            case 8:
            case 9:
            case 10:
            case 12:
            case 14:
            case 15:
                return "3G";
            case 13:
                return "4G";
            default:
                return (subtypeName.equalsIgnoreCase("TD-SCDMA") || subtypeName.equalsIgnoreCase("WCDMA") || subtypeName.equalsIgnoreCase("CDMA2000")) ? "3G" : subtypeName;
        }
    }

    public static String a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 6, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            if (!TextUtils.isEmpty(str)) {
                str = SocketTouch.a(str);
            }
        } catch (Exception unused) {
        }
        String strA = SocketTouch.a("");
        StringBuffer stringBuffer = new StringBuffer();
        if (!TextUtils.isEmpty(str)) {
            stringBuffer.append(str);
        }
        if (!TextUtils.isEmpty(strA)) {
            stringBuffer.append("_");
            stringBuffer.append(strA);
        }
        try {
            return MD5.c(stringBuffer.toString().getBytes("UTF-8"));
        } catch (UnsupportedEncodingException unused2) {
            return null;
        }
    }

    public static void a() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 4, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        p = j.c().a(v, false);
        q = j.c().a(w, false);
    }

    public static void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 5, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        g = g.b();
        j = m(context);
        try {
            String strK = k(context);
            c = strK;
            if (!TextUtils.isEmpty(strK)) {
                a = a(c);
                String strF = f(c);
                d = strF;
                e = strF;
                f = b(c);
                i = c(c);
                h = j(context);
            }
        } catch (Throwable unused) {
        }
        b = h(context);
        b(context);
    }

    public static void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 28, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        p = z;
        j.c().b(v, z);
        j.c().a();
    }

    public static int b(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 7, new Class[]{Context.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (o == 0) {
            o = a(context, context.getPackageName());
        }
        return o;
    }

    public static String b(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 20, new Class[]{Context.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        PackageInfo packageInfoA = a(context, str, 0);
        if (packageInfoA != null) {
            return packageInfoA.versionName;
        }
        return null;
    }

    public static String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 16, new Class[]{String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : MD5.a(str);
    }

    public static void b() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 13, new Class[0], Void.TYPE).isSupported || r) {
            return;
        }
        r = true;
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.Client.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 31, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    String unused = Client.x = DataCollectFactory.getOaid();
                    if (!TextUtils.isEmpty(Client.x)) {
                        String unused2 = Client.y = com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(Client.x, "629C32F1BA753C1E".getBytes()));
                    }
                    if (Client.x == null) {
                        String unused3 = Client.x = "";
                    }
                } catch (OnMainThreadException unused4) {
                    if (Client.x == null) {
                        String unused5 = Client.x = "";
                    }
                } catch (Throwable th) {
                    if (Client.x == null) {
                        String unused6 = Client.x = "";
                    }
                    throw th;
                }
            }
        });
    }

    public static void b(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 29, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        q = z;
        j.c().b(w, z);
        j.c().a();
    }

    public static int c(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 8, new Class[]{Context.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (m == 0) {
            m = a(context, l);
        }
        return m;
    }

    public static String c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 14, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (y == null) {
            y = !TextUtils.isEmpty(getOAID()) ? com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(getOAID(), "629C32F1BA753C1E".getBytes())) : "";
        }
        return y;
    }

    private static String c(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 24, new Class[]{Context.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences("mi_sdk_cache", 0);
        String string = sharedPreferences.getString(str, null);
        if (!TextUtils.isEmpty(string)) {
            return string;
        }
        String strValueOf = String.valueOf(UUID.randomUUID());
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        editorEdit.putString(str, strValueOf);
        editorEdit.apply();
        return strValueOf;
    }

    public static String c(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 17, new Class[]{String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : com.xiaomi.gamecenter.sdk.utils.b.a(str);
    }

    public static int d(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 9, new Class[]{Context.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        int iA = a(context, l);
        m = iA;
        return iA;
    }

    public static boolean d() {
        return !q;
    }

    public static String e(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 12, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        String oaid = getOAID();
        if (TextUtils.isEmpty(oaid) && (oaid = t) == null) {
            SharedPreferences sharedPreferences = context.getSharedPreferences("sdk_oaid_cache", 0);
            oaid = sharedPreferences.getString("OAID", null);
            if (TextUtils.isEmpty(oaid)) {
                oaid = String.valueOf(UUID.randomUUID());
                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                editorEdit.putString("OAID", oaid);
                editorEdit.apply();
            }
            t = oaid;
        }
        return oaid;
    }

    public static String f(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 18, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(n)) {
            n = b(context, l);
        }
        return n;
    }

    private static String f(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 15, new Class[]{String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : SocketTouch.a(str);
    }

    public static String g(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 19, new Class[]{Context.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : b(context, context.getPackageName());
    }

    public static synchronized String getOAID() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 11, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (s == null) {
            s = new CountDownLatch(1);
            AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.Client.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 30, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    try {
                        String unused = Client.x = DataCollectFactory.getOaid();
                    } catch (OnMainThreadException unused2) {
                        if (Client.x == null) {
                        }
                    } catch (Throwable th) {
                        if (Client.x == null) {
                            String unused3 = Client.x = "";
                        }
                        Client.s.countDown();
                        throw th;
                    }
                    if (Client.x == null) {
                        String unused4 = Client.x = "";
                    }
                    Client.s.countDown();
                }
            });
        }
        if (s.getCount() != 0) {
            try {
                s.await(500L, TimeUnit.MILLISECONDS);
            } catch (InterruptedException unused) {
            }
        }
        return x;
    }

    public static boolean h(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 22, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : (context.getPackageManager().getPackageInfo("com.miui.cloudservice", 0).applicationInfo.flags & 1) != 0;
    }

    public static String i(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 25, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(u)) {
            String strA = ChannelPreference.a(context, ChannelPreference.a);
            u = strA;
            if (TextUtils.isEmpty(strA)) {
                String channelId = ChannelUtil.readChannelId(context);
                ChannelPreference.a(context, ChannelPreference.a, channelId);
                if (TextUtils.isEmpty(channelId)) {
                    u = "meng_100_1_android";
                }
            }
        }
        return u;
    }

    private static String j(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 23, new Class[]{Context.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : c(context, "imsiId");
    }

    private static String k(Context context) {
        return "";
    }

    private static String l(Context context) {
        return "UNKNOW";
    }

    private static String m(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 26, new Class[]{Context.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : a(((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo());
    }
}
