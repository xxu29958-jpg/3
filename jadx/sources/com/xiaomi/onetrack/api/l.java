package com.xiaomi.onetrack.api;

import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class l implements Runnable {
    final /* synthetic */ boolean a;
    final /* synthetic */ Map b;
    final /* synthetic */ c c;

    l(c cVar, boolean z, Map map) {
        this.c = cVar;
        this.a = z;
        this.b = map;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.c.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), "ot_logout", com.xiaomi.onetrack.h.d.a.e, "", 1);
            if (!this.a) {
                JSONObject jSONObjectA = com.xiaomi.onetrack.util.s.a((Map<String, Object>) this.b, false);
                Map map = this.b;
                if (map != null && jSONObjectA != null && map.size() != jSONObjectA.length()) {
                    com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), "ot_logout", com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n, 1);
                    c.a(this.c.j(), this.c.e, this.c.g, "ot_logout", com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n);
                }
                if (!com.xiaomi.onetrack.f.b.a(this.c.g.b())) {
                    String strP = com.xiaomi.onetrack.util.ab.p();
                    String strR = com.xiaomi.onetrack.util.ab.r();
                    jSONObjectA.put("uid", strP);
                    jSONObjectA.put("uid_type", strR);
                }
                this.c.j().a("ot_logout", am.d(jSONObjectA, this.c.e, this.c.g("ot_logout"), this.c.g));
            }
            com.xiaomi.onetrack.util.ab.q();
            com.xiaomi.onetrack.util.ab.s();
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "logout error:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), "ot_logout", com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.c.j(), this.c.e, this.c.g, "ot_logout", com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
