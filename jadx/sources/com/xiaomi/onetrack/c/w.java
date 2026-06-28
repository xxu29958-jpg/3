package com.xiaomi.onetrack.c;

/* JADX INFO: loaded from: classes3.dex */
class w implements Runnable {
    final /* synthetic */ boolean a;
    final /* synthetic */ v b;

    w(v vVar, boolean z) {
        this.b = vVar;
        this.a = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b.a();
        try {
            if (this.a) {
                int[] iArr = {0, 1, 2};
                for (int i = 0; i < 3; i++) {
                    int i2 = iArr[i];
                    int iA = com.xiaomi.onetrack.b.m.a(i2);
                    if (!this.b.hasMessages(i2)) {
                        this.b.sendEmptyMessageDelayed(i2, iA);
                    }
                }
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.a("UploadTimer", "netReceiver error: " + e);
        }
    }
}
