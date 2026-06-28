package com.xiaomi.gamecenter.sdk.utils;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class f {
    public static ChangeQuickRedirect changeQuickRedirect;

    private f() {
    }

    public static String a(List<ParamEntry> list) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{list}, null, changeQuickRedirect, true, 1886, new Class[]{List.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        Collections.sort(list, new Comparator<ParamEntry>() { // from class: com.xiaomi.gamecenter.sdk.utils.f.1
            public static ChangeQuickRedirect changeQuickRedirect;

            public int a(ParamEntry paramEntry, ParamEntry paramEntry2) {
                PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{paramEntry, paramEntry2}, this, changeQuickRedirect, false, 1887, new Class[]{ParamEntry.class, ParamEntry.class}, Integer.TYPE);
                return patchProxyResultProxy2.isSupported ? ((Integer) patchProxyResultProxy2.result).intValue() : paramEntry.a().compareTo(paramEntry2.a());
            }

            @Override // java.util.Comparator
            public /* synthetic */ int compare(ParamEntry paramEntry, ParamEntry paramEntry2) {
                PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{paramEntry, paramEntry2}, this, changeQuickRedirect, false, 1888, new Class[]{Object.class, Object.class}, Integer.TYPE);
                return patchProxyResultProxy2.isSupported ? ((Integer) patchProxyResultProxy2.result).intValue() : a(paramEntry, paramEntry2);
            }
        });
        StringBuffer stringBuffer = new StringBuffer();
        for (ParamEntry paramEntry : list) {
            stringBuffer.append(paramEntry.a()).append("=").append(paramEntry.b()).append(com.alipay.sdk.m.s.a.n);
        }
        String string = stringBuffer.toString();
        return string.endsWith(com.alipay.sdk.m.s.a.n) ? string.substring(0, string.length() - 1) : string;
    }
}
