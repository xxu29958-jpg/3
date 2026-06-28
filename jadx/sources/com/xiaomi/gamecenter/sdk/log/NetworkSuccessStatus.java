package com.xiaomi.gamecenter.sdk.log;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public enum NetworkSuccessStatus {
    FIRST_REQUEST,
    OK,
    RESULT_EMPTY_ERROR,
    NO_ANYMORE,
    IO_ERROR;

    public static ChangeQuickRedirect changeQuickRedirect;

    public static NetworkSuccessStatus valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 909, new Class[]{String.class}, NetworkSuccessStatus.class);
        return (NetworkSuccessStatus) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(NetworkSuccessStatus.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static NetworkSuccessStatus[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 908, new Class[0], NetworkSuccessStatus[].class);
        return (NetworkSuccessStatus[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }
}
