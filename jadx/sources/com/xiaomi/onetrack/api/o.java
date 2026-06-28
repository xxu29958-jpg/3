package com.xiaomi.onetrack.api;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
class o implements Runnable {
    final /* synthetic */ c a;

    o(c cVar) {
        this.a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            com.xiaomi.onetrack.util.q.a();
            com.xiaomi.onetrack.util.r.a();
            com.xiaomi.onetrack.b.a.a().a(this.a.e.getAppId());
            if (com.xiaomi.onetrack.util.aa.b(this.a.e.getAdEventAppId())) {
                ah.a().c();
                com.xiaomi.onetrack.b.a.a().a(this.a.e.getAdEventAppId());
            }
            if (com.xiaomi.onetrack.util.ab.w() == 0) {
                com.xiaomi.onetrack.util.ab.h(System.currentTimeMillis());
            }
            if (!TextUtils.isEmpty(this.a.e.getInstanceId())) {
                com.xiaomi.onetrack.util.p.a().a(this.a.e.getInstanceId());
            }
            this.a.h();
            com.xiaomi.onetrack.util.d.a();
            com.xiaomi.onetrack.c.j.c(false);
            com.xiaomi.onetrack.c.m.a().b(this.a.e.getAppId());
        } catch (Throwable th) {
            com.xiaomi.onetrack.util.q.b("BaseOneTrackImp", "init WorkerExecutor execute throwable:" + th.getMessage());
        }
    }
}
