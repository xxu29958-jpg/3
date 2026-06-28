package com.xiaomi.gamecenter.sdk.anti.bean;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class AntiText {
    public static ChangeQuickRedirect changeQuickRedirect;
    private JSONObject a;
    private int b;
    private boolean c;
    private String d;
    private String e;
    private String f;

    public AntiText(JSONObject jSONObject) {
        this.d = "";
        this.e = "";
        this.f = "";
        this.a = jSONObject;
        if (jSONObject == null) {
            return;
        }
        this.b = jSONObject.optInt("index");
        this.c = jSONObject.optBoolean("bold", false);
        this.d = jSONObject.optString("color");
        this.e = jSONObject.optString("text");
        this.f = jSONObject.optString("partContent");
    }

    public int a() {
        return this.b;
    }

    public boolean b() {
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
}
