package com.xiaomi.onetrack.api;

import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class j implements Runnable {
    final /* synthetic */ Map a;
    final /* synthetic */ c b;

    j(c cVar, Map map) {
        this.b = cVar;
        this.a = map;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.b.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.b.e.getAppId(), al.d, com.xiaomi.onetrack.h.d.a.e, "", 1);
            this.b.j().a(al.d, am.b(new JSONObject(this.a), this.b.e, this.b.g(al.d), this.b.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "userProfileIncrement map error:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.b.e.getAppId(), al.d, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.b.j(), this.b.e, this.b.g, al.d, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
