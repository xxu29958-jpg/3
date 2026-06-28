package com.xiaomi.onetrack.c;

/* JADX INFO: loaded from: classes3.dex */
class n implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ String b;
    final /* synthetic */ String c;
    final /* synthetic */ m d;

    n(m mVar, String str, String str2, String str3) {
        this.d = mVar;
        this.a = str;
        this.b = str2;
        this.c = str3;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.d.c(this.a, this.b, this.c, null);
    }
}
