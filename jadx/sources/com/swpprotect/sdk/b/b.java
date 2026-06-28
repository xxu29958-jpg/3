package com.swpprotect.sdk.b;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class b implements a {
    @Override // com.swpprotect.sdk.b.a
    public final int a() {
        System.loadLibrary(a("Ä?.DÅ+&Dæ", "\u0082^G6"));
        return 1;
    }

    public String a(String str, String str2) {
        char[] charArray = str2.toCharArray();
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < str.length(); i++) {
            stringBuffer.append((char) (str.charAt(i) ^ charArray[i % charArray.length]));
        }
        return stringBuffer.toString();
    }

    @Override // com.swpprotect.sdk.b.a
    public final void a(Context context) throws Throwable {
        try {
            c.a(context, a("Ä?.DÅ+&Dæ", "\u0082^G6"));
        } catch (UnsatisfiedLinkError unused) {
        }
    }
}
