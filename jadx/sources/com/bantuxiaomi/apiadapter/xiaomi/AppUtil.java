package com.bantuxiaomi.apiadapter.xiaomi;

import android.content.Context;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class AppUtil {
    private static final String TAG = "channel.xiaomi";

    public static void checkStackTrace(Context context) {
        String str;
        StackTraceElement[] stackTrace;
        boolean z = false;
        try {
            str = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).applicationInfo.className;
        } catch (PackageManager.NameNotFoundException unused) {
            str = "";
        }
        Log.d("channel.xiaomi", "str========" + str);
        if (TextUtils.isEmpty(str) || (stackTrace = Thread.currentThread().getStackTrace()) == null || stackTrace.length <= 0) {
            return;
        }
        int length = stackTrace.length;
        byte b = 0;
        while (true) {
            if (b >= length) {
                break;
            }
            StackTraceElement stackTraceElement = stackTrace[b];
            Log.d("channel.xiaomi", "stackTraceElement.getClassName():" + stackTraceElement.getClassName() + "&&&stackTraceElement.getMethodName():" + stackTraceElement.getMethodName());
            if (TextUtils.equals(str, stackTraceElement.getClassName()) && TextUtils.equals("onCreate", stackTraceElement.getMethodName())) {
                z = true;
                break;
            }
            b = (byte) (b + 1);
        }
        Log.d("channel.xiaomi", "bool========" + z);
    }
}
