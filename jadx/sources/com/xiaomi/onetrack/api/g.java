package com.xiaomi.onetrack.api;

import java.util.Map;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
class g implements Runnable {
    final /* synthetic */ Map a;
    final /* synthetic */ c b;

    g(c cVar, Map map) {
        this.b = cVar;
        this.a = map;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.b.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.b.e.getAppId(), al.c, com.xiaomi.onetrack.h.d.a.e, "", 1);
            this.b.j().a(al.c, am.a(com.xiaomi.onetrack.util.s.a((Map<String, Object>) this.a, false), this.b.e, this.b.g(al.c), this.b.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "setUserProfile map error:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.b.e.getAppId(), al.c, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.b.j(), this.b.e, this.b.g, al.c, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
