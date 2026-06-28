package com.swpprotect.sdk.Ladder;

/* JADX INFO: loaded from: classes.dex */
class JNILadder {
    private static JNILadder a;

    private JNILadder() {
    }

    public static JNILadder a() {
        if (a == null) {
            a = new JNILadder();
        }
        return a;
    }

    public native String SA34AA01E60A4B128(int i, int i2, String[] strArr);

    public native int SAA92271DA8EC9F0F9(int i, int i2, String[] strArr);
}
