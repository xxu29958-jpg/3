package com.xiaomi.gamecenter.sdk.request;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class QHttpResponse {
    public static ChangeQuickRedirect changeQuickRedirect;
    String a;
    byte[] b;
    long c;
    String d;
    String e;
    String f = "";
    int g = -1;
    ArrayList<String> h = new ArrayList<>(1);
    HashMap<String, List<String>> i = new HashMap<>(6);

    public byte[] a() {
        return this.b;
    }

    public long b() {
        return this.c;
    }

    public String c() {
        return this.d;
    }

    public String d() {
        return this.e;
    }

    public String e() {
        return this.f;
    }

    public int f() {
        return this.g;
    }

    public String[] g() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1084, new Class[0], String[].class);
        return (String[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : this.h.toArray(new String[0]));
    }

    public void h() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1085, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.h.clear();
        this.h = null;
        this.b = null;
        HashMap<String, List<String>> map = this.i;
        if (map != null) {
            map.clear();
        }
        this.i = null;
    }

    public final Map<String, List<String>> i() {
        return this.i;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1086, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return "QHttpResponse{url='" + this.a + "', contentLength=" + this.c + ", contentType='" + this.d + "', charset='" + this.e + "', errorMessage='" + this.f + "', responseCode=" + this.g + ", cookies=" + this.h + ", headers=" + this.i + '}';
    }
}
