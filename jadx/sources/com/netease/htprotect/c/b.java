package com.netease.htprotect.c;

import android.content.Context;
import com.netease.htprotect.c.a.c;

/* JADX INFO: loaded from: classes.dex */
public final class b implements a {
    private static String a(String str, String str2) {
        char[] charArray = str2.toCharArray();
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < str.length(); i++) {
            stringBuffer.append((char) (str.charAt(i) ^ charArray[i % charArray.length]));
        }
        return stringBuffer.toString();
    }

    @Override // com.netease.htprotect.c.a
    public final int a(Context context) {
        if (context == null) {
            return 0;
        }
        char[] charArray = "1?@\u0011".toCharArray();
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < 12; i++) {
            stringBuffer.append((char) ("\u007fZ4Yeo2~EZ#e".charAt(i) ^ charArray[i % charArray.length]));
        }
        c.a(context, stringBuffer.toString(), null, null);
        return 1;
    }

    @Override // com.netease.htprotect.c.a
    public final void b(Context context) {
        char[] charArray = "1?@\u0011".toCharArray();
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < 12; i++) {
            stringBuffer.append((char) ("\u007fZ4Yeo2~EZ#e".charAt(i) ^ charArray[i % charArray.length]));
        }
        c.a(context, stringBuffer.toString(), null, null);
    }
}
