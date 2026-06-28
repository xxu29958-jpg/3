package com.xiaomi.onetrack.api;

import com.xiaomi.onetrack.OneTrack;

/* JADX INFO: loaded from: classes3.dex */
class av implements Runnable {
    final /* synthetic */ au a;

    av(au auVar) {
        this.a = auVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        com.xiaomi.onetrack.util.p.a().a((Boolean) true);
        if (OneTrack.isRestrictGetNetworkInfo()) {
            ah.a().f();
        }
    }
}
