package com.xiaomi.onetrack.api;

import com.xiaomi.onetrack.CrashAnalysis;
import java.util.Arrays;
import java.util.Map;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
class f implements Runnable {
    final /* synthetic */ boolean a;
    final /* synthetic */ String b;
    final /* synthetic */ Map c;
    final /* synthetic */ String d;
    final /* synthetic */ String e;
    final /* synthetic */ String f;
    final /* synthetic */ String g;
    final /* synthetic */ long h;
    final /* synthetic */ c i;

    f(c cVar, boolean z, String str, Map map, String str2, String str3, String str4, String str5, long j) {
        this.i = cVar;
        this.a = z;
        this.b = str;
        this.c = map;
        this.d = str2;
        this.e = str3;
        this.f = str4;
        this.g = str5;
        this.h = j;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.i.i()) {
                return;
            }
            com.xiaomi.onetrack.h.d.b.a(this.i.e.getAppId(), "onetrack_bug_report", com.xiaomi.onetrack.h.d.a.e, "", 1);
            if (!this.a || Arrays.asList("java", CrashAnalysis.ANR_CRASH, CrashAnalysis.NATIVE_CRASH).contains(this.b)) {
                this.i.j().a("onetrack_bug_report", am.a(this.d, this.e, this.b, this.f, this.g, this.h, this.i.e, this.i.d((Map<String, Object>) this.c), this.i.g, this.a));
            } else {
                com.xiaomi.onetrack.util.q.c("BaseOneTrackImp", "track custom exception failed, crashType invalid!!!");
                com.xiaomi.onetrack.h.d.b.a(this.i.e.getAppId(), "onetrack_bug_report", com.xiaomi.onetrack.h.d.a.f, com.xiaomi.onetrack.h.d.a.n, 1);
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "trackException error: " + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.i.e.getAppId(), "onetrack_bug_report", com.xiaomi.onetrack.h.d.a.g, "", 1);
                c.a(this.i.j(), this.i.e, this.i.g, "onetrack_bug_report", com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }
}
