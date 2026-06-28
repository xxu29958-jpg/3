package com.netease.htprotect;

import android.content.Context;
import android.content.res.Configuration;
import android.util.Base64;
import android.util.Pair;
import android.view.View;
import com.netease.htprotect.NetHeartBeat;
import com.netease.htprotect.c.b;
import com.netease.htprotect.result.SafeCommResult;
import com.netease.mobsec.vt.ViewTracker;
import com.netease.mobsec.xt.ClickHelper;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.InputStream;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class HTProtect {
    private static boolean a = false;
    private static boolean b = false;
    private static volatile com.netease.htprotect.c.a c = null;
    private static com.netease.htprotect.factory.a d = new com.netease.htprotect.factory.a();
    private static Context e = null;
    private static String f = null;
    private static String g = null;
    private static int h = -1;

    private static com.netease.htprotect.c.a a() {
        if (c == null) {
            c = new b();
        }
        return c;
    }

    private static SafeCommResult a(int i, int i2, byte[] bArr) {
        byte[] bArrA;
        SafeCommResult safeCommResult;
        if (bArr == null || bArr.length == 0) {
            SafeCommResult safeCommResult2 = new SafeCommResult();
            safeCommResult2.ret = -4;
            return safeCommResult2;
        }
        synchronized (HTProtect.class) {
            bArrA = d.a(bArr, i, i2, true, 2, false);
        }
        int iA = com.netease.htprotect.e.a.a(bArrA);
        if (iA == 0) {
            safeCommResult = new SafeCommResult(bArrA.length - 4);
            safeCommResult.ret = iA;
            System.arraycopy(bArrA, 4, safeCommResult.decResult, 0, bArrA.length - 4);
        } else {
            safeCommResult = new SafeCommResult();
            safeCommResult.ret = iA;
        }
        return safeCommResult;
    }

    private static SafeCommResult a(int i, byte[] bArr, boolean z, int i2, boolean z2) {
        byte[] bArrA;
        SafeCommResult safeCommResult;
        if (bArr == null || bArr.length == 0) {
            SafeCommResult safeCommResult2 = new SafeCommResult();
            safeCommResult2.ret = -4;
            return safeCommResult2;
        }
        synchronized (HTProtect.class) {
            bArrA = d.a(bArr, i, 0, false, i2, z2);
        }
        int iA = com.netease.htprotect.e.a.a(bArrA);
        if (iA == 0) {
            safeCommResult = new SafeCommResult(bArrA.length - 4, z);
            safeCommResult.ret = iA;
            if (z) {
                safeCommResult.encResult = Base64.encodeToString(bArrA, 4, bArrA.length - 4, 2);
            } else {
                System.arraycopy(bArrA, 4, safeCommResult.encBytes, 0, bArrA.length - 4);
            }
        } else {
            safeCommResult = new SafeCommResult();
            safeCommResult.ret = iA;
        }
        return safeCommResult;
    }

    private static boolean a(Context context) {
        String strB = b();
        if (strB == null) {
            strB = c();
        }
        if (strB == null) {
            return false;
        }
        return context.getPackageName().equals(strB);
    }

    private static String b() {
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader(new File("/proc/self/cmdline")));
            String strTrim = bufferedReader.readLine().trim();
            bufferedReader.close();
            return strTrim;
        } catch (Exception unused) {
            return null;
        }
    }

    private static String c() {
        try {
            Method declaredMethod = Class.forName("android.app.ActivityThread").getDeclaredMethod("currentProcessName", new Class[0]);
            declaredMethod.setAccessible(true);
            return (String) declaredMethod.invoke(null, new Object[0]);
        } catch (Exception unused) {
            return null;
        }
    }

    public static InputStream calcResource(Context context, InputStream inputStream) {
        InputStream inputStreamA;
        System.currentTimeMillis();
        synchronized (HTProtect.class) {
            inputStreamA = d.a(inputStream);
        }
        return inputStreamA;
    }

    public static String getDataSign(String str, int i) {
        String strD8f5300ec791da421 = "";
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    strD8f5300ec791da421 = d.a.d8f5300ec791da421(str, i);
                } catch (UnsatisfiedLinkError unused) {
                }
            }
        }
        return strD8f5300ec791da421;
    }

    public static String getToken() {
        String strA;
        synchronized (HTProtect.class) {
            strA = d.a(11, "");
        }
        return strA;
    }

    public static void init(Context context, String str, String str2) throws Throwable {
        init(context, str, str2, 1);
    }

    public static void init(Context context, String str, String str2, int i) throws Throwable {
        init(context, str, str2, i, null);
    }

    public static void init(Context context, String str, String str2, int i, HTPCallback hTPCallback) throws Throwable {
        e = context;
        f = str;
        g = str2;
        h = i;
        String strB = b();
        if (strB == null) {
            strB = c();
        }
        if (strB == null ? false : context.getPackageName().equals(strB)) {
            b = true;
        }
        if (a || !b) {
            return;
        }
        initOutMainProcess(context, str, str2, i, hTPCallback);
    }

    public static void initOutMainProcess(Context context, String str, String str2, int i, HTPCallback hTPCallback) throws Throwable {
        if (e == null) {
            e = context;
        }
        if (f == null) {
            f = str;
        }
        if (g == null) {
            g = str2;
        }
        if (h == -1) {
            h = i;
        }
        a().a(context);
        com.netease.htprotect.poly.a.s(hTPCallback);
        d.a(context, str, str2, i, hTPCallback);
        ClickHelper.get().init(context);
        a = true;
    }

    public static String ioctl(int i, String str) {
        String strA = "";
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    strA = d.a(i, str);
                } catch (UnsatisfiedLinkError unused) {
                    a().a(e);
                    d.a(e, f, g, h, null);
                    strA = d.a(i, str);
                }
            }
        }
        return strA;
    }

    public static byte[] localSaveBytesDecode(String str, int i) {
        return Base64.decode(localSaveDecode(str, i).getBytes(), 0);
    }

    public static String localSaveBytesEncode(byte[] bArr, int i) {
        return localSaveEncode(new String(Base64.encode(bArr, 0)), i);
    }

    public static String localSaveDecode(String str, int i) {
        String strR316e12523620efb7 = "";
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    strR316e12523620efb7 = d.a.r316e12523620efb7(str, i);
                } catch (UnsatisfiedLinkError unused) {
                }
            }
        }
        return strR316e12523620efb7;
    }

    public static String localSaveEncode(String str, int i) {
        String strE9edd62242ad7aecf = "";
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    strE9edd62242ad7aecf = d.a.e9edd62242ad7aecf(str, i);
                } catch (UnsatisfiedLinkError unused) {
                }
            }
        }
        return strE9edd62242ad7aecf;
    }

    public static void logOut() {
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    d.a.f190da6241bff18bf();
                } catch (UnsatisfiedLinkError unused) {
                }
            }
        }
    }

    public static void registInfoReceiver(NetHeartBeat.InfoReceiver infoReceiver) {
        if (a) {
            NetHeartBeat.a();
            NetHeartBeat.a(infoReceiver);
        }
    }

    public static void registerTouchEvent(int i, int i2) {
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    Configuration configuration = e.getResources().getConfiguration();
                    Pair<Integer, Integer> pairA = com.netease.htprotect.e.b.a(e);
                    d.a(true, configuration.orientation, ((Integer) pairA.first).intValue(), ((Integer) pairA.second).intValue(), i, i2);
                } catch (UnsatisfiedLinkError unused) {
                }
            }
        }
    }

    public static String safeComm(String str, int i, boolean z) {
        byte[] bArrR25d273c7ad4065c1;
        synchronized (HTProtect.class) {
            bArrR25d273c7ad4065c1 = d.a.r25d273c7ad4065c1(str, i, z);
        }
        if (bArrR25d273c7ad4065c1 == null) {
            return null;
        }
        return new String(bArrR25d273c7ad4065c1);
    }

    public static SafeCommResult safeCommFromServer(int i, int i2, String str) {
        SafeCommResult safeCommResult;
        if (str == null || str.length() == 0) {
            safeCommResult = new SafeCommResult();
        } else {
            try {
                return a(i, i2, Base64.decode(str, 2));
            } catch (Exception unused) {
                safeCommResult = new SafeCommResult();
            }
        }
        safeCommResult.ret = -4;
        return safeCommResult;
    }

    public static SafeCommResult safeCommFromServerByte(int i, int i2, byte[] bArr) {
        return a(i, i2, bArr);
    }

    public static SafeCommResult safeCommFromServerCSharp(int i, int i2, String str) {
        SafeCommResult safeCommResult;
        byte[] bArrA;
        if (str == null || str.length() == 0) {
            safeCommResult = new SafeCommResult();
        } else {
            try {
                byte[] bArrDecode = Base64.decode(str, 2);
                synchronized (HTProtect.class) {
                    bArrA = d.a(bArrDecode, i, i2, true, 2, false);
                }
                int iA = com.netease.htprotect.e.a.a(bArrA);
                SafeCommResult safeCommResult2 = new SafeCommResult();
                safeCommResult2.ret = iA;
                if (iA == 0) {
                    safeCommResult2.encResult = Base64.encodeToString(bArrA, 4, bArrA.length - 4, 2);
                }
                return safeCommResult2;
            } catch (Exception unused) {
                safeCommResult = new SafeCommResult();
            }
        }
        safeCommResult.ret = -4;
        return safeCommResult;
    }

    @Deprecated
    public static SafeCommResult safeCommToServer(int i, byte[] bArr) {
        return a(i, bArr, true, 2, false);
    }

    @Deprecated
    public static SafeCommResult safeCommToServerByte(int i, byte[] bArr) {
        return a(i, bArr, false, 2, false);
    }

    public static SafeCommResult safeCommToServerByteV21(int i, int i2, byte[] bArr, boolean z) {
        return a(i2, bArr, false, i, z);
    }

    public static SafeCommResult safeCommToServerCSharp(int i, String str) {
        SafeCommResult safeCommResult;
        byte[] bArrA;
        if (str == null || str.length() == 0) {
            safeCommResult = new SafeCommResult();
        } else {
            try {
                byte[] bArrDecode = Base64.decode(str, 2);
                synchronized (HTProtect.class) {
                    bArrA = d.a(bArrDecode, i, 0, false, 2, false);
                }
                int iA = com.netease.htprotect.e.a.a(bArrA);
                SafeCommResult safeCommResult2 = new SafeCommResult();
                safeCommResult2.ret = iA;
                if (iA == 0) {
                    safeCommResult2.encResult = Base64.encodeToString(bArrA, 4, bArrA.length - 4, 2);
                }
                return safeCommResult2;
            } catch (Exception unused) {
                safeCommResult = new SafeCommResult();
            }
        }
        safeCommResult.ret = -4;
        return safeCommResult;
    }

    public static SafeCommResult safeCommToServerCSharpByte(int i, byte[] bArr, boolean z, int i2, boolean z2) {
        SafeCommResult safeCommResult;
        if (bArr == null || bArr.length == 0) {
            SafeCommResult safeCommResult2 = new SafeCommResult();
            safeCommResult2.ret = -4;
            return safeCommResult2;
        }
        byte[] bArrA = d.a(bArr, i, 0, false, i2, z2);
        int iA = com.netease.htprotect.e.a.a(bArrA);
        if (iA == 0) {
            safeCommResult = new SafeCommResult(bArrA.length - 4, z);
            safeCommResult.ret = iA;
            if (z) {
                safeCommResult.encResult = Base64.encodeToString(bArrA, 4, bArrA.length - 4, 2);
            } else {
                System.arraycopy(bArrA, 4, safeCommResult.encBytes, 0, bArrA.length - 4);
            }
        } else {
            safeCommResult = new SafeCommResult();
            safeCommResult.ret = iA;
        }
        return safeCommResult;
    }

    public static SafeCommResult safeCommToServerV21(int i, int i2, byte[] bArr, boolean z) {
        return a(i2, bArr, true, i, z);
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x0048 A[Catch: all -> 0x004a, DONT_GENERATE, TryCatch #1 {, blocks: (B:4:0x0003, B:6:0x0007, B:8:0x001c, B:11:0x0048, B:10:0x0020), top: B:18:0x0003, inners: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void setRoleInfo(java.lang.String r16, java.lang.String r17, java.lang.String r18, java.lang.String r19, int r20, java.lang.String r21) {
        /*
            java.lang.Class<com.netease.htprotect.HTProtect> r1 = com.netease.htprotect.HTProtect.class
            monitor-enter(r1)
            boolean r0 = com.netease.htprotect.HTProtect.a     // Catch: java.lang.Throwable -> L4a
            if (r0 == 0) goto L48
            com.netease.htprotect.factory.a r2 = com.netease.htprotect.HTProtect.d     // Catch: java.lang.UnsatisfiedLinkError -> L20 java.lang.Throwable -> L4a
            r3 = r16
            r4 = r17
            r5 = r18
            r6 = r19
            r7 = r20
            r8 = r21
            r2.a(r3, r4, r5, r6, r7, r8)     // Catch: java.lang.UnsatisfiedLinkError -> L20 java.lang.Throwable -> L4a
            android.content.Context r0 = com.netease.htprotect.HTProtect.e     // Catch: java.lang.UnsatisfiedLinkError -> L20 java.lang.Throwable -> L4a
            if (r0 == 0) goto L48
            com.netease.htprotect.poly.a.c(r0)     // Catch: java.lang.UnsatisfiedLinkError -> L20 java.lang.Throwable -> L4a
            goto L48
        L20:
            com.netease.htprotect.c.a r0 = a()     // Catch: java.lang.Throwable -> L4a
            android.content.Context r2 = com.netease.htprotect.HTProtect.e     // Catch: java.lang.Throwable -> L4a
            r0.a(r2)     // Catch: java.lang.Throwable -> L4a
            com.netease.htprotect.factory.a r3 = com.netease.htprotect.HTProtect.d     // Catch: java.lang.Throwable -> L4a
            android.content.Context r4 = com.netease.htprotect.HTProtect.e     // Catch: java.lang.Throwable -> L4a
            java.lang.String r5 = com.netease.htprotect.HTProtect.f     // Catch: java.lang.Throwable -> L4a
            java.lang.String r6 = com.netease.htprotect.HTProtect.g     // Catch: java.lang.Throwable -> L4a
            int r7 = com.netease.htprotect.HTProtect.h     // Catch: java.lang.Throwable -> L4a
            r8 = 0
            r3.a(r4, r5, r6, r7, r8)     // Catch: java.lang.Throwable -> L4a
            com.netease.htprotect.factory.a r9 = com.netease.htprotect.HTProtect.d     // Catch: java.lang.Throwable -> L4a
            r10 = r16
            r11 = r17
            r12 = r18
            r13 = r19
            r14 = r20
            r15 = r21
            r9.a(r10, r11, r12, r13, r14, r15)     // Catch: java.lang.Throwable -> L4a
        L48:
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L4a
            return
        L4a:
            r0 = move-exception
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L4a
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.netease.htprotect.HTProtect.setRoleInfo(java.lang.String, java.lang.String, java.lang.String, java.lang.String, int, java.lang.String):void");
    }

    public static void setTransInfo(String str, String str2, int i) {
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    d.a(str, str2, i);
                } catch (UnsatisfiedLinkError unused) {
                    a().a(e);
                    d.a(e, f, g, h, null);
                    d.a(str, str2, i);
                }
            }
        }
    }

    public static synchronized int track(View view, String str) {
        return ViewTracker.track(view, str);
    }

    public static void unregisterTouchEvent() {
        synchronized (HTProtect.class) {
            if (a) {
                try {
                    d.a(false, -1, -1, -1, -1, -1);
                } catch (UnsatisfiedLinkError unused) {
                }
            }
        }
    }
}
