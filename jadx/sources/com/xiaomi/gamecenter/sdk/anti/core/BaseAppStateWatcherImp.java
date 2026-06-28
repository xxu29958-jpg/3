package com.xiaomi.gamecenter.sdk.anti.core;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import cz.msebera.android.httpclient.HttpStatus;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BaseAppStateWatcherImp implements c {
    public static ChangeQuickRedirect changeQuickRedirect;
    protected Context a;
    protected String b;
    private b c;

    public BaseAppStateWatcherImp(Context context) {
        this.a = context.getApplicationContext();
    }

    public b a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, HttpStatus.SC_FAILED_DEPENDENCY, new Class[0], b.class);
        if (patchProxyResultProxy.isSupported) {
            return (b) patchProxyResultProxy.result;
        }
        b bVar = this.c;
        if (bVar != null) {
            return bVar;
        }
        throw new IllegalStateException("should call setAppStateListener() before use it!");
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.c
    public void a(b bVar) {
        this.c = bVar;
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.c
    public String b() {
        return this.b;
    }
}
