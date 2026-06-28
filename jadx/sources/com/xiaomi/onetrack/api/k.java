package com.xiaomi.onetrack.api;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class k implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ Number b;
    final /* synthetic */ c c;

    k(c cVar, String str, Number number) {
        this.c = cVar;
        this.a = str;
        this.b = number;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.c.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.d, com.xiaomi.onetrack.h.d.a.e, "", 1);
            this.c.j().a(al.d, am.b(new JSONObject().put(this.a, this.b), this.c.e, this.c.g(al.d), this.c.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "userProfileIncrement single error:" + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.d, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.c.j(), this.c.e, this.c.g, al.d, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
