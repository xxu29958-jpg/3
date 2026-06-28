package com.xiaomi.gamecenter.sdk.thread;

import android.os.Handler;
import android.os.Looper;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class GlobalMainHandler extends Handler {
    private static volatile GlobalMainHandler a;
    public static ChangeQuickRedirect changeQuickRedirect;

    public GlobalMainHandler() {
        super(Looper.getMainLooper());
    }

    public static GlobalMainHandler a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1118, new Class[0], GlobalMainHandler.class);
        if (patchProxyResultProxy.isSupported) {
            return (GlobalMainHandler) patchProxyResultProxy.result;
        }
        if (a == null) {
            synchronized (GlobalMainHandler.class) {
                if (a == null) {
                    a = new GlobalMainHandler();
                }
            }
        }
        return a;
    }

    public boolean b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1119, new Class[0], Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : Looper.getMainLooper() == Looper.myLooper();
    }
}
