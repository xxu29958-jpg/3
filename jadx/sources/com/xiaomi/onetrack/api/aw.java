package com.xiaomi.onetrack.api;

/* JADX INFO: loaded from: classes3.dex */
class aw implements Runnable {
    final /* synthetic */ au a;

    aw(au auVar) {
        this.a = auVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (com.xiaomi.onetrack.c.j.b()) {
            this.a.b();
        }
    }
}
