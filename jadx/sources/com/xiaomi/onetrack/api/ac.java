package com.xiaomi.onetrack.api;

/* JADX INFO: loaded from: classes3.dex */
class ac implements Runnable {
    final /* synthetic */ c a;

    ac(c cVar) {
        this.a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        com.xiaomi.onetrack.h.a.a.a().b(this.a.e.getAppId(), this.a.g, this.a.a());
        this.a.r();
    }
}
