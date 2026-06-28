package com.xiaomi.gamecenter.sdk.protocol.result;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import java.io.Serializable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class SdkInitResult {
    public static ChangeQuickRedirect changeQuickRedirect;
    protected int a;
    private String b;
    private boolean c;
    private boolean d;
    private String e;
    private String f;
    private String g;
    private String h;
    private boolean i;
    private String j;
    private String k;
    private CrashNotice l;

    public static class CrashNotice implements Serializable {
        public static ChangeQuickRedirect changeQuickRedirect;
        int a;
        String b;
        String c;
        String d;
        String e;
        boolean f;
        int g;

        public int a() {
            return this.g;
        }

        public int b() {
            return this.a;
        }

        public String c() {
            return this.b;
        }

        public String d() {
            return this.c;
        }

        public String e() {
            return this.d;
        }

        public String f() {
            return this.e;
        }

        public boolean g() {
            return this.f;
        }
    }

    public SdkInitResult(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        this.a = jSONObject.optInt("retCode");
        this.b = jSONObject.optString("dispalyToolBar");
        this.c = jSONObject.optBoolean("addiction");
        this.d = jSONObject.optBoolean("visitor");
        this.e = jSONObject.optString("noGamesAfterMillisOfDay");
        this.f = jSONObject.optString("noGamesBeforeMillisOfDay");
        this.g = jSONObject.optString("workdayDuration");
        this.h = jSONObject.optString("freeDayDuration");
        this.i = jSONObject.optBoolean("openSmallJar");
        this.j = jSONObject.optString("redirectButtonName");
        this.k = jSONObject.optString("redirectUrl");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("crashNotice");
        if (jSONObjectOptJSONObject == null) {
            return;
        }
        CrashNotice crashNotice = new CrashNotice();
        crashNotice.c = jSONObjectOptJSONObject.optString("crashContent");
        crashNotice.d = jSONObjectOptJSONObject.optString("crashContentUrl");
        crashNotice.a = jSONObjectOptJSONObject.optInt("crashRetCode");
        crashNotice.b = jSONObjectOptJSONObject.optString("crashTitle");
        crashNotice.g = jSONObjectOptJSONObject.optInt("isInterception");
        this.l = crashNotice;
    }

    public int a() {
        return this.a;
    }

    public String b() {
        return this.b;
    }

    public boolean c() {
        return this.c;
    }

    public boolean d() {
        return this.d;
    }

    public String e() {
        return this.e;
    }

    public String f() {
        return this.f;
    }

    public String g() {
        return this.g;
    }

    public String h() {
        return this.h;
    }

    public boolean i() {
        return this.i;
    }

    public String j() {
        return this.j;
    }

    public String k() {
        return this.k;
    }

    public CrashNotice l() {
        return this.l;
    }
}
