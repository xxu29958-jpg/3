package com.xiaomi.onetrack.b;

import com.xiaomi.onetrack.b.a;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
class d implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ a.b b;

    d(a.b bVar, String str) {
        this.b = bVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        a.b((List<String>) Arrays.asList(this.a));
        a.G.put(this.a, false);
    }
}
