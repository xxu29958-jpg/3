package com.xiaomi.gamecenter.sdk.hy.dj.utils;

import android.util.Base64;
import cn.thinkingdata.core.router.TRouterMap;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public final class URLBase64 {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static String a(byte[] bArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 823, new Class[]{byte[].class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : Base64.encodeToString(bArr, 10).replaceAll("=", TRouterMap.DOT);
    }

    public static byte[] a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 824, new Class[]{String.class}, byte[].class);
        return patchProxyResultProxy.isSupported ? (byte[]) patchProxyResultProxy.result : Base64.decode(str, 8);
    }
}
