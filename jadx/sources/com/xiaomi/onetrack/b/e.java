package com.xiaomi.onetrack.b;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.onetrack.BuildConfig;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.util.DeviceUtil;
import com.xiaomi.onetrack.util.aa;
import com.xiaomi.onetrack.util.ab;
import com.xiaomi.onetrack.util.ad;
import com.xiaomi.onetrack.util.q;
import com.xiaomi.onetrack.util.r;
import com.xiaomi.onetrack.util.y;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class e {
    public static final String a = "l";
    private static final String b = "CommonConfigUpdater";
    private static final String c = "t";
    private static final String d = "levels";
    private static final String e = "Android";
    private static ConcurrentHashMap<Integer, Integer> f = new ConcurrentHashMap<>();
    private static final long g = 172800000;

    public static void a() {
        com.xiaomi.onetrack.util.i.a(new f());
    }

    public static void b() {
        if (e()) {
            f();
        } else {
            q.a(b, "CommonConfigUpdater Does not meet prerequisites for request");
        }
    }

    private static boolean e() {
        if (!com.xiaomi.onetrack.g.c.a()) {
            q.b(b, "net is not connected!");
            return false;
        }
        if (TextUtils.isEmpty(ab.i())) {
            return true;
        }
        long jG = ab.g();
        return jG < System.currentTimeMillis() || jG - System.currentTimeMillis() > g;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void f() {
        if (r.a(b)) {
            return;
        }
        HashMap map = new HashMap();
        try {
            if (OneTrack.getGlobalBasicModeEnable() != 2) {
                String strA = com.xiaomi.onetrack.util.oaid.a.a().a(com.xiaomi.onetrack.f.a.b());
                if (aa.b(strA)) {
                    strA = com.xiaomi.onetrack.d.d.c(strA);
                }
                map.put(l.a, strA);
            }
            map.put(l.c, r.e());
            map.put(l.d, r.d());
            map.put(l.e, r.k() ? "1" : SDefine.p);
            map.put("sv", BuildConfig.SDK_VERSION);
            map.put(l.n, com.xiaomi.onetrack.f.a.c());
            map.put("av", r.g());
            map.put(l.h, DeviceUtil.b());
            map.put(l.i, r.l());
            map.put(l.m, e);
            String strD = y.a().d();
            String strB = com.xiaomi.onetrack.g.b.b(strD, map, true);
            q.a(b, "url:" + strD + " response:" + strB);
            a(strB);
        } catch (IOException e2) {
            q.a(b, "requestCloudData: " + e2.toString());
        }
    }

    private static void a(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.optInt(com.xiaomi.onetrack.g.a.d) == 0) {
                String strOptString = jSONObject.optString(com.xiaomi.onetrack.g.a.e);
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                if (jSONObjectOptJSONObject != null) {
                    JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("regionUrl");
                    if (jSONObjectOptJSONObject2 != null) {
                        y.a().a(jSONObjectOptJSONObject2);
                    }
                    ab.d(jSONObjectOptJSONObject.toString());
                    ab.c(strOptString);
                }
                ab.e(System.currentTimeMillis() + 86400000 + ((long) new Random().nextInt(ad.b)));
            }
        } catch (JSONException e2) {
            q.a(b, "saveCommonCloudData: " + e2.toString());
        }
    }

    public static Map<Integer, Integer> c() {
        try {
        } catch (Exception e2) {
            q.a(b, "getLevelIntervalConfig: " + e2.toString());
        }
        if (!f.isEmpty()) {
            return f;
        }
        String strI = ab.i();
        if (!TextUtils.isEmpty(strI)) {
            JSONArray jSONArrayOptJSONArray = new JSONObject(strI).optJSONArray(d);
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i);
                int iOptInt = jSONObject.optInt(a);
                int iOptInt2 = jSONObject.optInt(c);
                if (iOptInt > 0 && iOptInt2 > 0) {
                    f.put(Integer.valueOf(iOptInt), Integer.valueOf(iOptInt2));
                }
            }
        }
        return f.isEmpty() ? g() : f;
    }

    private static HashMap<Integer, Integer> g() {
        HashMap<Integer, Integer> map = new HashMap<>();
        map.put(1, 1000);
        map.put(2, Integer.valueOf(MiHttpUtils.a));
        map.put(3, 900000);
        return map;
    }
}
