package com.xiaomi.onetrack.api;

import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
class n implements Runnable {
    final /* synthetic */ c a;

    n(c cVar) {
        this.a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.a.i() || com.xiaomi.onetrack.util.ad.b(com.xiaomi.onetrack.util.ab.o())) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.a.e.getAppId(), "onetrack_dau", com.xiaomi.onetrack.h.d.a.e, "", 1);
            com.xiaomi.onetrack.util.ab.g(System.currentTimeMillis());
            this.a.j().a("onetrack_dau", am.a(this.a.e, this.a.g("onetrack_dau"), this.a.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "trackDau error  e:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.a.e.getAppId(), "onetrack_dau", com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.a.j(), this.a.e, this.a.g, "onetrack_dau", com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
