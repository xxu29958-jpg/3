package com.xiaomi.onetrack.api;

/* JADX INFO: loaded from: classes3.dex */
class at implements Runnable {
    final /* synthetic */ int a;
    final /* synthetic */ as b;

    at(as asVar, int i) {
        this.b = asVar;
        this.a = i;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (com.xiaomi.onetrack.c.j.b() && this.a == 2) {
            com.xiaomi.onetrack.c.y.a().a(0, true);
            com.xiaomi.onetrack.c.y.a().a(1, true);
            com.xiaomi.onetrack.a.c.b.a().b();
        }
    }
}
