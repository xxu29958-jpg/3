package com.xiaomi.onetrack.c;

import com.xiaomi.onetrack.api.ao;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
final class l implements Runnable {
    final /* synthetic */ ao a;

    l(ao aoVar) {
        this.a = aoVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            List<JSONObject> listC = j.c();
            if (listC != null && listC.size() > 0) {
                com.xiaomi.onetrack.util.q.a("NetworkAccessManager", "cache file has " + listC.size() + " events, start to upload");
                for (JSONObject jSONObject : listC) {
                    this.a.a(jSONObject.optString(j.b), jSONObject.optString("data"));
                }
            }
            j.c(true);
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("NetworkAccessManager", "cta event error: " + e.getMessage());
        }
        boolean unused = j.k = false;
    }
}
