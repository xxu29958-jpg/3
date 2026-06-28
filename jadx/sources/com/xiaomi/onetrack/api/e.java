package com.xiaomi.onetrack.api;

import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class e implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ c b;

    e(c cVar, String str) {
        this.b = cVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.b.i()) {
                return;
            }
            JSONArray jSONArray = new JSONArray(this.a);
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject == null || !jSONObjectOptJSONObject.has(am.b) || !jSONObjectOptJSONObject.has(am.a)) {
                    com.xiaomi.onetrack.util.q.a("BaseOneTrackImp", "h5 json is empty or has no \"H\" or \"B\" ");
                } else {
                    an anVar = new an(jSONObjectOptJSONObject.optJSONObject(am.b));
                    if (!this.b.f(anVar.a())) {
                        this.b.j().a(anVar.a(), am.a(anVar, jSONObjectOptJSONObject.optJSONObject(am.a), this.b.e, this.b.g(anVar.a()), this.b.g));
                    }
                }
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "trackEventFromH5 error: " + e.toString());
        }
    }
}
