package com.netease.mobsec.sdk.oaid;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {
    public final /* synthetic */ Context a;

    public g(Context context) {
        this.a = context;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            h.a(this.a);
        } catch (Exception unused) {
        }
    }
}
