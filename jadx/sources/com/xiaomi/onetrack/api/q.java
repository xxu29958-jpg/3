package com.xiaomi.onetrack.api;

import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
class q implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ long b;
    final /* synthetic */ c c;

    q(c cVar, String str, long j) {
        this.c = cVar;
        this.a = str;
        this.b = j;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.c.i()) {
                return;
            }
            if (this.c.e.isAutoTrackActivityAction()) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.i, com.xiaomi.onetrack.h.d.a.e, "", 1);
                com.xiaomi.onetrack.util.ab.h(am.a(this.a, al.i, this.b, this.c.e, this.c.g(al.i), this.c.g));
                return;
            }
            com.xiaomi.onetrack.util.q.a("BaseOneTrackImp", "config.autoTrackActivityAction is false, ignore onetrack_pa pause event");
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "savePageEndData error:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.i, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.c.j(), this.c.e, this.c.g, al.i, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
