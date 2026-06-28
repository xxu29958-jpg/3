package com.xiaomi.onetrack.util;

import android.os.Looper;

/* JADX INFO: loaded from: classes3.dex */
public class x {
    private static final String a = "ProcessUtil";

    public static boolean a() {
        return Looper.myLooper() == Looper.getMainLooper();
    }
}
