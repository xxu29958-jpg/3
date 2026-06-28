package com.xiaomi.gamecenter.sdk.entry;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public enum DebugMode {
    ONLINE,
    SANDBOX;

    public static ChangeQuickRedirect changeQuickRedirect;

    public static DebugMode valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 556, new Class[]{String.class}, DebugMode.class);
        return (DebugMode) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(DebugMode.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static DebugMode[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 555, new Class[0], DebugMode[].class);
        return (DebugMode[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }
}
