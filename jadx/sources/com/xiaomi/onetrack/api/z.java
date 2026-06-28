package com.xiaomi.onetrack.api;

/* JADX INFO: loaded from: classes3.dex */
class z implements Runnable {
    final /* synthetic */ c a;

    z(c cVar) {
        this.a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        com.xiaomi.onetrack.h.a.a.a().a(this.a.e.getAppId(), this.a.g, this.a.a());
    }
}
