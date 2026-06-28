package com.bantuxiaomi.utility;

import android.app.ActivityManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.WindowManager;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import java.io.BufferedReader;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;
import java.util.Random;
import java.util.UUID;

/* JADX INFO: compiled from: DeviceInfo.java */
/* JADX INFO: loaded from: classes.dex */
public class f {
    private static f t = null;
    private static Context u = null;
    private static final String v = "quicksdk";
    private String a;
    private String b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private String j;
    private String k;
    private String l;
    private String m;
    private boolean n;
    private String o;
    private int p;
    private int q;
    private float r;
    private boolean s;

    public static f a(Context context) {
        u = context;
        synchronized (f.class) {
            if (t == null) {
                t = new f();
            }
        }
        return t;
    }

    private f() {
        this.a = "1";
        this.b = "";
        this.c = "";
        this.d = "";
        this.e = "";
        this.f = "";
        this.g = "";
        this.h = "";
        this.i = "";
        this.j = "";
        this.k = "";
        this.l = "";
        this.m = "";
        this.o = "";
        try {
            try {
                this.a = "";
                if (TextUtils.isEmpty(this.a)) {
                    SharedPreferences sharedPreferences = u.getSharedPreferences(com.bantuxiaomi.a.a.f, 0);
                    this.a = sharedPreferences.getString(com.bantuxiaomi.a.a.g, "");
                    if (TextUtils.isEmpty(this.a)) {
                        this.a = s();
                        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                        editorEdit.putString(com.bantuxiaomi.a.a.g, this.a);
                        editorEdit.commit();
                    }
                } else if (this.a.length() > 32) {
                    this.a = this.a.substring(0, 32);
                    SharedPreferences.Editor editorEdit2 = u.getSharedPreferences(com.bantuxiaomi.a.a.f, 0).edit();
                    editorEdit2.putString(com.bantuxiaomi.a.a.g, this.a);
                    editorEdit2.commit();
                }
            } catch (Exception e) {
                this.a = s();
            }
            this.g = k.a(UUID.randomUUID().toString().replace("-", ""));
            this.h = "1";
            this.i = "1";
            this.o = "1";
            this.j = "1";
            a(u, "IMEI", this.g);
            a(u, "IMSI", this.g);
            a(u, "SimSN", this.g);
            a(u, "MobileNo", this.g);
            a(u, "WifiMac", this.g);
            this.b = Build.MODEL;
            this.c = "Android";
            this.d = String.valueOf(Build.VERSION.SDK_INT);
            this.e = Locale.getDefault().getLanguage();
            this.f = "1";
            this.k = t();
            this.l = u();
            this.m = b(u);
            this.n = true;
            this.s = false;
            Display display = ((WindowManager) u.getSystemService("window")).getDefaultDisplay();
            DisplayMetrics metrics = new DisplayMetrics();
            display.getMetrics(metrics);
            this.p = metrics.widthPixels;
            this.q = metrics.heightPixels;
            this.r = metrics.density;
        } catch (Exception e2) {
            Log.e("quick", "DeviceInfo Exception： " + e2.toString());
        }
    }

    private void r() {
        try {
            this.a = "";
            if (TextUtils.isEmpty(this.a)) {
                SharedPreferences settings = u.getSharedPreferences(com.bantuxiaomi.a.a.f, 0);
                this.a = settings.getString(com.bantuxiaomi.a.a.g, "");
                if (TextUtils.isEmpty(this.a)) {
                    this.a = s();
                    SharedPreferences.Editor editor = settings.edit();
                    editor.putString(com.bantuxiaomi.a.a.g, this.a);
                    editor.commit();
                }
            } else if (this.a.length() > 32) {
                this.a = this.a.substring(0, 32);
                SharedPreferences.Editor editor2 = u.getSharedPreferences(com.bantuxiaomi.a.a.f, 0).edit();
                editor2.putString(com.bantuxiaomi.a.a.g, this.a);
                editor2.commit();
            }
        } catch (Exception e) {
            this.a = s();
        }
    }

