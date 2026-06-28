package com.xiaomi.gamecenter.sdk;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public enum ScreenOrientation {
    horizontal,
    vertical;

    public static ChangeQuickRedirect changeQuickRedirect;

    public static ScreenOrientation valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 357, new Class[]{String.class}, ScreenOrientation.class);
        return (ScreenOrientation) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(ScreenOrientation.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static ScreenOrientation[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 356, new Class[0], ScreenOrientation[].class);
        return (ScreenOrientation[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }
}
