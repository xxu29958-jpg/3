package com.xiaomi.gamecenter.sdk;

import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public enum MiAppType {
    offline,
    online;

    public static ChangeQuickRedirect changeQuickRedirect;

    public static MiAppType valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, SDefine.gN, new Class[]{String.class}, MiAppType.class);
        return (MiAppType) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(MiAppType.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static MiAppType[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, SDefine.gM, new Class[0], MiAppType[].class);
        return (MiAppType[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }
}
