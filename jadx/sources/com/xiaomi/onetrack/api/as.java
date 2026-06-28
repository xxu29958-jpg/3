package com.xiaomi.onetrack.api;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.onetrack.Configuration;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.f.b;
import com.xiaomi.onetrack.util.DeviceUtil;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class as implements ao {
    private static final String a = "OneTrackLocalImp";
    private static final int b = 102400;
    private static final int c = 512000;
    private static final int d = 2;
    private Configuration e;
    private com.xiaomi.onetrack.util.w f;

    public as(Context context, Configuration configuration, com.xiaomi.onetrack.util.w wVar) {
        com.xiaomi.onetrack.f.g.a(context);
        this.e = configuration;
        this.f = wVar;
    }

    @Override // com.xiaomi.onetrack.api.ao
    public void a(String str, String str2) {
        JSONObject jSONObject;
        JSONObject jSONObjectOptJSONObject;
        JSONObject jSONObjectOptJSONObject2 = null;
        try {
            jSONObject = new JSONObject(str2);
            try {
                jSONObjectOptJSONObject = jSONObject.optJSONObject(am.b);
                try {
                    jSONObjectOptJSONObject2 = jSONObject.optJSONObject(am.a);
                } catch (JSONException e) {
                    e = e;
                    com.xiaomi.onetrack.util.q.a(a, " data JSONException e:" + e.getMessage());
                }
            } catch (JSONException e2) {
                e = e2;
                jSONObjectOptJSONObject = null;
            }
        } catch (JSONException e3) {
            e = e3;
            jSONObject = null;
            jSONObjectOptJSONObject = null;
        }
        JSONObject jSONObject2 = jSONObjectOptJSONObject2;
        JSONObject jSONObject3 = jSONObject;
        JSONObject jSONObject4 = jSONObjectOptJSONObject;
        boolean zA = a(jSONObject4);
        com.xiaomi.onetrack.util.w wVar = this.f;
        if (wVar != null && !wVar.a(str) && !zA) {
            com.xiaomi.onetrack.util.q.a(a, "The privacy policy is not permitted, and the event is not basic or recommend event or custom dau event, skip it.");
            return;
        }
        if (!a(str, str2, zA)) {
            com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), str, com.xiaomi.onetrack.h.d.a.h, com.xiaomi.onetrack.h.d.a.m, 1);
            c.a(this, this.e, this.f, str, com.xiaomi.onetrack.h.d.a.h, com.xiaomi.onetrack.h.d.a.m);
            return;
        }
        if (!com.xiaomi.onetrack.c.j.b()) {
            com.xiaomi.onetrack.c.j.a(str, str2);
            return;
        }
        com.xiaomi.onetrack.c.j.a(this);
        if (com.xiaomi.onetrack.util.q.a && !str.equalsIgnoreCase("onetrack_bug_report")) {
            com.xiaomi.onetrack.util.q.a(a, "track data:" + str2);
        }
        if (zA) {
            com.xiaomi.onetrack.b.a.a().b(this.e.getAdEventAppId());
        }
        com.xiaomi.onetrack.b.a.a().b(this.e.getAppId());
        a(str, jSONObject3, jSONObject4, jSONObject2, zA);
    }

    @Override // com.xiaomi.onetrack.api.ao
    public void a(int i) {
        com.xiaomi.onetrack.util.i.a(new at(this, i));
    }

    @Override // com.xiaomi.onetrack.api.ao
    public void a(boolean z) {
        if (ar.h) {
            com.xiaomi.onetrack.c.j.a(this);
        }
    }

    public boolean a(String str, String str2, boolean z) {
        if (OneTrack.isDisable() || OneTrack.isUseSystemNetTrafficOnly()) {
            com.xiaomi.onetrack.util.q.a(a, "Tracking data is disabled or onetrack use system net traffic only, skip it.");
            return false;
        }
        boolean z2 = str != null && str.equals("onetrack_bug_report");
        if (z || z2) {
            if (str2 != null && str2.length() > c) {
                com.xiaomi.onetrack.util.q.a(a, "ad Event size exceed limitation!");
                return false;
            }
        } else if (str2 != null && str2.length() * 2 > b) {
            com.xiaomi.onetrack.util.q.a(a, "Event size exceed limitation!");
            return false;
        }
        return true;
    }

    private void a(String str, JSONObject jSONObject, JSONObject jSONObject2, JSONObject jSONObject3, boolean z) {
        String appId = this.e.getAppId();
        if (z) {
            appId = this.e.getAdEventAppId();
        }
        if (a(appId, str, jSONObject2, jSONObject3)) {
            try {
                if (z) {
                    com.xiaomi.onetrack.f.d.b(appId, com.xiaomi.onetrack.f.a.e(), str, jSONObject.toString());
                } else {
                    com.xiaomi.onetrack.f.d.a(appId, com.xiaomi.onetrack.f.a.e(), str, jSONObject.toString());
                }
            } catch (Throwable th) {
                com.xiaomi.onetrack.util.q.b(a, "checkCloudControl error：" + th.toString());
            }
        }
    }

    private boolean a(String str, String str2, JSONObject jSONObject, JSONObject jSONObject2) {
        String strOptString;
        String strA;
        boolean z;
        JSONArray jSONArrayA;
        if (com.xiaomi.onetrack.b.m.b(str)) {
            com.xiaomi.onetrack.util.q.a(a, str + ",This appId and device in whiteList");
            return true;
        }
        if (com.xiaomi.onetrack.b.m.c(str)) {
            com.xiaomi.onetrack.util.q.a(a, "This app disabled tracking data, skip it.");
            return false;
        }
        if (!com.xiaomi.onetrack.b.m.a(str)) {
            com.xiaomi.onetrack.util.q.a(a, "This appId " + str + " is oldUploadByCloudControl");
            return b(str, str2, jSONObject, jSONObject2);
        }
        if (jSONObject2 != null) {
            try {
                strOptString = jSONObject2.optString(al.ae);
            } catch (Exception e) {
                com.xiaomi.onetrack.util.q.b(a, "shouldUploadByCloudControl error：" + e.getMessage());
                return true;
            }
        } else {
            strOptString = "";
        }
        JSONObject jSONObjectA = com.xiaomi.onetrack.b.h.a().a(str, str2);
        StringBuilder sb = new StringBuilder("eventConfig: ");
        sb.append(jSONObjectA != null ? jSONObjectA.toString() : "");
        com.xiaomi.onetrack.util.q.a(a, sb.toString());
        if (TextUtils.isEmpty(strOptString) || (jSONArrayA = com.xiaomi.onetrack.b.m.a(jSONObjectA, str2, com.xiaomi.onetrack.b.a.m, (JSONArray) null)) == null) {
            strA = "";
            z = false;
        } else {
            for (int i = 0; i < jSONArrayA.length(); i++) {
                JSONObject jSONObject3 = jSONArrayA.getJSONObject(i);
                String strA2 = com.xiaomi.onetrack.b.m.a(jSONObject3, str2, com.xiaomi.onetrack.b.a.n, "");
                a(strA2, strOptString, "needIds: %s, tip: %s");
                if (b(strOptString, strA2)) {
                    if (a(jSONObject3, str, str2)) {
                        return false;
                    }
                    strA = com.xiaomi.onetrack.b.m.a(jSONObject3, str2, com.xiaomi.onetrack.b.a.g, "");
                    z = true;
                }
            }
            strA = "";
            z = false;
        }
        if (!z && jSONObjectA != null) {
            if (a(jSONObjectA, str, str2)) {
                return false;
            }
            strA = com.xiaomi.onetrack.b.m.a(jSONObjectA, str2, com.xiaomi.onetrack.b.a.g, "");
        }
        String strB = com.xiaomi.onetrack.b.h.a().b(str);
        a(strA, strB, "bannedParamsForEvent: %s, bannedParamsForApp: %s");
        Set<String> setA = com.xiaomi.onetrack.util.aa.a(strB, strA, com.xiaomi.onetrack.util.aa.b);
        a(jSONObject, setA);
        a(jSONObject2, setA);
        return true;
    }

    private boolean a(JSONObject jSONObject, String str, String str2) {
        if (com.xiaomi.onetrack.b.m.a(jSONObject, str2, com.xiaomi.onetrack.b.a.a, false)) {
            com.xiaomi.onetrack.util.q.a(a, "AppId is " + str + ", this event " + str2 + " disabled tracking data, skip it.");
            com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.m, 1);
            c.a(this, this.e, this.f, str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.m);
            return true;
        }
        if (!a(jSONObject, str2)) {
            com.xiaomi.onetrack.util.q.a(a, "This event should not upload by Cycle , skip it.");
            com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.n, 1);
            c.a(this, this.e, this.f, str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.q);
            return true;
        }
        if (b(jSONObject, str, str2)) {
            return false;
        }
        com.xiaomi.onetrack.util.q.a(a, " This event should not upload by sampling , skip it.");
        com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.n, 1);
        c.a(this, this.e, this.f, str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.n);
        return true;
    }

    private boolean a(JSONObject jSONObject, String str) {
        boolean z = true;
        try {
            String strA = com.xiaomi.onetrack.b.m.a(jSONObject, str, com.xiaomi.onetrack.b.a.k, "");
            if (TextUtils.isEmpty(strA)) {
                return true;
            }
            com.xiaomi.onetrack.util.q.a(a, "shouldUploadByCycle " + str + "_cycle: " + strA);
            String[] strArrSplit = strA.split(com.xiaomi.onetrack.util.aa.b);
            int iD = com.xiaomi.onetrack.util.ad.d();
            int iC = com.xiaomi.onetrack.util.ad.c();
            int length = strArrSplit.length;
            boolean z2 = true;
            int i = 0;
            while (i < length) {
                try {
                    String str2 = strArrSplit[i];
                    int i2 = Integer.parseInt(str2.substring(1));
                    if (str2.startsWith("w")) {
                        if (iD == i2) {
                            return true;
                        }
                    } else if (str2.startsWith("m") && iC == i2) {
                        return true;
                    }
                    i++;
                    z2 = false;
                } catch (Exception e) {
                    e = e;
                    z = z2;
                }
            }
            return z2;
        } catch (Exception e2) {
            e = e2;
        }
        com.xiaomi.onetrack.util.q.a(a, "shouldUploadByCycle " + str + "_exception: " + e.getMessage());
        return z;
    }

    private boolean b(String str, String str2, JSONObject jSONObject, JSONObject jSONObject2) {
        String strA = "";
        try {
            JSONObject jSONObjectA = com.xiaomi.onetrack.b.h.a().a(str, str2);
            String strA2 = com.xiaomi.onetrack.b.m.a(jSONObjectA, str2, com.xiaomi.onetrack.b.a.f, "");
            String strOptString = jSONObject2 == null ? "" : jSONObject2.optString(al.ae);
            com.xiaomi.onetrack.util.q.a(a, "tip: " + strOptString + ", needIds: " + strA2);
            if (c(strOptString, strA2)) {
                if (com.xiaomi.onetrack.b.m.a(jSONObjectA, str2, com.xiaomi.onetrack.b.a.a, false)) {
                    com.xiaomi.onetrack.util.q.a(a, " This event disabled tracking data , skip it.");
                    com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.m, 1);
                    c.a(this, this.e, this.f, str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.m);
                    return false;
                }
                if (!b(jSONObjectA, str, str2)) {
                    com.xiaomi.onetrack.util.q.a(a, " This event should not upload by sampling , skip it.");
                    com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.n, 1);
                    c.a(this, this.e, this.f, str2, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.n);
                    return false;
                }
                strA = com.xiaomi.onetrack.b.m.a(jSONObjectA, str2, com.xiaomi.onetrack.b.a.g, "");
            }
            String strB = com.xiaomi.onetrack.b.h.a().b(str);
            com.xiaomi.onetrack.util.q.a(a, "bannedParamsForApp: " + strB + ", bannedParamsForEvent: " + strA);
            Set<String> setA = com.xiaomi.onetrack.util.aa.a(strB, strA, com.xiaomi.onetrack.util.aa.b);
            a(jSONObject, setA);
            a(jSONObject2, setA);
            return true;
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(a, "oldEventOrNeedIdByCloudControl error：" + e.getMessage());
            return true;
        }
    }

    private boolean b(String str, String str2) {
        List<String> listA;
        if (!TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str)) {
            try {
                String[] strArrSplit = str.split(com.xiaomi.onetrack.util.aa.a);
                if (strArrSplit != null && strArrSplit.length >= 5 && (listA = com.xiaomi.onetrack.util.aa.a(str2, com.xiaomi.onetrack.util.aa.b)) != null) {
                    if (listA.contains(strArrSplit[4])) {
                        return true;
                    }
                }
            } catch (Exception e) {
                com.xiaomi.onetrack.util.q.b(a, "isMatchId error：" + e.toString());
            }
        }
        return false;
    }

    private boolean c(String str, String str2) {
        List<String> listA;
        if (TextUtils.isEmpty(str2)) {
            return true;
        }
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            String[] strArrSplit = str.split(com.xiaomi.onetrack.util.aa.a);
            if (strArrSplit != null && strArrSplit.length >= 5 && (listA = com.xiaomi.onetrack.util.aa.a(str2, com.xiaomi.onetrack.util.aa.b)) != null) {
                if (listA.contains(strArrSplit[4])) {
                    return true;
                }
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(a, "isMatchId error：" + e.toString());
        }
        return false;
    }

    private void a(JSONObject jSONObject, Set<String> set) {
        if (jSONObject == null || set == null || set.size() == 0) {
            com.xiaomi.onetrack.util.q.a(a, "jsonObject is null or bannedParams is empty");
            return;
        }
        com.xiaomi.onetrack.util.q.a(a, "jsonObject: " + jSONObject.toString() + ", bannedParams: " + set.toString());
        try {
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                if (set.contains(itKeys.next())) {
                    itKeys.remove();
                }
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(a, "filterParams error：" + e.toString());
        }
    }

    private boolean b(JSONObject jSONObject, String str, String str2) {
        String strA;
        if (com.xiaomi.onetrack.f.b.a(this.f.b())) {
            com.xiaomi.onetrack.util.q.a(a, "basicModeEnable is open,notUploadBySampling return false");
            return true;
        }
        long jA = com.xiaomi.onetrack.b.h.a().a(jSONObject, str, str2);
        Context contextB = com.xiaomi.onetrack.f.a.b();
        if (com.xiaomi.onetrack.util.r.j()) {
            strA = DeviceUtil.e(contextB);
            com.xiaomi.onetrack.util.q.a(a, "gaid: " + strA);
        } else {
            strA = com.xiaomi.onetrack.util.oaid.a.a().a(contextB);
            com.xiaomi.onetrack.util.q.a(a, "oaid: " + strA);
        }
        long jAbs = Math.abs(strA.hashCode()) % 100;
        boolean z = jA > jAbs;
        com.xiaomi.onetrack.util.q.a(a, "shouldUploadBySampling " + str2 + ",  shouldUpload=" + z + ", sample=" + jA + ", val=" + jAbs);
        return z;
    }

    private boolean a(JSONObject jSONObject) {
        try {
            return jSONObject.optBoolean(b.C0081b.F, false);
        } catch (Throwable unused) {
            com.xiaomi.onetrack.util.q.a(a, "");
            return false;
        }
    }

    private void a(String str, String str2, String str3) {
        if (TextUtils.isEmpty(str) && TextUtils.isEmpty(str2)) {
            return;
        }
        com.xiaomi.onetrack.util.q.a(a, String.format(str3, str, str2));
    }
}
