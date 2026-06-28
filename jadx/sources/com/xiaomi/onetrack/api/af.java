package com.xiaomi.onetrack.api;

import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class af implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ Map b;
    final /* synthetic */ c c;

    af(c cVar, String str, Map map) {
        this.c = cVar;
        this.a = str;
        this.b = map;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.c.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.e, "", 1);
            if (this.c.e(this.a)) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.m, 1);
                c.a(this.c.j(), this.c.e, this.c.g, this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.m);
                return;
            }
            JSONObject jSONObjectA = com.xiaomi.onetrack.util.s.a((Map<String, Object>) this.b, true);
            Map map = this.b;
            if (map != null && jSONObjectA != null && map.size() != jSONObjectA.length()) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n, 1);
                c.a(this.c.j(), this.c.e, this.c.g, this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n);
            }
            this.c.j().a(this.a, am.a(this.a, jSONObjectA, this.c.e, this.c.g(this.a), this.c.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "track map error: " + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.c.j(), this.c.e, this.c.g, this.a, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
