package com.xiaomi.onetrack.api;

import com.xiaomi.onetrack.OneTrack;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class i implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ OneTrack.UserIdType b;
    final /* synthetic */ boolean c;
    final /* synthetic */ Map d;
    final /* synthetic */ c e;

    i(c cVar, String str, OneTrack.UserIdType userIdType, boolean z, Map map) {
        this.e = cVar;
        this.a = str;
        this.b = userIdType;
        this.c = z;
        this.d = map;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.e.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.e.e.getAppId(), "ot_login", com.xiaomi.onetrack.h.d.a.e, "", 1);
            com.xiaomi.onetrack.util.ab.f(this.a);
            com.xiaomi.onetrack.util.ab.g(this.b.getUserIdType());
            if (this.c) {
                return;
            }
            JSONObject jSONObjectA = com.xiaomi.onetrack.util.s.a((Map<String, Object>) this.d, false);
            Map map = this.d;
            if (map != null && jSONObjectA != null && map.size() != jSONObjectA.length()) {
                com.xiaomi.onetrack.h.d.b.a(this.e.e.getAppId(), "ot_login", com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n, 1);
                c.a(this.e.j(), this.e.e, this.e.g, "ot_login", com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n);
            }
            if (!com.xiaomi.onetrack.f.b.a(this.e.g.b())) {
                jSONObjectA.put("uid", this.a);
                jSONObjectA.put("uid_type", this.b.getUserIdType());
            }
            this.e.j().a("ot_login", am.c(jSONObjectA, this.e.e, this.e.g("ot_login"), this.e.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "login error:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.e.e.getAppId(), "ot_login", com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.e.j(), this.e.e, this.e.g, "ot_login", com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
