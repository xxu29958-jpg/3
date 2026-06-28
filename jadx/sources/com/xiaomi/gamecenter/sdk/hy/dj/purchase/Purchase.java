package com.xiaomi.gamecenter.sdk.hy.dj.purchase;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public abstract class Purchase implements Serializable {
    public static ChangeQuickRedirect changeQuickRedirect;
    private String a = "";
    private String b = "";

    public String d() {
        return this.a;
    }

    public void d(String str) {
        this.a = str;
    }

    public String e() {
        return this.b;
    }

    public void e(String str) {
        this.b = str;
    }
}
