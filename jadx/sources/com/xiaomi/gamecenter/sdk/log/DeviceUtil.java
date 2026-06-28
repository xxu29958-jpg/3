package com.xiaomi.gamecenter.sdk.log;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Environment;
import android.os.StatFs;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class DeviceUtil {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 889, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
        return b(statFs.getBlockSizeLong() * statFs.getBlockCountLong());
    }

    private static String a(double d) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Double(d)}, null, changeQuickRedirect, true, 890, new Class[]{Double.TYPE}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        double d2 = (d / 1024.0d) / 1024.0d;
        if (d2 <= 128.0d) {
            return ((int) d2) + "M";
        }
        if (d2 <= 256.0d) {
            return "256M";
        }
        if (d2 <= 512.0d) {
            return "512M";
        }
        return ((long) Math.ceil(d2 / 1024.0d)) + "G";
    }

    public static String a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 888, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (context == null) {
            return SDefine.p;
        }
        ActivityManager activityManager = (ActivityManager) context.getApplicationContext().getSystemService("activity");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        if (activityManager != null) {
            activityManager.getMemoryInfo(memoryInfo);
        }
        return a(memoryInfo.totalMem);
    }

    private static String b(double d) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Double(d)}, null, changeQuickRedirect, true, 891, new Class[]{Double.TYPE}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        double d2 = (d / 1024.0d) / 1024.0d;
        if (d2 > 524288.0d) {
            return ((long) Math.ceil((d2 / 1024.0d) / 1024.0d)) + "T";
        }
        if (d2 > 262144.0d) {
            return "512G";
        }
        if (d2 > 131072.0d) {
            return "256G";
        }
        if (d2 > 65536.0d) {
            return "128G";
        }
        if (d2 > 32768.0d) {
            return "64G";
        }
        if (d2 > 16384.0d) {
            return "32G";
        }
        if (d2 > 8192.0d) {
            return "16G";
        }
        if (d2 > 4096.0d) {
            return "8G";
        }
        if (d2 > 2048.0d) {
            return "4G";
        }
        if (d2 > 1024.0d) {
            return "2G";
        }
        if (d2 > 512.0d) {
            return "1G";
        }
        return ((long) d2) + "M";
    }
}
