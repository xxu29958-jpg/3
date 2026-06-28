package com.xiaomi.onetrack.api;

/* JADX INFO: loaded from: classes3.dex */
class v implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ c b;

    v(c cVar, String str) {
        this.b = cVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            com.xiaomi.onetrack.util.p.a().a(this.a);
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "setInstanceId error: " + e.toString());
        }
    }
}
