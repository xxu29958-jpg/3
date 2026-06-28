package com.netease.mobsec.vt;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class d implements Runnable {
    public final String a;
    public final int b;
    public final String c;
    public final long d;

    public d(String str, int i, String str2, long j) {
        this.a = str;
        this.b = i;
        this.c = str2;
        this.d = j;
    }

    @Override // java.lang.Runnable
    public void run() {
        String str = this.a;
        String str2 = TextUtils.isEmpty(str) ? "" : str;
        String str3 = this.c;
        c cVar = new c(str2, this.b, TextUtils.isEmpty(str3) ? "" : str3, this.d);
        f fVarA = f.a();
        fVarA.getClass();
        try {
            fVarA.a.offer(cVar);
        } catch (Exception unused) {
        }
    }
}
