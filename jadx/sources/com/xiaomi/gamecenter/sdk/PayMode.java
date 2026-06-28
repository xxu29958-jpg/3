package com.xiaomi.gamecenter.sdk;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public enum PayMode {
    simple,
    custom;

    public static ChangeQuickRedirect changeQuickRedirect;

    public static PayMode valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 255, new Class[]{String.class}, PayMode.class);
        return (PayMode) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(PayMode.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static PayMode[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 254, new Class[0], PayMode[].class);
        return (PayMode[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }
}
