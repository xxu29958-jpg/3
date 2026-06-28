package com.xiaomi.onetrack.api;

import android.text.TextUtils;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class ag implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ Map b;
    final /* synthetic */ List c;
    final /* synthetic */ c d;

    ag(c cVar, String str, Map map, List list) {
        this.d = cVar;
        this.a = str;
        this.b = map;
        this.c = list;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.d.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.d.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.e, "", 1);
            if (TextUtils.isEmpty(this.d.e.getAdEventAppId())) {
                com.xiaomi.onetrack.util.q.a("BaseOneTrackImp", "adEventAppId is null,Please configure,event name:" + this.a);
                com.xiaomi.onetrack.h.d.b.a(this.d.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.o, 1);
                c.a(this.d.j(), this.d.e, this.d.g, this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.o);
                return;
            }
            if (this.d.e(this.a)) {
                com.xiaomi.onetrack.h.d.b.a(this.d.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.m, 1);
                c.a(this.d.j(), this.d.e, this.d.g, this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.m);
                return;
            }
            JSONObject jSONObjectA = com.xiaomi.onetrack.util.s.a((Map<String, Object>) this.b, true);
            Map map = this.b;
            if (map != null && jSONObjectA != null && map.size() != jSONObjectA.length()) {
                com.xiaomi.onetrack.h.d.b.a(this.d.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n, 1);
                c.a(this.d.j(), this.d.e, this.d.g, this.a, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n);
            }
            this.d.j().a(this.a, am.a(this.a, jSONObjectA, this.d.e, this.d.g(this.a), this.d.g, com.xiaomi.onetrack.util.s.a(this.c)));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "track map error: " + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.d.e.getAppId(), this.a, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.d.j(), this.d.e, this.d.g, this.a, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
