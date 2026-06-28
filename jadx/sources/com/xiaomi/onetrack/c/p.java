package com.xiaomi.onetrack.c;

/* JADX INFO: loaded from: classes3.dex */
class p implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ m b;

    p(m mVar, String str) {
        this.b = mVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b.a((String) null, (String) null, (String) null, this.a, false);
    }
}
