package com.swpprotect.sdk;

import com.swpprotect.sdk.b.b;

/* JADX INFO: loaded from: classes.dex */
public class SWProtectSDK {
    private static boolean a = false;
    private static volatile com.swpprotect.sdk.b.a b = null;
    private static com.swpprotect.sdk.Ladder.a c = new com.swpprotect.sdk.Ladder.a();
    private static boolean d = true;

    public static int Init(String str) {
        if (a) {
            return 0;
        }
        int iA = a().a();
        a = true;
        return iA;
    }

    public static void InitEx() {
        if (a) {
            return;
        }
        a().a();
        c.a("");
        a = true;
    }

    public static boolean InitSDK(String str) {
        if (!a) {
            a().a();
            z = c.b(str) == 1;
            a = true;
        }
        return z;
    }

    private static com.swpprotect.sdk.b.a a() {
        if (b == null) {
            b = new b();
        }
        return b;
    }

    public static boolean eventTrack(String str) {
        boolean z;
        synchronized (SWProtectSDK.class) {
            z = true;
            if (c.d(str) != 1) {
                z = false;
            }
        }
        return z;
    }

    public static String getCookie(String str) {
        String strA;
        synchronized (SWProtectSDK.class) {
            strA = c.a(str, 1);
        }
        return strA;
    }

    public static String getFingerprintToken(String str, String str2) {
        String strA;
        synchronized (SWProtectSDK.class) {
            strA = c.a(str, str2);
        }
        return strA;
    }

    public static int getSEResult() {
        int i;
        synchronized (SWProtectSDK.class) {
            i = c.d() > 0 ? 1 : 0;
        }
        return i;
    }

    public static String getSecInfo() {
        String strB;
        synchronized (SWProtectSDK.class) {
            strB = c.b();
        }
        return strB;
    }

    public static String getSign(String str) {
        String strA;
        synchronized (SWProtectSDK.class) {
            strA = c.a(str, 101);
        }
        return strA;
    }

    public static String getTransferStringData() {
        String strC;
        synchronized (SWProtectSDK.class) {
            strC = c.c();
        }
        return strC;
    }

    public static String getUltraSign(String str) {
        String strA;
        synchronized (SWProtectSDK.class) {
            strA = c.a(str, 102);
        }
        return strA;
    }

    public static int setGameInfo(String str) {
        int iC;
        synchronized (SWProtectSDK.class) {
            iC = c.c(str);
        }
        return iC;
    }

    public static String setGuardId(int i) {
        String strA;
        synchronized (SWProtectSDK.class) {
            strA = c.a(i);
        }
        return strA;
    }

    public static int setUserInfo(String str, String str2, String str3) {
        int iA;
        synchronized (SWProtectSDK.class) {
            iA = c.a(str, str2, str3, "");
        }
        return iA;
    }

    public static int setUserInfoEx(String str, String str2, String str3, String str4, String str5, String str6) {
        int iA;
        synchronized (SWProtectSDK.class) {
            iA = c.a(str, str2, str3, str4, str5, str6);
        }
        return iA;
    }
}
