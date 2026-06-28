package com.xiaomi.onetrack.api;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class h implements Runnable {
    final /* synthetic */ Object a;
    final /* synthetic */ String b;
    final /* synthetic */ c c;

    h(c cVar, Object obj, String str) {
        this.c = cVar;
        this.a = obj;
        this.b = str;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.c.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.c, com.xiaomi.onetrack.h.d.a.e, "", 1);
            if (com.xiaomi.onetrack.util.s.b(this.a)) {
                this.c.j().a(al.c, am.a(new JSONObject().put(this.b, this.a), this.c.e, this.c.g(al.c), this.c.g));
            } else {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.c, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n, 1);
                c.a(this.c.j(), this.c.e, this.c.g, al.c, com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n);
                com.xiaomi.onetrack.util.s.a("BaseOneTrackImp", this.b);
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "setUserProfile single error:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.c, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.c.j(), this.c.e, this.c.g, al.c, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
