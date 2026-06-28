package com.xiaomi.onetrack.api;

/* JADX INFO: loaded from: classes3.dex */
class aa implements Runnable {
    final /* synthetic */ boolean a;
    final /* synthetic */ c b;

    aa(c cVar, boolean z) {
        this.b = cVar;
        this.a = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b.g.a(this.a);
        com.xiaomi.onetrack.util.ab.a(com.xiaomi.onetrack.util.s.a(this.b.e), this.a);
    }
}
