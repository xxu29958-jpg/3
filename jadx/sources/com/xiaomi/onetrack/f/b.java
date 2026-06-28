package com.xiaomi.onetrack.f;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.onetrack.BuildConfig;
import com.xiaomi.onetrack.Configuration;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.api.am;
import com.xiaomi.onetrack.api.an;
import com.xiaomi.onetrack.util.DeviceUtil;
import com.xiaomi.onetrack.util.aa;
import com.xiaomi.onetrack.util.ab;
import com.xiaomi.onetrack.util.ad;
import com.xiaomi.onetrack.util.p;
import com.xiaomi.onetrack.util.q;
import com.xiaomi.onetrack.util.r;
import com.xiaomi.onetrack.util.w;
import cz.msebera.android.httpclient.client.config.CookieSpecs;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    public static final int a = 0;
    public static final int b = 1;
    public static final int c = 2;
    private static final String d = "Event";
    private long e;
    private String f;
    private String g;
    private String h;
    private int i;
    private JSONObject j;
    private long k;

    /* JADX INFO: renamed from: com.xiaomi.onetrack.f.b$b, reason: collision with other inner class name */
    public static class C0081b {
        public static String A = "sdk_mode";
        public static String B = "ot_first_day";
        public static String C = "ot_test_env";
        public static String D = "ot_privacy_policy";
        public static String E = "market_name";
        public static String F = "ot_ad";
        public static String G = "ot_basic_mode";
        public static String H = "ot_ad_monitor";
        public static String I = "ot_hybrid_type";
        public static String J = "ot_mi_os";
        public static String K = "ot_device_type";
        public static String a = "event";
        public static String b = "imei";
        public static String c = "oaid";
        public static String d = "sn";
        public static String e = "gaid";
        public static String f = "android_id";
        public static String g = "instance_id";
        public static String h = "mfrs";
        public static String i = "model";
        public static String j = "platform";
        public static String k = "miui";
        public static String l = "build";
        public static String m = "os_ver";
        public static String n = "app_id";
        public static String o = "app_ver";
        public static String p = "pkg";
        public static String q = "channel";
        public static String r = "e_ts";
        public static String s = "tz";
        public static String t = "net";
        public static String u = "region";
        public static String v = "plugin_id";
        public static String w = "sdk_ver";
        public static String x = "uid";
        public static String y = "uid_type";
        public static String z = "sid";
    }

    public b() {
    }

    public b(b bVar) throws JSONException {
        this.e = bVar.b();
        this.f = bVar.c();
        this.g = bVar.d();
        this.h = bVar.e();
        this.i = bVar.f();
        this.j = new JSONObject(bVar.g().toString());
        this.k = bVar.h();
    }

    public long b() {
        return this.e;
    }

    public void a(long j) {
        this.e = j;
    }

    public String c() {
        return this.f;
    }

    public void a(String str) {
        this.f = str;
    }

    public String d() {
        return this.g;
    }

    public void b(String str) {
        this.g = str;
    }

    public String e() {
        return this.h;
    }

    public void c(String str) {
        this.h = str;
    }

    public int f() {
        return this.i;
    }

    public void a(int i) {
        this.i = i;
    }

    public JSONObject g() {
        return this.j;
    }

    public void b(JSONObject jSONObject) {
        this.j = jSONObject;
    }

    public long h() {
        return this.k;
    }

    public void b(long j) {
        this.k = j;
    }

    public boolean i() {
        try {
            JSONObject jSONObject = this.j;
            if (jSONObject == null || !jSONObject.has(am.b) || !this.j.has(am.a) || TextUtils.isEmpty(this.f)) {
                return false;
            }
            return !TextUtils.isEmpty(this.g);
        } catch (Exception e) {
            q.b(d, "check event isValid error, ", e);
            return false;
        }
    }

    private b(a aVar) {
        this.e = aVar.a;
        this.f = aVar.b;
        this.g = aVar.c;
        this.h = aVar.d;
        this.i = aVar.e;
        this.j = aVar.f;
        this.k = aVar.g;
    }

    public static class a {
        private long a;
        private String b;
        private String c;
        private String d;
        private int e;
        private JSONObject f;
        private long g;

        public a a(long j) {
            this.a = this.a;
            return this;
        }

        public a a(String str) {
            this.b = str;
            return this;
        }

        public a b(String str) {
            this.c = str;
            return this;
        }

        public a c(String str) {
            this.d = str;
            return this;
        }

        public a a(int i) {
            this.e = i;
            return this;
        }

        public a a(JSONObject jSONObject) {
            this.f = jSONObject;
            return this;
        }

        public a b(long j) {
            this.g = j;
            return this;
        }

        public b a() {
            return new b(this);
        }
    }

    public static JSONObject a(String str, Configuration configuration, w wVar, boolean z) throws JSONException {
        return a(str, configuration, "", wVar, z);
    }

    public static JSONObject a(String str, Configuration configuration, String str2, w wVar, boolean z) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        Context contextB = com.xiaomi.onetrack.f.a.b();
        jSONObject.put(C0081b.a, str);
        boolean zA = a(wVar.b());
        if (!zA) {
            if (r.b() ? r.k() : configuration.isInternational()) {
                if (wVar != null && wVar.b(str)) {
                    String strE = DeviceUtil.e(contextB);
                    if (!TextUtils.isEmpty(strE)) {
                        jSONObject.put(C0081b.e, strE);
                    }
                }
            } else {
                String strA = com.xiaomi.onetrack.util.oaid.a.a().a(contextB);
                jSONObject.put(C0081b.c, strA);
                if (!aa.b(strA)) {
                    jSONObject.put(C0081b.f, DeviceUtil.k(contextB));
                }
            }
            jSONObject.put(C0081b.g, p.a().b());
            a(jSONObject, configuration, str2);
            a(jSONObject, contextB);
            jSONObject.put(C0081b.z, r.h());
        }
        jSONObject.put(C0081b.h, DeviceUtil.d());
        jSONObject.put(C0081b.i, DeviceUtil.b());
        jSONObject.put(C0081b.j, "Android");
        jSONObject.put(C0081b.K, DeviceUtil.h());
        jSONObject.put(C0081b.k, r.e());
        jSONObject.put(C0081b.J, r.f());
        jSONObject.put(C0081b.l, r.d());
        jSONObject.put(C0081b.m, r.g());
        jSONObject.put(C0081b.o, com.xiaomi.onetrack.f.a.c());
        jSONObject.put(C0081b.r, System.currentTimeMillis());
        jSONObject.put(C0081b.s, r.c());
        jSONObject.put(C0081b.t, com.xiaomi.onetrack.g.c.a(contextB).toString());
        String strL = r.l();
        com.xiaomi.onetrack.b.a.a().d(strL);
        jSONObject.put(C0081b.u, strL);
        jSONObject.put(C0081b.w, BuildConfig.SDK_VERSION);
        if (z) {
            jSONObject.put(C0081b.n, configuration.getAdEventAppId());
        } else {
            jSONObject.put(C0081b.n, configuration.getAppId());
        }
        jSONObject.put(C0081b.F, z);
        jSONObject.put(C0081b.p, com.xiaomi.onetrack.f.a.e());
        jSONObject.put(C0081b.q, !TextUtils.isEmpty(configuration.getChannel()) ? configuration.getChannel() : CookieSpecs.DEFAULT);
        jSONObject.put(C0081b.A, (configuration.getMode() != null ? configuration.getMode() : OneTrack.Mode.APP).getType());
        jSONObject.put(C0081b.B, ad.b(ab.w()));
        if (q.c) {
            jSONObject.put(C0081b.C, true);
        }
        jSONObject.put(C0081b.D, wVar.a());
        jSONObject.put(C0081b.E, DeviceUtil.c());
        jSONObject.put(C0081b.G, zA);
        return jSONObject;
    }

    public static JSONObject a(an anVar, Configuration configuration, w wVar, boolean z) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        Context contextB = com.xiaomi.onetrack.f.a.b();
        jSONObject.put(C0081b.a, anVar.a());
        boolean zA = a(wVar.b());
        if (!zA) {
            if (r.b() ? r.k() : configuration.isInternational()) {
                if (wVar != null && wVar.b(anVar.a())) {
                    String strE = DeviceUtil.e(contextB);
                    if (!TextUtils.isEmpty(strE)) {
                        jSONObject.put(C0081b.e, strE);
                    }
                }
            } else {
                String strA = com.xiaomi.onetrack.util.oaid.a.a().a(contextB);
                jSONObject.put(C0081b.c, strA);
                if (!aa.b(strA)) {
                    jSONObject.put(C0081b.f, DeviceUtil.k(contextB));
                }
            }
            jSONObject.put(C0081b.g, p.a().b());
            jSONObject.put(C0081b.v, configuration.getPluginId());
            if (!TextUtils.isEmpty(anVar.e()) && !TextUtils.isEmpty(anVar.f())) {
                jSONObject.put(C0081b.x, anVar.e());
                jSONObject.put(C0081b.y, anVar.f());
            }
            jSONObject.put(C0081b.z, r.h());
        }
        jSONObject.put(C0081b.F, z);
        jSONObject.put(C0081b.h, DeviceUtil.d());
        jSONObject.put(C0081b.i, DeviceUtil.b());
        jSONObject.put(C0081b.j, "Android");
        jSONObject.put(C0081b.K, DeviceUtil.h());
        jSONObject.put(C0081b.k, r.e());
        jSONObject.put(C0081b.J, r.f());
        jSONObject.put(C0081b.l, r.d());
        jSONObject.put(C0081b.m, r.g());
        jSONObject.put(C0081b.o, com.xiaomi.onetrack.f.a.c());
        jSONObject.put(C0081b.r, anVar.b());
        jSONObject.put(C0081b.s, r.c());
        jSONObject.put(C0081b.t, com.xiaomi.onetrack.g.c.a(contextB).toString());
        jSONObject.put(C0081b.u, r.l());
        jSONObject.put(C0081b.w, BuildConfig.SDK_VERSION);
        jSONObject.put(C0081b.n, anVar.c());
        jSONObject.put(C0081b.p, com.xiaomi.onetrack.f.a.e());
        jSONObject.put(C0081b.q, !TextUtils.isEmpty(anVar.d()) ? anVar.d() : CookieSpecs.DEFAULT);
        jSONObject.put(C0081b.A, (configuration.getMode() != null ? configuration.getMode() : OneTrack.Mode.APP).getType());
        jSONObject.put(C0081b.B, ad.b(ab.w()));
        if (q.c) {
            jSONObject.put(C0081b.C, true);
        }
        jSONObject.put(C0081b.D, wVar.a());
        jSONObject.put(C0081b.E, DeviceUtil.c());
        jSONObject.put(C0081b.G, zA);
        jSONObject.put(C0081b.I, "JS");
        return jSONObject;
    }

    private static void a(JSONObject jSONObject, Context context) throws JSONException {
        String strP = ab.p();
        String strR = ab.r();
        if (TextUtils.isEmpty(strP) || TextUtils.isEmpty(strR)) {
            return;
        }
        jSONObject.put(C0081b.x, strP);
        jSONObject.put(C0081b.y, strR);
    }

    private static void a(JSONObject jSONObject, Configuration configuration, String str) throws JSONException {
        if (!TextUtils.isEmpty(str)) {
            jSONObject.put(C0081b.v, str);
        } else {
            jSONObject.put(C0081b.v, configuration.getPluginId());
        }
    }

    public static boolean a(boolean z) {
        return OneTrack.getGlobalBasicModeEnable() == 0 ? z : OneTrack.getGlobalBasicModeEnable() != 1 && OneTrack.getGlobalBasicModeEnable() == 2;
    }
}
