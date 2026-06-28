package com.xiaomi.onetrack.util;

import android.app.KeyguardManager;
import android.content.Context;
import android.os.Build;
import android.os.UserManager;
import android.os.storage.StorageManager;
import android.preference.PreferenceManager;

/* JADX INFO: loaded from: classes3.dex */
public class j {
    private static final String a = "FbeUtil";

    private j() {
    }

    public static Context a(Context context) {
        if (e(context)) {
            q.a(a, "getSafeContext return origin ctx");
            return context;
        }
        q.a(a, "getSafeContext , create the safe ctx");
        return context.createDeviceProtectedStorageContext();
    }

    public static boolean a() {
        try {
            return ((Boolean) StorageManager.class.getDeclaredMethod("isFileEncryptedNativeOrEmulated", null).invoke(null, null).getClass().getDeclaredMethod("isFileEncryptedNativeOrEmulated", Boolean.TYPE).invoke(null, null)).booleanValue();
        } catch (Exception e) {
            q.b(a, "*** " + e);
            return false;
        }
    }

    public static void a(PreferenceManager preferenceManager) {
        boolean z = Build.VERSION.SDK_INT == 24 && a();
        boolean z2 = Build.VERSION.SDK_INT == 25 && a();
        boolean z3 = Build.VERSION.SDK_INT > 25;
        if (z || z2 || z3) {
            preferenceManager.setStorageDeviceProtected();
        }
    }

    public static boolean b(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            try {
                KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService("keyguard");
                if (a() && keyguardManager != null) {
                    if (keyguardManager.isKeyguardSecure()) {
                        return true;
                    }
                }
                return false;
            } catch (Exception e) {
                q.a(a, "FBEDeviceAndSetedUpScreenLock Exception: " + e.getMessage());
            }
        }
        return false;
    }

    public static boolean c(Context context) {
        return Build.VERSION.SDK_INT >= 24 && b(context) && !e(context);
    }

    public static boolean d(Context context) {
        return Build.VERSION.SDK_INT >= 24 && !e(context);
    }

    private static boolean e(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            try {
                UserManager userManager = (UserManager) context.getSystemService("user");
                if (userManager != null) {
                    if (userManager.isUserUnlocked()) {
                        return true;
                    }
                }
                return false;
            } catch (Exception e) {
                q.a(a, "isUserUnlocked Exception: " + e.getMessage());
            }
        }
        return false;
    }

    private static boolean f(Context context) {
        return (Build.VERSION.SDK_INT == 24 || Build.VERSION.SDK_INT == 25) ? context.isDeviceProtectedStorage() || !a() : Build.VERSION.SDK_INT <= 25;
    }
}
