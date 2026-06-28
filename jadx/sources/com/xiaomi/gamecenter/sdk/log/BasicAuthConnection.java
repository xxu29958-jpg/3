package com.xiaomi.gamecenter.sdk.log;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.IOException;
import java.io.InputStream;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLEncoder;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class BasicAuthConnection {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static int e = 10000;
    private static int f = 8000;
    private static final String g = "GET";
    private static final String h = "POST";
    private static final int j = 3;
    private static final String m = "sdk";
    private static final String n = "sdkPass";
    private String a;
    private URL c;
    private int i;
    private ConcurrentMap<String, String> b = new ConcurrentHashMap();
    private boolean d = true;
    private int k = 0;
    private int l = 0;

    public BasicAuthConnection() {
    }

    public BasicAuthConnection(String str) {
        if (TextUtils.isEmpty(str)) {
            throw new RuntimeException("Connection URL is Empty!!!!!!");
        }
        this.a = str;
    }

    public static void a(int i) {
        e = i;
    }

    public static void b(int i) {
        f = i;
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x0108 A[Catch: IOException -> 0x013c, PHI: r1
  0x0108: PHI (r1v8 java.io.PrintWriter) = (r1v5 java.io.PrintWriter), (r1v6 java.io.PrintWriter), (r1v7 java.io.PrintWriter), (r1v9 java.io.PrintWriter) binds: [B:36:0x0106, B:44:0x011b, B:57:0x0139, B:51:0x012b] A[DONT_GENERATE, DONT_INLINE], TryCatch #17 {IOException -> 0x013c, blocks: (B:33:0x00fe, B:35:0x0103, B:37:0x0108, B:40:0x0111, B:42:0x0116, B:47:0x0121, B:49:0x0126, B:54:0x0131, B:56:0x0136), top: B:71:0x002c }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.xiaomi.gamecenter.sdk.log.c c(java.lang.String r13) {
        /*
            Method dump skipped, instruction units count: 317
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.log.BasicAuthConnection.c(java.lang.String):com.xiaomi.gamecenter.sdk.log.c");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:50:0x00db A[Catch: all -> 0x0118, TRY_ENTER, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:52:0x00e0 A[Catch: all -> 0x0118, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:54:0x00e5 A[Catch: all -> 0x0118, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x00ea A[Catch: all -> 0x0118, PHI: r5
  0x00ea: PHI (r5v6 java.io.InputStream) = (r5v4 java.io.InputStream), (r5v5 java.io.InputStream), (r5v7 java.io.InputStream) binds: [B:55:0x00e8, B:65:0x0102, B:73:0x0115] A[DONT_GENERATE, DONT_INLINE], TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:59:0x00f3 A[Catch: all -> 0x0118, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:61:0x00f8 A[Catch: all -> 0x0118, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x00fd A[Catch: all -> 0x0118, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x0108 A[Catch: all -> 0x0118, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:70:0x010d A[Catch: all -> 0x0118, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0112 A[Catch: all -> 0x0118, TRY_LEAVE, TryCatch #13 {all -> 0x0118, blocks: (B:50:0x00db, B:52:0x00e0, B:54:0x00e5, B:56:0x00ea, B:59:0x00f3, B:61:0x00f8, B:63:0x00fd, B:68:0x0108, B:70:0x010d, B:72:0x0112), top: B:85:0x0023 }] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v12 */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v14 */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v16, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r7v17 */
    /* JADX WARN: Type inference failed for: r7v18 */
    /* JADX WARN: Type inference failed for: r7v19 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v4, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r7v5, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r7v6, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Type inference failed for: r7v9 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.xiaomi.gamecenter.sdk.log.c e() {
        /*
            Method dump skipped, instruction units count: 285
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.log.BasicAuthConnection.e():com.xiaomi.gamecenter.sdk.log.c");
    }

    private void f() {
        ConcurrentMap<String, String> concurrentMap;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 879, new Class[0], Void.TYPE).isSupported || (concurrentMap = this.b) == null || concurrentMap.size() == 0 || !this.d) {
            return;
        }
        Set<String> setKeySet = this.b.keySet();
        try {
            String query = new URL(this.a).getQuery();
            StringBuilder sb = new StringBuilder(this.a);
            if (TextUtils.isEmpty(query)) {
                sb.append("?");
            } else {
                sb.append(com.alipay.sdk.m.s.a.n);
            }
            for (String str : setKeySet) {
                sb.append(str);
                sb.append("=");
                sb.append(this.b.get(str));
                sb.append(com.alipay.sdk.m.s.a.n);
            }
            sb.deleteCharAt(sb.length() - 1);
            this.a = sb.toString();
        } catch (MalformedURLException unused) {
        }
    }

    private static String g() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 882, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : "Basic ".concat(new String(com.xiaomi.gamecenter.sdk.utils.a.a(String.format("%s:%s", m, n).getBytes())));
    }

    public c a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 873, new Class[0], c.class);
        return patchProxyResultProxy.isSupported ? (c) patchProxyResultProxy.result : a((String) null);
    }

    public c a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 874, new Class[]{String.class}, c.class);
        return patchProxyResultProxy.isSupported ? (c) patchProxyResultProxy.result : this.d ? e() : c(str);
    }

    public c a(String str, int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, 875, new Class[]{String.class, Integer.TYPE}, c.class);
        if (patchProxyResultProxy.isSupported) {
            return (c) patchProxyResultProxy.result;
        }
        a(i);
        b(i);
        return this.d ? e() : c(str);
    }

    public String a(InputStream inputStream) throws IOException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream}, this, changeQuickRedirect, false, 878, new Class[]{InputStream.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        StringBuffer stringBuffer = new StringBuffer();
        byte[] bArr = new byte[4096];
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                return stringBuffer.toString();
            }
            stringBuffer.append(new String(bArr, 0, i));
        }
    }

    public void a(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 871, new Class[]{String.class, String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        this.b.put(str, str2);
    }

    public void a(HashMap<String, String> map) {
        if (PatchProxy.proxy(new Object[]{map}, this, changeQuickRedirect, false, 872, new Class[]{HashMap.class}, Void.TYPE).isSupported || map == null || map.size() == 0) {
            return;
        }
        for (String str : map.keySet()) {
            this.b.put(str, map.get(str));
        }
    }

    public void a(boolean z) {
        this.d = z;
    }

    public JSONObject b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 880, new Class[0], JSONObject.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONObject) patchProxyResultProxy.result;
        }
        ConcurrentMap<String, String> concurrentMap = this.b;
        if (concurrentMap == null || concurrentMap.size() == 0) {
            return null;
        }
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry<String, String> entry : this.b.entrySet()) {
            if (!TextUtils.isEmpty(entry.getValue())) {
                try {
                    jSONObject.put(entry.getKey(), URLEncoder.encode(entry.getValue(), "UTF-8"));
                } catch (Exception unused) {
                }
            }
        }
        return jSONObject;
    }

    public void b(String str) {
        this.a = str;
    }

    public String c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 881, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        ConcurrentMap<String, String> concurrentMap = this.b;
        if (concurrentMap != null && concurrentMap.size() != 0) {
            StringBuilder sb = new StringBuilder();
            ArrayList<String> arrayList = new ArrayList(this.b.keySet());
            Collections.sort(arrayList, Collator.getInstance());
            for (String str : arrayList) {
                sb.append(str);
                sb.append("=");
                try {
                    sb.append(URLEncoder.encode(this.b.get(str), "UTF-8"));
                } catch (Exception unused) {
                    sb.append("");
                }
                sb.append(com.alipay.sdk.m.s.a.n);
            }
            int length = sb.length();
            if (length > 1) {
                return sb.deleteCharAt(length - 1).toString();
            }
        }
        return "";
    }

    public void c(int i) {
        this.k = i;
    }

    public String d() {
        return this.a;
    }

    public void d(int i) {
        this.l = i;
    }
}