    private String s() {
        try {
            try {
                MessageDigest md = MessageDigest.getInstance("MD5");
                String m_szDevIDShort = Build.BOARD + Build.BRAND + Build.CPU_ABI + Build.DEVICE + Build.DISPLAY + Build.ID + Build.MANUFACTURER;
                k.a(UUID.randomUUID().toString().replace("-", ""));
                String deviceId = k.a(UUID.randomUUID().toString().replace("-", ""));
                String subscriberId = k.a(UUID.randomUUID().toString().replace("-", ""));
                String simSerialNumber = k.a(UUID.randomUUID().toString().replace("-", ""));
                a(u, "IMEI", deviceId);
                a(u, "IMSI", subscriberId);
                a(u, "SimSN", simSerialNumber);
                a(u, "MobileNo", this.g);
                a(u, "WifiMac", this.g);
                String androidId = k.a(UUID.randomUUID().toString().replace("-", ""));
                if ("9774d56d682e549c".equals(androidId)) {
                    Random random = new Random();
                    androidId = String.valueOf(Integer.toHexString(random.nextInt())) + Integer.toHexString(random.nextInt()) + Integer.toHexString(random.nextInt());
                }
                String serialnum = k.a(UUID.randomUUID().toString().replace("-", ""));
                StringBuilder sb = new StringBuilder(String.valueOf(m_szDevIDShort));
                if (TextUtils.isEmpty(deviceId)) {
                    deviceId = com.bantuxiaomi.a.a.i;
                }
                StringBuilder sbAppend = sb.append(deviceId);
                if (TextUtils.isEmpty(simSerialNumber)) {
                    simSerialNumber = com.bantuxiaomi.a.a.i;
                }
                StringBuilder sbAppend2 = sbAppend.append(simSerialNumber);
                if (TextUtils.isEmpty(subscriberId)) {
                    subscriberId = com.bantuxiaomi.a.a.i;
                }
                StringBuilder sbAppend3 = sbAppend2.append(subscriberId);
                if (TextUtils.isEmpty(androidId)) {
                    androidId = com.bantuxiaomi.a.a.i;
                }
                StringBuilder sbAppend4 = sbAppend3.append(androidId);
                if (TextUtils.isEmpty(serialnum)) {
                    serialnum = com.bantuxiaomi.a.a.i;
                }
                String uniqueId = sbAppend4.append(serialnum).toString();
                md.update(uniqueId.getBytes(), 0, uniqueId.length());
                byte[] p_md5Data = md.digest();
                String m_szUniqueID = new String();
                for (byte b : p_md5Data) {
                    int b2 = b & 255;
                    if (b2 <= 15) {
                        m_szUniqueID = String.valueOf(m_szUniqueID) + SDefine.p;
                    }
                    m_szUniqueID = String.valueOf(m_szUniqueID) + Integer.toHexString(b2);
                }
                return m_szUniqueID.toUpperCase(Locale.ENGLISH);
            } catch (NoSuchAlgorithmException e) {
                e.printStackTrace();
                return "";
            }
        } catch (Exception ex) {
            Log.e("Baselib", "getDeviceUniqueId  Exception " + ex.toString());
            return "";
        }
    }

    private static String t() {
        String cpuType = "";
        try {
            FileReader fr = new FileReader("/proc/cpuinfo");
            BufferedReader localBufferedReader = new BufferedReader(fr, 8192);
            String[] arrayOfString = localBufferedReader.readLine().split("\\s+");
            for (int i = 2; i < arrayOfString.length; i++) {
                cpuType = String.valueOf(cpuType) + arrayOfString[i];
                if (i < arrayOfString.length - 1) {
                    cpuType = String.valueOf(cpuType) + " ";
                }
            }
            localBufferedReader.close();
        } catch (IOException e) {
        }
        return cpuType;
    }

