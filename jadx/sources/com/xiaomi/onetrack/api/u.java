package com.xiaomi.onetrack.api;

import android.text.TextUtils;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
class u implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ c b;

    u(c cVar, String str) {
        this.b = cVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            String strA = com.xiaomi.onetrack.util.l.a(com.xiaomi.onetrack.util.s.a(this.b.e));
            if (TextUtils.isEmpty(strA)) {
                return;
            }
            JSONObject jSONObject = new JSONObject(strA);
            jSONObject.remove(this.a);
            com.xiaomi.onetrack.util.l.a(com.xiaomi.onetrack.util.s.a(this.b.e), jSONObject.toString());
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "removeCommonProperty error:" + e.toString());
        }
    }
}
