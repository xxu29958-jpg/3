package com.xiaomi.onetrack.c;

import com.xiaomi.onetrack.api.ah;

/* JADX INFO: loaded from: classes3.dex */
final class k implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ String b;

    k(String str, String str2) {
        this.a = str;
        this.b = str2;
    }

    @Override // java.lang.Runnable
    public void run() {
        ah.a().e();
        j.c(this.a, this.b);
    }
}
