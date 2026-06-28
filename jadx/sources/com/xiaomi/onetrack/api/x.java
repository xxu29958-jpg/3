package com.xiaomi.onetrack.api;

import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
class x implements Runnable {
    final /* synthetic */ c a;

    x(c cVar) {
        this.a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (this.a.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.a.e.getAppId(), al.k, com.xiaomi.onetrack.h.d.a.e, "", 1);
            this.a.j().a(al.k, am.a(this.a.e, this.a.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "cta event error: " + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.a.e.getAppId(), al.k, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.a.j(), this.a.e, this.a.g, al.k, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