    private static String u() throws Throwable {
        BufferedReader br;
        BufferedReader br2 = null;
        try {
            try {
                br = new BufferedReader(new FileReader("/proc/meminfo"), 8);
            } catch (Throwable th) {
                th = th;
            }
            try {
                String line = br.readLine();
                content = line != null ? line : null;
                try {
                    br.close();
                    br2 = br;
                } catch (IOException e) {
                    e.printStackTrace();
                    br2 = br;
                }
            } catch (FileNotFoundException e2) {
                e = e2;
                br2 = br;
                e.printStackTrace();
                if (br2 != null) {
                    try {
                        br2.close();
                    } catch (IOException e3) {
                        e3.printStackTrace();
                    }
                }
            } catch (IOException e4) {
                e = e4;
                br2 = br;
                e.printStackTrace();
                if (br2 != null) {
                    try {
                        br2.close();
                    } catch (IOException e5) {
                        e5.printStackTrace();
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                br2 = br;
                if (br2 != null) {
                    try {
                        br2.close();
                    } catch (IOException e6) {
                        e6.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (FileNotFoundException e7) {
            e = e7;
        } catch (IOException e8) {
            e = e8;
        }
        int begin = content.indexOf(58);
        int end = content.indexOf(107);
        return String.valueOf(Integer.parseInt(content.substring(begin + 1, end).trim()) / 1024);
    }

    private static String b(Context mContext) {
        long availMem = 0;
        try {
            ActivityManager am = (ActivityManager) mContext.getSystemService("activity");
            ActivityManager.MemoryInfo mi = new ActivityManager.MemoryInfo();
            am.getMemoryInfo(mi);
            availMem = mi.availMem / 1048576;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return String.valueOf(availMem);
    }

    public final String a() {
        return this.a;
    }

    private void a(String deviceID) {
        this.a = deviceID;
    }

    public final String b() {
        return this.b;
    }

    private void b(String deviceName) {
        this.b = deviceName;
    }

    public final String c() {
        return this.c;
    }

    private void c(String oSName) {
        this.c = oSName;
    }

    public final String d() {
        return this.d;
    }

    private void d(String oSVersion) {
        this.d = oSVersion;
    }

    public final String e() {
        return this.e;
    }

    private void e(String oSLanguage) {
        this.e = oSLanguage;
    }

    public final String f() {
        return this.f;
    }

    private void f(String countryCode) {
        this.f = countryCode;
    }

    public final String g() {
        if (this.g != null && this.g.equals("")) {
            this.g = k.a(UUID.randomUUID().toString().replace("-", ""));
        }
        return this.g;
    }

    private void g(String iMEI) {
        this.g = iMEI;
    }

    public final String h() {
        if (this.h != null && this.h.equals("")) {
            this.h = k.a(UUID.randomUUID().toString().replace("-", ""));
        }
        return this.h;
    }

    private void h(String iMSI) {
        this.h = iMSI;
    }

    private String v() {
        return this.i;
    }

    private void i(String simSN) {
        this.i = simSN;
    }

    public final String i() {
        return this.j;
    }

    private void j(String wifiMac) {
        this.j = wifiMac;
    }

    public final String j() {
        return this.k;
    }

    private void k(String cpuType) {
        this.k = cpuType;
    }

    public final String k() {
        return this.l;
    }

    private void l(String totalMem) {
        this.l = totalMem;
    }

    public final String l() {
        return this.m;
    }

    private void m(String availMem) {
        this.m = availMem;
    }

    public final boolean m() {
        return this.n;
    }

    private void a(boolean isMobile) {
        this.n = isMobile;
    }

    private String w() {
        return this.o;
    }

    private void n(String mobileNo) {
        this.o = mobileNo;
    }

    public final int n() {
        return this.p;
    }

    private void a(int screenWidth) {
        this.p = screenWidth;
    }

    public final int o() {
        return this.q;
    }

    private void b(int screenHeight) {
        this.q = screenHeight;
    }

    public final float p() {
        return this.r;
    }

    private void a(float dPI) {
        this.r = dPI;
    }

    public final boolean q() {
        return this.s;
    }

    private void b(boolean isRoot) {
        this.s = isRoot;
    }

    private static void a(Context context, String key, String value) {
        SharedPreferences.Editor editor = context.getSharedPreferences(v, 0).edit();
        editor.putString(key, value);
        editor.apply();
    }

    private static String a(Context context, String key) {
        SharedPreferences preferences = context.getSharedPreferences(v, 0);
        try {
            String value = preferences.getString(key, "-1");
            return value;
        } catch (Exception e) {
            return "";
        }
    }
}
