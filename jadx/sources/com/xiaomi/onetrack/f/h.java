package com.xiaomi.onetrack.f;

import android.content.Context;
import com.xiaomi.onetrack.api.ah;
import com.xiaomi.onetrack.util.p;

/* JADX INFO: loaded from: classes3.dex */
class h implements Runnable {
    final /* synthetic */ Context a;
    final /* synthetic */ g b;

    h(g gVar, Context context) {
        this.b = gVar;
        this.a = context;
    }

    @Override // java.lang.Runnable
    public void run() {
        p.a().a((Boolean) false);
        com.xiaomi.onetrack.c.a.a();
        ah.a().d();
        ah.a().f();
        com.xiaomi.onetrack.c.d.a(this.a);
    }
}
