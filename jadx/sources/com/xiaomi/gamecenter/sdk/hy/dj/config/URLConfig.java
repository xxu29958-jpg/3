package com.xiaomi.gamecenter.sdk.hy.dj.config;

import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public final class URLConfig {
    public static final String a = "/order-manager/order/v3/getTransactionData";
    public static final String b = "/order-manager/order/v3/queryReceiptStatus";
    public static ChangeQuickRedirect changeQuickRedirect;

    public static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 702, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://staging.mis.g.mi.com/order-manager/order/v3/getTransactionData" : "https://mis.g.mi.com/order-manager/order/v3/getTransactionData";
    }

    public static String b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 703, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://staging.mis.g.mi.com/order-manager/order/v3/queryReceiptStatus" : "https://mis.g.mi.com/order-manager/order/v3/queryReceiptStatus";
    }
}
