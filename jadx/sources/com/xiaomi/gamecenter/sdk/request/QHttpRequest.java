package com.xiaomi.gamecenter.sdk.request;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import cz.msebera.android.httpclient.client.utils.URLEncodedUtils;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class QHttpRequest {
    public static ChangeQuickRedirect changeQuickRedirect;
    String a;
    byte[] b;
    RequestMethod c;
    String d;
    boolean e;
    private int f = 20000;
    private Map<String, String> g = new HashMap();

    public enum RequestMethod {
        GET,
        POST;

        public static ChangeQuickRedirect changeQuickRedirect;

        public static RequestMethod valueOf(String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1083, new Class[]{String.class}, RequestMethod.class);
            return (RequestMethod) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(RequestMethod.class, str));
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static RequestMethod[] valuesCustom() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1082, new Class[0], RequestMethod[].class);
            return (RequestMethod[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
        }
    }

    private QHttpRequest(String str, byte[] bArr, RequestMethod requestMethod, String str2, boolean z) {
        this.a = str;
        this.c = requestMethod;
        if (bArr != null) {
            str2 = (str2 == null || str2.length() == 0) ? URLEncodedUtils.CONTENT_TYPE : str2;
            byte[] bArr2 = new byte[bArr.length];
            this.b = bArr2;
            System.arraycopy(bArr, 0, bArr2, 0, bArr2.length);
            if (this.c == RequestMethod.GET) {
                this.c = RequestMethod.POST;
            }
        }
        this.d = str2;
        this.e = z;
    }

    public static QHttpRequest a(String str, RequestMethod requestMethod, byte[] bArr, String str2, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, requestMethod, bArr, str2, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 1080, new Class[]{String.class, RequestMethod.class, byte[].class, String.class, Boolean.TYPE}, QHttpRequest.class);
        if (patchProxyResultProxy.isSupported) {
            return (QHttpRequest) patchProxyResultProxy.result;
        }
        if (requestMethod == RequestMethod.POST && bArr == null) {
            return null;
        }
        if (requestMethod == RequestMethod.POST && str2 == null) {
            str2 = URLEncodedUtils.CONTENT_TYPE;
        }
        return new QHttpRequest(str, bArr, requestMethod, str2, z);
    }

    public String a() {
        return this.a;
    }

    public void a(int i) {
        this.f = i;
    }

    public void a(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 1081, new Class[]{String.class, String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        this.g.put(str, str2);
    }

    public byte[] b() {
        return this.b;
    }

    public String c() {
        return this.d;
    }

    public int d() {
        return this.f;
    }

    public Map<String, String> e() {
        return this.g;
    }
}
