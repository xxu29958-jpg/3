package com.xiaomi.onetrack.util;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.provider.Settings;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.xiaomi.onetrack.api.al;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class DeviceUtil {
    private static String A = null;
    private static Boolean B = null;
    static final int a = 15;
    static final int b = 6;
    private static final String c = "DeviceUtil";
    private static final String d = "MI_BOX";
    private static final String e = "MI_TVBOX";
    private static final String f = "MI_PROJECTOR";
    private static final String g = "MI_TV";
    private static final String h = "MI_PAD";
    private static final String i = "MI_WIFI_SPEAKER";
    private static final String j = "MI_PHONE";
    private static final String k = "OTHER";
    private static final String l = "";
    private static final int m = 15;
    private static Method n = null;
    private static Method o = null;
    private static Object p = null;
    private static Method q = null;
    private static Method r = null;
    private static volatile String s = null;
    private static volatile String t = null;
    private static String u = null;
    private static String v = null;
    private static String w = null;
    private static String x = null;
    private static volatile boolean y = false;
    private static final String z = "0000000000000000";

    public static List<String> g(Context context) {
        return null;
    }

    public static List<String> h(Context context) {
        return null;
    }

    private static List<String> j() {
        return null;
    }

    private static List<String> l(Context context) {
        return null;
    }

    private static boolean l() {
        return false;
    }

    private static List<String> m(Context context) {
        return null;
    }

    static {
        try {
            n = Class.forName("android.os.SystemProperties").getMethod(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, String.class);
        } catch (Throwable th) {
            q.b(c, "sGetProp init failed ex: " + th.getMessage());
        }
        B = null;
    }

    public static String a(Context context) {
        if (!TextUtils.isEmpty(s)) {
            return s;
        }
        g(context);
        if (!TextUtils.isEmpty(s)) {
            return s;
        }
        return "";
    }

    public static String b(Context context) {
        if (!TextUtils.isEmpty(v)) {
            return v;
        }
        String strA = a(context);
        if (!TextUtils.isEmpty(strA)) {
            String strC = com.xiaomi.onetrack.d.d.c(strA);
            v = strC;
            return strC;
        }
        return "";
    }

    public static String c(Context context) {
        if (!TextUtils.isEmpty(t)) {
            return t;
        }
        g(context);
        if (!TextUtils.isEmpty(t)) {
            return t;
        }
        return "";
    }

    public static String d(Context context) {
        if (!TextUtils.isEmpty(w)) {
            return w;
        }
        String strC = c(context);
        if (!TextUtils.isEmpty(strC)) {
            String strC2 = com.xiaomi.onetrack.d.d.c(strC);
            w = strC2;
            return strC2;
        }
        return "";
    }

    public static String e(Context context) {
        if (!TextUtils.isEmpty(u)) {
            return u;
        }
        if (GAIDClient.b(context)) {
            return "";
        }
        String strA = GAIDClient.a(context);
        if (TextUtils.isEmpty(strA)) {
            return "";
        }
        u = strA;
        return strA;
    }

    public static void a() {
        u = null;
    }

    public static List<String> f(Context context) {
        List<String> listG = g(context);
        ArrayList arrayList = new ArrayList();
        if (listG != null && !listG.isEmpty()) {
            for (int i2 = 0; i2 < listG.size(); i2++) {
                if (!TextUtils.isEmpty(listG.get(i2))) {
                    arrayList.add(i2, com.xiaomi.onetrack.d.d.c(listG.get(i2)));
                }
            }
        }
        return arrayList;
    }

    private static boolean k() {
        if ("dsds".equals(a("persist.radio.multisim.config"))) {
            return true;
        }
        String str = Build.DEVICE;
        return "lcsh92_wet_jb9".equals(str) || "lcsh92_wet_tdd".equals(str) || "HM2013022".equals(str) || "HM2013023".equals(str) || "armani".equals(str) || "HM2014011".equals(str) || "HM2014012".equals(str);
    }

    private static String a(String str) {
        try {
            Method method = n;
            if (method != null) {
                return String.valueOf(method.invoke(null, str));
            }
        } catch (Throwable th) {
            q.a(c, "getProp failed ex: " + th.getMessage());
        }
        return null;
    }

    private static boolean a(List<String> list) {
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            if (!b(it.next())) {
                return true;
            }
        }
        return false;
    }

    private static boolean b(String str) {
        return (str == null || str.length() != 15 || str.matches("^0*$")) ? false : true;
    }

    private static class GAIDClient {
        private static final String a = "GAIDClient";

        private GAIDClient() {
        }

        static String a(Context context) {
            if (!c(context)) {
                q.a(a, "Google play service is not available");
                return "";
            }
            AdvertisingConnection advertisingConnection = new AdvertisingConnection();
            try {
                Intent intent = new Intent("com.google.android.gms.ads.identifier.service.START");
                intent.setPackage("com.google.android.gms");
                if (context.bindService(intent, advertisingConnection, 1)) {
                    return new a(advertisingConnection.a()).a();
                }
            } finally {
                try {
                } finally {
                }
            }
            return "";
        }

        static boolean b(Context context) {
            if (!c(context)) {
                q.a(a, "Google play service is not available");
                return false;
            }
            AdvertisingConnection advertisingConnection = new AdvertisingConnection();
            try {
                Intent intent = new Intent("com.google.android.gms.ads.identifier.service.START");
                intent.setPackage("com.google.android.gms");
                if (context.bindService(intent, advertisingConnection, 1)) {
                    return new a(advertisingConnection.a()).a(true);
                }
            } finally {
                try {
                } finally {
                }
            }
            return false;
        }

        private static boolean c(Context context) {
            try {
                context.getPackageManager().getPackageInfo("com.android.vending", 16384);
                return true;
            } catch (PackageManager.NameNotFoundException unused) {
                return false;
            }
        }

        private static final class AdvertisingConnection implements ServiceConnection {
            private static final int a = 30000;
            private boolean b;
            private IBinder c;

            private AdvertisingConnection() {
                this.b = false;
            }

            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                synchronized (this) {
                    this.c = iBinder;
                    notifyAll();
                }
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                this.b = true;
                this.c = null;
            }

            public IBinder a() throws InterruptedException {
                IBinder iBinder = this.c;
                if (iBinder != null) {
                    return iBinder;
                }
                if (iBinder == null && !this.b) {
                    synchronized (this) {
                        wait(30000L);
                        if (this.c == null) {
                            throw new InterruptedException("Not connect or connect timeout to google play service");
                        }
                    }
                }
                return this.c;
            }
        }

        private static final class a implements IInterface {
            private IBinder a;

            public a(IBinder iBinder) {
                this.a = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.a;
            }

            public String a() throws RemoteException {
                if (this.a == null) {
                    return "";
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                    this.a.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public boolean a(boolean z) throws RemoteException {
                if (this.a == null) {
                    return false;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.a.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }
    }

    private static boolean c(String str) {
        return str != null && str.length() >= 6 && str.length() <= 15 && !str.matches("^0*$");
    }

    private static String[] a(Class<?> cls, Class<?> cls2, TelephonyManager telephonyManager, SubscriptionManager subscriptionManager) {
        return new String[2];
    }

    private static String[] b(Class<?> cls, Class<?> cls2, TelephonyManager telephonyManager, SubscriptionManager subscriptionManager) {
        return new String[2];
    }

    public static String i(Context context) {
        try {
            List<String> listH = h(context);
            if (listH != null) {
                for (int i2 = 0; i2 < listH.size(); i2++) {
                    listH.set(i2, com.xiaomi.onetrack.d.d.h(listH.get(i2)));
                }
                return listH.toString();
            }
            return "";
        } catch (Throwable th) {
            q.b(c, "getImeiListMd5 failed!", th);
            return "";
        }
    }

    public static String b() {
        return Build.MODEL;
    }

    public static String c() {
        return a("ro.product.marketname");
    }

    public static String d() {
        return Build.MANUFACTURER;
    }

    public static String j(Context context) {
        return com.xiaomi.onetrack.util.oaid.a.a().a(context);
    }

    public static void e() {
        com.xiaomi.onetrack.util.oaid.a.a().b();
    }

    public static boolean f() {
        return com.xiaomi.onetrack.util.oaid.a.a().c();
    }

    public static String k(Context context) {
        try {
            if (aa.b(x)) {
                return x;
            }
            String string = Settings.System.getString(context.getContentResolver(), al.D);
            if (aa.b(string) && !z.equals(string)) {
                x = string;
                return string;
            }
            return "";
        } catch (Throwable th) {
            q.b(c, "getandroid d throwable:" + th.getMessage());
            return "";
        }
    }

    public static boolean g() {
        if (B == null) {
            String strB = b();
            if (aa.b(strB)) {
                String upperCase = strB.toUpperCase();
                if (upperCase.contains("MITV") || upperCase.contains("MIBOX") || upperCase.contains("PROJECTOR")) {
                    Boolean bool = true;
                    B = bool;
                    return bool.booleanValue();
                }
            }
            B = false;
        }
        return B.booleanValue();
    }

    public static String h() {
        if (!TextUtils.isEmpty(A)) {
            return A;
        }
        String strB = a.b();
        A = strB;
        if (!TextUtils.isEmpty(strB)) {
            return A;
        }
        if (m()) {
            A = h;
            return h;
        }
        if (n()) {
            A = i;
            return i;
        }
        if (r.b()) {
            A = j;
            return j;
        }
        A = k;
        return k;
    }

    public static boolean i() {
        String strB = a.b();
        return g.equals(strB) || d.equals(strB) || e.equals(strB) || f.equals(strB);
    }

    private static boolean m() {
        try {
            Class<?> cls = Class.forName("miui.os.Build");
            if (cls != null) {
                return ((Boolean) cls.getField("IS_TABLET").get(null)).booleanValue();
            }
        } catch (Throwable th) {
            q.c(c, "get IS_TABLET from miui.os.Build exception: " + th.getMessage());
        }
        try {
            return k.a("is_pad", false);
        } catch (Throwable th2) {
            q.c(c, "get is_pad from FeatureParser exception: " + th2.getMessage());
            return false;
        }
    }

    private static class a {
        private a() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static String b() {
            try {
                Class<?> cls = Class.forName("mitv.common.ConfigurationManager");
                int i = Integer.parseInt(String.valueOf(cls.getMethod("getProductCategory", null).invoke(cls.getMethod("getInstance", null).invoke(cls, null), null)));
                Class<?> cls2 = Class.forName("mitv.tv.TvContext");
                if (i == Integer.parseInt(String.valueOf(a(cls2, "PRODUCT_CATEGORY_MITV")))) {
                    return DeviceUtil.g;
                }
                if (i == Integer.parseInt(String.valueOf(a(cls2, "PRODUCT_CATEGORY_MIBOX")))) {
                    return DeviceUtil.d;
                }
                if (i == Integer.parseInt(String.valueOf(a(cls2, "PRODUCT_CATEGORY_MITVBOX")))) {
                    return DeviceUtil.e;
                }
                if (i != Integer.parseInt(String.valueOf(a(cls2, "PRODUCT_CATEGORY_MIPROJECTOR")))) {
                    return "";
                }
                return DeviceUtil.f;
            } catch (Throwable th) {
                q.c(DeviceUtil.c, "getMiTvProductCategory exception: " + th.getMessage());
                return "";
            }
        }

        private static <T> T a(Class<?> cls, String str) {
            try {
                Field declaredField = cls.getDeclaredField(str);
                declaredField.setAccessible(true);
                return (T) declaredField.get(null);
            } catch (Throwable th) {
                q.c(DeviceUtil.c, "getStaticVariableValue exception: " + th.getMessage());
                return null;
            }
        }
    }

    private static boolean n() {
        String strA = ac.a("ro.product.brand");
        return !TextUtils.isEmpty(strA) && strA.contains("XiaoAiTongXue");
    }
}
