package com.netease.htprotect.factory;

import android.content.Context;
import com.netease.htprotect.HTPCallback;

/* JADX INFO: loaded from: classes.dex */
public class JNIFactory {
    private static JNIFactory a;

    private JNIFactory() {
    }

    public static JNIFactory getInstance() {
        if (a == null) {
            a = new JNIFactory();
        }
        return a;
    }

    public native String d0f149b4da6ec477(int i, String str);

    public native String d8f5300ec791da421(String str, int i);

    public native void db8b1e50841128606(String str, String str2, int i);

    public native byte[] e3aa07afb863c1kva(byte[] bArr);

    public native String e9edd62242ad7aecf(String str, int i);

    public native void f190da6241bff18bf();

    public native void hccd63688a790ca65(Context context, String str, String str2, int i, HTPCallback hTPCallback);

    public native byte[] r25d273c7ad4065c1(String str, int i, boolean z);

    public native byte[] r25d273c7ad4065c3(byte[] bArr, int i, int i2, boolean z, int i3, boolean z2);

    public native String r316e12523620efb7(String str, int i);

    public native void t76euy9fu8bv485zh(String str, String str2, String str3, String str4, int i, String str5);

    public native void u233ace17d63ca9e(boolean z, int i, int i2, int i3, int i4, int i5);

    public native String w3facf96be4b4fd19(int i, String str);
}
