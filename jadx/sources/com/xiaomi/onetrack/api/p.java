package com.xiaomi.onetrack.api;

import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
class p implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ boolean b;
    final /* synthetic */ c c;

    p(c cVar, String str, boolean z) {
        this.c = cVar;
        this.a = str;
        this.b = z;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.c.i()) {
                return;
            }
            if (this.c.e.isAutoTrackActivityAction()) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.i, com.xiaomi.onetrack.h.d.a.e, "", 1);
                this.c.j().a(al.i, am.a(this.a, al.i, this.c.e, this.c.g(al.i), this.b, this.c.g));
                if (com.xiaomi.onetrack.util.q.a) {
                    com.xiaomi.onetrack.util.q.a("BaseOneTrackImp", "trackPageStartAuto");
                    return;
                }
                return;
            }
            com.xiaomi.onetrack.util.q.a("BaseOneTrackImp", "config.autoTrackActivityAction is false, ignore onetrack_pa resume event");
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "auto trackPageStartAuto error: " + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.c.e.getAppId(), al.i, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.c.j(), this.c.e, this.c.g, al.i, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
