package com.xiaomi.onetrack.b;

import com.xiaomi.onetrack.util.q;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
class i implements Runnable {
    final /* synthetic */ ArrayList a;
    final /* synthetic */ h b;

    i(h hVar, ArrayList arrayList) {
        this.b = hVar;
        this.a = arrayList;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        if (q.a) {
            q.a("ConfigDbManager", "update: " + this.a);
        }
        this.b.b((ArrayList<k>) this.a);
        this.b.c((ArrayList<k>) this.a);
    }
}
