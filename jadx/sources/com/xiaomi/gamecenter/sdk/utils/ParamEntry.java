package com.xiaomi.gamecenter.sdk.utils;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class ParamEntry implements Map.Entry<String, String> {
    public static ChangeQuickRedirect changeQuickRedirect;
    String a;
    String b;

    public ParamEntry(String str, String str2) {
        this.a = str;
        this.b = str2;
    }

    public String a() {
        return this.a;
    }

    public String a(String str) {
        this.b = str;
        return str;
    }

    public String b() {
        return this.b;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [java.lang.Object, java.lang.String] */
    @Override // java.util.Map.Entry
    public /* synthetic */ String getKey() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1931, new Class[0], Object.class);
        if (!patchProxyResultProxy.isSupported) {
            return a();
        }
        ?? r0 = patchProxyResultProxy.result;
        return r0;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [java.lang.Object, java.lang.String] */
    @Override // java.util.Map.Entry
    public /* synthetic */ String getValue() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1930, new Class[0], Object.class);
        if (!patchProxyResultProxy.isSupported) {
            return b();
        }
        ?? r0 = patchProxyResultProxy.result;
        return r0;
    }

    /* JADX WARN: Type inference failed for: r9v3, types: [java.lang.Object, java.lang.String] */
    @Override // java.util.Map.Entry
    public /* synthetic */ String setValue(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1929, new Class[]{Object.class}, Object.class);
        if (!patchProxyResultProxy.isSupported) {
            return a(str);
        }
        ?? r9 = patchProxyResultProxy.result;
        return r9;
    }
}
