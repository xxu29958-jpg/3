package com.bantuxiaomi.utility;

import android.util.Log;

/* JADX INFO: compiled from: LogHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class h {
    public static boolean a = false;
    private static final int b = -1;

    private static int c(String tag, String msg) {
        if (msg == null) {
            msg = "";
        }
        if (a) {
            return Log.i(tag, msg);
        }
        return -1;
    }

    public static int a(String tag, String msg) {
        if (msg == null) {
            msg = "";
        }
        if (a) {
            return Log.d(tag, msg);
        }
        return -1;
    }

    public static int b(String tag, String msg) {
        if (a) {
            return Log.e(tag, msg);
        }
        return -1;
    }

    private static int d(String tag, String msg) {
        if (msg == null) {
            msg = "";
        }
        if (a) {
            return Log.w(tag, msg);
        }
        return -1;
    }
}
