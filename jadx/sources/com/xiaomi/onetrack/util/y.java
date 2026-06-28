package com.xiaomi.onetrack.util;

import android.content.Context;
import android.text.TextUtils;
import java.util.Iterator;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class y {
    private static final String B = "/track/v4";
    private static final String C = "/track/key_get";
    private static final String D = "/api/v4/detail/config";
    private static final String E = "/api/v4/detail/config_common";
    private static final String F = "/api/v1/token";
    private static final String a = "RegionDomainManager";
    private static final String b = "CN";
    private static final String c = "INTL";
    private static final String d = "IN";
    private static final String e = "RU";
    private static final String f = "http://";
    private static final String g = "https://";
    private static String h = "";
    private static String i = "";
    private static String j = "";
    private static String k = "";
    private static String l = "";
    private static String m = "";
    private static String n = "";
    private static String o = "";
    private static String p = "";
    private static String q = "";
    private Context G;
    private static final byte[] r = {116, 114, 97, 99, 107, 105, 110, 103, 46, 109, 105, 117, 105, 46, 99, 111, 109};
    private static final byte[] s = {116, 114, 97, 99, 107, 105, 110, 103, 46, 105, 110, 116, 108, 46, 109, 105, 117, 105, 46, 99, 111, 109};
    private static final byte[] t = {116, 114, 97, 99, 107, 105, 110, 103, 46, 114, 117, 115, 46, 109, 105, 117, 105, 46, 99, 111, 109};
    private static final byte[] u = {116, 114, 97, 99, 107, 105, 110, 103, 46, 105, 110, 100, 105, 97, 46, 109, 105, 117, 105, 46, 99, 111, 109};
    private static final byte[] v = {116, 114, 97, 99, 107, 105, 110, 103, 46, 101, 117, 46, 109, 105, 117, 105, 46, 99, 111, 109};
    private static final byte[] w = {115, 100, 107, 99, 111, 110, 102, 105, 103, 46, 120, 105, 97, 111, 109, 105, 46, 99, 111, 109};
    private static final byte[] x = {115, 100, 107, 99, 111, 110, 102, 105, 103, 46, 105, 110, 116, 108, 46, 120, 105, 97, 111, 109, 105, 46, 99, 111, 109};
    private static final byte[] y = {115, 100, 107, 99, 111, 110, 102, 105, 103, 46, 105, 110, 100, 105, 97, 46, 120, 105, 97, 111, 109, 105, 46, 99, 111, 109};
    private static final byte[] z = {115, 100, 107, 99, 111, 110, 102, 105, 103, 46, 114, 117, 115, 46, 120, 105, 97, 111, 109, 105, 46, 99, 111, 109};
    private static final byte[] A = {115, 100, 107, 99, 111, 110, 102, 105, 103, 46, 101, 117, 46, 120, 105, 97, 111, 109, 105, 46, 99, 111, 109};
    private static ConcurrentHashMap<String, String> H = new ConcurrentHashMap<>();

    private y() {
        g();
        H.put(d, k);
        H.put(e, j);
        h();
    }

    private void g() {
        h = a(r);
        i = a(s);
        j = a(t);
        k = a(u);
        l = a(v);
        m = a(w);
        n = a(x);
        o = a(y);
        p = a(z);
        q = a(A);
    }

    public String a(byte[] bArr) {
        String str;
        String str2 = "";
        try {
            str = new String(bArr, "UTF-8");
        } catch (Exception e2) {
            e = e2;
        }
        try {
            q.a(a, "transmitToString host:".concat(str));
            return str;
        } catch (Exception e3) {
            e = e3;
            str2 = str;
            q.b(a, e.getMessage());
            return str2;
        }
    }

    private static class a {
        private static final y a = new y();

        private a() {
        }
    }

    public static y a() {
        return a.a;
    }

    private void h() {
        try {
            String strE = ab.e();
            if (TextUtils.isEmpty(strE)) {
                return;
            }
            a(new JSONObject(strE));
        } catch (JSONException e2) {
            e2.printStackTrace();
        }
    }

    public synchronized void a(JSONObject jSONObject) {
        q.a(a, "updateHostMap:" + jSONObject.toString());
        if (jSONObject == null) {
            return;
        }
        try {
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                String strOptString = jSONObject.optString(next);
                if (!TextUtils.isEmpty(next) && !TextUtils.isEmpty(strOptString)) {
                    H.put(next, strOptString);
                }
            }
            ab.b(new JSONObject(H).toString());
        } catch (Exception e2) {
            q.a(a, "updateHostMap: " + e2.toString());
        }
        q.a(a, "merge config:" + new JSONObject(H).toString());
    }

    public String b() {
        try {
            if (TextUtils.isEmpty(ab.i())) {
                com.xiaomi.onetrack.b.e.b();
            }
        } catch (Exception e2) {
            q.a(a, "getTrackingUrl: " + e2.toString());
        }
        return a(i(), j(), B);
    }

    public String c() {
        return a(i(), k(), D);
    }

    public String d() {
        return a(i(), k(), E);
    }

    public String e() {
        return a(i(), j(), C);
    }

    public String a(String str, String str2, String str3) {
        return str + str2 + str3;
    }

    private String i() {
        return g;
    }

    private String j() {
        String strL = r.l();
        if (TextUtils.equals(strL, b)) {
            return h;
        }
        String str = H.get(strL);
        if (!TextUtils.isEmpty(str)) {
            return str;
        }
        try {
            if (com.xiaomi.onetrack.util.a.n.contains(strL.toUpperCase())) {
                return l;
            }
            return i;
        } catch (Exception e2) {
            q.b(a, "getTrackingHostname error: ", e2);
            return i;
        }
    }

    public String f() {
        try {
            if (TextUtils.isEmpty(ab.i())) {
                com.xiaomi.onetrack.b.e.b();
            }
        } catch (Exception e2) {
            q.a(a, "getTrackingUrl: " + e2.toString());
        }
        return a(i(), k(), F);
    }

    private String k() {
        String strL = r.l();
        if (TextUtils.equals(strL, b)) {
            return m;
        }
        if (TextUtils.equals(strL, d)) {
            return o;
        }
        if (TextUtils.equals(strL, e)) {
            return p;
        }
        try {
            if (com.xiaomi.onetrack.util.a.n.contains(strL.toUpperCase())) {
                return q;
            }
            return n;
        } catch (Exception e2) {
            q.b(a, "getSdkConfigHost error: ", e2);
            return n;
        }
    }
}
