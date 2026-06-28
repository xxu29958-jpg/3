package com.xiaomi.onetrack.api;

import android.text.TextUtils;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class r implements Runnable {
    final /* synthetic */ boolean a;
    final /* synthetic */ c b;

    r(c cVar, boolean z) {
        this.b = cVar;
        this.a = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (this.b.i()) {
                return;
            }
            if (!this.b.e.isAutoTrackActivityAction()) {
                com.xiaomi.onetrack.util.q.a("BaseOneTrackImp", "config.autoTrackActivityAction is false, ignore onetrack_pa pause event");
                return;
            }
            String strU = com.xiaomi.onetrack.util.ab.u();
            if (TextUtils.isEmpty(strU)) {
                return;
            }
            JSONObject jSONObject = new JSONObject(strU);
            this.b.j().a(al.i, jSONObject.put(am.a, jSONObject.optJSONObject(am.a).put(al.x, this.a)).toString());
            if (com.xiaomi.onetrack.util.q.a) {
                com.xiaomi.onetrack.util.q.a("BaseOneTrackImp", "trackPageEndAuto");
            }
            com.xiaomi.onetrack.util.ab.h("");
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "trackPageEndAuto error:" + e.toString());
        }
    }
}
