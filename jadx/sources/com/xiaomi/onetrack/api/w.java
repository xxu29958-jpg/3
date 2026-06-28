package com.xiaomi.onetrack.api;

import com.xiaomi.onetrack.ServiceQualityEvent;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
class w implements Runnable {
    final /* synthetic */ ServiceQualityEvent a;
    final /* synthetic */ c b;

    w(c cVar, ServiceQualityEvent serviceQualityEvent) {
        this.b = cVar;
        this.a = serviceQualityEvent;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (this.b.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.b.e.getAppId(), al.e, com.xiaomi.onetrack.h.d.a.e, "", 1);
            this.b.j().a(al.e, am.a(this.a, this.b.e, this.b.g));
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "trackNetAvailableEvent error: " + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.b.e.getAppId(), al.e, com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.b.j(), this.b.e, this.b.g, al.e, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
