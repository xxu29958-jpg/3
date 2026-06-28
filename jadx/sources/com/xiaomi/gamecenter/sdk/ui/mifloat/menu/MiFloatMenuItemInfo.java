package com.xiaomi.gamecenter.sdk.ui.mifloat.menu;

import com.alipay.sdk.m.x.d;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MiFloatMenuItemInfo {
    public static ChangeQuickRedirect changeQuickRedirect;
    private String a;
    private String b;
    private int c;
    private String d;
    private boolean e = false;

    public static MiFloatMenuItemInfo a(JSONObject jSONObject) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{jSONObject}, null, changeQuickRedirect, true, 1528, new Class[]{JSONObject.class}, MiFloatMenuItemInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiFloatMenuItemInfo) patchProxyResultProxy.result;
        }
        if (jSONObject == null) {
            return null;
        }
        MiFloatMenuItemInfo miFloatMenuItemInfo = new MiFloatMenuItemInfo();
        miFloatMenuItemInfo.b(jSONObject.optString(d.v));
        miFloatMenuItemInfo.a(jSONObject.optString("icon"));
        miFloatMenuItemInfo.a(jSONObject.optInt("type"));
        miFloatMenuItemInfo.c(jSONObject.optString("actUrl"));
        return miFloatMenuItemInfo;
    }

    public String a() {
        return this.a;
    }

    public void a(int i) {
        this.c = i;
    }

    public void a(String str) {
        this.a = str;
    }

    public void a(boolean z) {
        this.e = z;
    }

    public String b() {
        return this.b;
    }

    public void b(String str) {
        this.b = str;
    }

    public void c(String str) {
        this.d = str;
    }

    public boolean c() {
        return this.e;
    }

    public int d() {
        return this.c;
    }

    public String e() {
        return this.d;
    }
}
