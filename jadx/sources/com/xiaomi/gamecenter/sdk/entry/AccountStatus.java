package com.xiaomi.gamecenter.sdk.entry;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public enum AccountStatus {
    LOCAL,
    SERVICE;

    public static ChangeQuickRedirect changeQuickRedirect;

    public static AccountStatus valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 546, new Class[]{String.class}, AccountStatus.class);
        return (AccountStatus) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(AccountStatus.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static AccountStatus[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 545, new Class[0], AccountStatus[].class);
        return (AccountStatus[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }
}
