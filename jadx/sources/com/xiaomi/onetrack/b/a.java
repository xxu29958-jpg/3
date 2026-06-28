package com.xiaomi.onetrack.b;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.onetrack.BuildConfig;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.api.ar;
import com.xiaomi.onetrack.util.DeviceUtil;
import com.xiaomi.onetrack.util.aa;
import com.xiaomi.onetrack.util.ab;
import com.xiaomi.onetrack.util.ad;
import com.xiaomi.onetrack.util.q;
import com.xiaomi.onetrack.util.r;
import com.xiaomi.onetrack.util.y;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private static final int A = 2;
    private static final int B = 100;
    private static final long D = 1800000;
    private static final int F = 0;
    public static final String a = "disable_log";
    public static final String b = "event";
    public static final String c = "events";
    public static final String d = "level";
    public static final String e = "sample";
    public static final String f = "needIds";
    public static final String g = "bannedParams";
    public static final String h = "wl";
    public static final String i = "nvc";
    public static final String j = "version";
    public static final String k = "cycle";
    public static final String l = "h_sample";
    public static final String m = "nc";
    public static final String n = "needId";
    private static final String o = "AppConfigUpdater";
    private static final long p = 172800000;
    private static final String q = "hash";
    private static final String r = "appId";
    private static final String s = "apps";
    private static final String t = "type";
    private static final String u = "status";
    private static final String v = "deleted";
    private static final String w = "Android";
    private static final int y = 0;
    private static final int z = 1;
    private static AtomicBoolean x = new AtomicBoolean(false);
    private static ConcurrentHashMap<String, Long> C = new ConcurrentHashMap<>();
    private static b E = new b(Looper.getMainLooper(), null);
    private static ConcurrentHashMap<String, Boolean> G = new ConcurrentHashMap<>();
    private static ConcurrentHashMap<String, Boolean> H = new ConcurrentHashMap<>();
    private static String I = "";

    /* synthetic */ a(com.xiaomi.onetrack.b.b bVar) {
        this();
    }

    private a() {
        String strX = ab.x();
        if (!TextUtils.isEmpty(strX)) {
            I = strX;
            return;
        }
        String strL = r.l();
        if (TextUtils.isEmpty(strL)) {
            return;
        }
        I = strL;
        ab.k(strL);
    }

    /* JADX INFO: renamed from: com.xiaomi.onetrack.b.a$a, reason: collision with other inner class name */
    private static class C0080a {
        private static final a a = new a(null);

        private C0080a() {
        }
    }

    public static a a() {
        return C0080a.a;
    }

    public void a(String str) {
        H.put(str, false);
    }

    public void b(String str) {
        com.xiaomi.onetrack.util.i.a(new com.xiaomi.onetrack.b.b(this, str));
    }

    public void c(String str) {
        if (g(str)) {
            ArrayList arrayList = new ArrayList();
            arrayList.add(str);
            b(arrayList);
            return;
        }
        q.a(o, "AppConfigUpdater Does not meet prerequisites for request");
    }

    private static boolean f(String str) {
        ConcurrentHashMap<String, Boolean> concurrentHashMap = H;
        return concurrentHashMap != null && concurrentHashMap.containsKey(str) && H.get(str).booleanValue();
    }

    private boolean g(String str) {
        if (!com.xiaomi.onetrack.g.c.a()) {
            q.a(o, "net is not connected!");
            return false;
        }
        k kVarF = h.a().f(str);
        if (kVarF == null) {
            return true;
        }
        long j2 = kVarF.c;
        return j2 < System.currentTimeMillis() || j2 - System.currentTimeMillis() > p || f(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(List<String> list) {
        q.a(o, "pullCloudData start, appIds: " + list.toString());
        if (r.a(o)) {
            return;
        }
        if (x.compareAndSet(false, true)) {
            HashMap map = new HashMap();
            try {
                try {
                    String strL = r.l();
                    if (OneTrack.getGlobalBasicModeEnable() != 2) {
                        Context contextB = com.xiaomi.onetrack.f.a.b();
                        if (r.k()) {
                            String strE = DeviceUtil.e(contextB);
                            if (!TextUtils.isEmpty(strE)) {
                                map.put(l.b, com.xiaomi.onetrack.d.d.c(strE));
                            }
                        } else {
                            String strA = com.xiaomi.onetrack.util.oaid.a.a().a(contextB);
                            if (aa.b(strA)) {
                                map.put(l.a, com.xiaomi.onetrack.d.d.c(strA));
                            }
                        }
                    }
                    map.put(l.c, r.e());
                    map.put(l.d, r.d());
                    map.put(l.e, r.k() ? "1" : SDefine.p);
                    map.put("sv", BuildConfig.SDK_VERSION);
                    map.put(l.n, com.xiaomi.onetrack.f.a.c());
                    map.put("av", r.g());
                    map.put(l.h, DeviceUtil.b());
                    map.put(l.i, strL);
                    map.put(l.j, c(list));
                    map.put(l.k, com.xiaomi.onetrack.f.a.e());
                    map.put(l.m, w);
                    map.put(l.o, "1");
                    map.put("nvc", SDefine.q);
                    String strC = y.a().c();
                    q.a(o, "pullData:" + strC);
                    String strB = com.xiaomi.onetrack.g.b.b(strC, map, true);
                    q.a(o, "response:" + strB);
                    a(strB, list);
                } catch (Exception e2) {
                    q.b(o, "pullCloudData error: " + e2.getMessage());
                }
            } finally {
                x.set(false);
            }
        }
    }

    private static String c(List<String> list) {
        JSONArray jSONArray = new JSONArray();
        try {
            JSONObject jSONObject = new JSONObject();
            for (int i2 = 0; i2 < list.size(); i2++) {
                String str = list.get(i2);
                jSONObject.put("appId", str);
                if (f(str)) {
                    jSONObject.put("hash", "");
                } else {
                    jSONObject.put("hash", h.a().c(str));
                }
                jSONArray.put(jSONObject);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return jSONArray.toString();
    }

    public static void a(String str, List<String> list) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.optInt(com.xiaomi.onetrack.g.a.d) == 0) {
                d(list);
                a(jSONObject.optJSONObject("data").optJSONArray(s), list);
            }
        } catch (Exception e2) {
            q.a(o, "saveAppCloudData: " + e2.toString());
        }
    }

    private static void d(List<String> list) {
        if (list == null || list.size() == 0) {
            return;
        }
        for (int i2 = 0; i2 < list.size(); i2++) {
            C.put(list.get(i2), Long.valueOf(System.currentTimeMillis() + D));
        }
    }

    private static void a(JSONArray jSONArray, List<String> list) throws JSONException {
        q.a(o, "updateDataToDb start");
        long jCurrentTimeMillis = System.currentTimeMillis() + 86400000 + ((long) new Random().nextInt(ad.b));
        if (jSONArray != null && jSONArray.length() > 0) {
            ArrayList arrayList = new ArrayList();
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i2);
                String strOptString = jSONObjectOptJSONObject == null ? "" : jSONObjectOptJSONObject.optString("appId");
                q.a(o, "appId: " + strOptString);
                if (!TextUtils.isEmpty(strOptString)) {
                    arrayList.add(strOptString);
                    a(strOptString, jSONObjectOptJSONObject, jCurrentTimeMillis);
                }
            }
            a(list, jCurrentTimeMillis, arrayList);
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                H.put(it.next(), false);
            }
            return;
        }
        a(list, jCurrentTimeMillis);
    }

    private static void a(String str, JSONObject jSONObject, long j2) throws JSONException {
        int iOptInt = jSONObject == null ? 0 : jSONObject.optInt("version");
        int iD = h.a().d(str);
        q.a(o, "local version: " + iD + ", server version: " + iOptInt);
        if (iD > 0 && iOptInt < iD && !f(str)) {
            a(jSONObject, j2);
            return;
        }
        int iOptInt2 = jSONObject != null ? jSONObject.optInt("type") : -1;
        q.a(o, "type: " + iOptInt2);
        if (iOptInt2 == 0 || iOptInt2 == 1 || f(str)) {
            a(jSONObject, j2, iOptInt);
        } else if (iOptInt2 == 2) {
            b(jSONObject, j2);
        } else {
            q.a(o, "handleData do nothing!");
        }
    }

    private static void a(JSONObject jSONObject, long j2) {
        ArrayList<k> arrayList = new ArrayList<>();
        if (jSONObject != null) {
            k kVar = new k();
            kVar.a = jSONObject.optString("appId");
            kVar.c = j2;
            arrayList.add(kVar);
        }
        if (!arrayList.isEmpty()) {
            h.a().a(arrayList);
        } else {
            q.a(o, "updateMinVersionData no timestamp can be updated!");
        }
    }

    private static void a(JSONObject jSONObject, long j2, int i2) throws JSONException {
        k kVarF;
        ArrayList<k> arrayList = new ArrayList<>();
        if (jSONObject != null) {
            k kVar = new k();
            kVar.d = jSONObject.optString("hash");
            kVar.a = jSONObject.optString("appId");
            kVar.b = b(jSONObject);
            kVar.c = j2;
            if (!jSONObject.has("events") && (kVarF = h.a().f(kVar.a)) != null && kVarF.e != null && kVarF.e.optJSONArray("events") != null) {
                jSONObject.put("events", kVarF.e.optJSONArray("events"));
            }
            kVar.e = jSONObject;
            arrayList.add(kVar);
        }
        if (!arrayList.isEmpty()) {
            h.a().a(arrayList);
        } else {
            q.a(o, "handleFullOrNoNewData no configuration can be updated!");
        }
    }

    private static void b(JSONObject jSONObject, long j2) {
        ArrayList<k> arrayList = new ArrayList<>();
        if (jSONObject == null || !jSONObject.has("events")) {
            q.a(o, "handleIncrementalUpdate config is not change!");
        } else {
            k kVar = new k();
            kVar.d = jSONObject.optString("hash");
            String strOptString = jSONObject.optString("appId");
            kVar.a = strOptString;
            kVar.b = b(jSONObject);
            kVar.c = j2;
            kVar.e = a(strOptString, jSONObject);
            arrayList.add(kVar);
        }
        if (arrayList.isEmpty()) {
            q.a(o, "handleIncrementalUpdate no configuration can be updated!");
        } else {
            h.a().a(arrayList);
        }
    }

    private static int b(JSONObject jSONObject) {
        try {
            int iOptInt = jSONObject.optInt(e, 100);
            if (iOptInt < 0 || iOptInt > 100) {
                return 100;
            }
            return iOptInt;
        } catch (Exception e2) {
            q.a(o, "getCommonSample Exception:" + e2.getMessage());
            return 100;
        }
    }

    private static JSONObject a(String str, JSONObject jSONObject) {
        try {
            k kVarF = h.a().f(str);
            jSONObject.put("events", a(kVarF != null ? kVarF.e.optJSONArray("events") : null, jSONObject.optJSONArray("events")));
            return jSONObject;
        } catch (Exception e2) {
            q.b(o, "mergeConfig: " + e2.toString());
            return null;
        }
    }

    private static JSONArray a(JSONArray jSONArray, JSONArray jSONArray2) {
        int i2 = 0;
        while (jSONArray2 != null) {
            try {
                if (i2 >= jSONArray2.length()) {
                    break;
                }
                JSONObject jSONObjectOptJSONObject = jSONArray2.optJSONObject(i2);
                String strOptString = jSONObjectOptJSONObject.optString("event");
                int i3 = 0;
                while (true) {
                    if (jSONArray == null || i3 >= jSONArray.length()) {
                        break;
                    }
                    if (TextUtils.equals(strOptString, jSONArray.optJSONObject(i3).optString("event"))) {
                        jSONArray.remove(i3);
                        break;
                    }
                    i3++;
                }
                if (!jSONObjectOptJSONObject.has("status") || (jSONObjectOptJSONObject.has("status") && !TextUtils.equals(jSONObjectOptJSONObject.optString("status"), v))) {
                    if (jSONArray == null) {
                        jSONArray = new JSONArray();
                    }
                    jSONArray.put(jSONObjectOptJSONObject);
                }
                i2++;
            } catch (Exception e2) {
                q.b(o, "mergeEventsElement error:" + e2.toString());
            }
        }
        return jSONArray;
    }

    private static void a(List<String> list, long j2, List<String> list2) {
        try {
            if (list.size() != list2.size()) {
                list.removeAll(list2);
                a(list, j2);
            }
        } catch (Exception e2) {
            q.b(o, "handleInvalidAppIds error:" + e2.toString());
        }
    }

    private static void a(List<String> list, long j2) {
        try {
            ArrayList<k> arrayList = new ArrayList<>();
            for (int i2 = 0; i2 < list.size(); i2++) {
                k kVar = new k();
                kVar.a = list.get(i2);
                kVar.b = 100L;
                kVar.c = j2;
                arrayList.add(kVar);
            }
            h.a().a(arrayList);
        } catch (Exception e2) {
            q.b(o, "handleError" + e2.toString());
        }
    }

    public void a(JSONObject jSONObject) {
        com.xiaomi.onetrack.util.i.a(new c(this, jSONObject));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean h(String str) {
        Long l2 = C.get(str);
        return l2 == null || l2.longValue() - System.currentTimeMillis() < 0 || l2.longValue() - System.currentTimeMillis() > D;
    }

    public void d(String str) {
        if (TextUtils.isEmpty(I) || TextUtils.isEmpty(str) || TextUtils.equals(I, str)) {
            return;
        }
        ar.a(I, str);
        Iterator<Map.Entry<String, Boolean>> it = H.entrySet().iterator();
        while (it.hasNext()) {
            it.next().setValue(true);
        }
        I = str;
        ab.k(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class b extends Handler {
        /* synthetic */ b(Looper looper, com.xiaomi.onetrack.b.b bVar) {
            this(looper);
        }

        private b(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            q.a(a.o, "ScheduleCloudHandler.handleMessage, msg.what=" + message.what);
            if (message.what == 0) {
                Object obj = message.obj;
                if (obj != null) {
                    try {
                        String str = (String) obj;
                        q.a(a.o, "ScheduleCloudHandler.handleMessage, appId: " + str);
                        com.xiaomi.onetrack.util.i.a(new d(this, str));
                        return;
                    } catch (Exception e) {
                        q.b(a.o, "handleMessage error: " + e.getMessage());
                        return;
                    }
                }
                q.a(a.o, "ScheduleCloudHandler.handleMessage, msg.obj is null");
            }
        }
    }
}
