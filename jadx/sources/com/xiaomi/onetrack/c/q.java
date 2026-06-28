package com.xiaomi.onetrack.c;

/* JADX INFO: loaded from: classes3.dex */
class q implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ String b;
    final /* synthetic */ String c;
    final /* synthetic */ String d;
    final /* synthetic */ m e;

    q(m mVar, String str, String str2, String str3, String str4) {
        this.e = mVar;
        this.a = str;
        this.b = str2;
        this.c = str3;
        this.d = str4;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.e.a(this.a, this.b, this.c, this.d, true);
    }
}
