package com.xiaomi.onetrack.c;

/* JADX INFO: loaded from: classes3.dex */
class x implements Runnable {
    final /* synthetic */ v a;

    x(v vVar) {
        this.a = vVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.a.i.get()) {
            com.xiaomi.onetrack.b.e.b();
        }
        this.a.i.set(true);
    }
}
