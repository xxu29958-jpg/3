package com.xiaomi.gamecenter.sdk.anti.bean;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;

/* JADX INFO: loaded from: classes3.dex */
public class GameInfo {
    public static ChangeQuickRedirect changeQuickRedirect;
    private String a;
    private String b;
    private String c;
    private boolean d;
    private boolean e;

    public GameInfo(String str, String str2, boolean z, boolean z2) {
        this.a = str;
        this.b = str2;
        this.e = z;
        this.d = z2;
    }

    public void a(String str) {
        this.c = str;
    }

    public boolean a() {
        return this.d;
    }

    public String b() {
        return this.a;
    }

    public String c() {
        return this.c;
    }

    public String d() {
        return this.b;
    }

    public boolean e() {
        return this.e;
    }
}
