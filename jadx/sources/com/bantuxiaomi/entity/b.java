package com.bantuxiaomi.entity;

/* JADX INFO: compiled from: UpdateInfo.java */
/* JADX INFO: loaded from: classes.dex */
public final class b {
    private int a = 1;
    private String b = "1";
    private boolean c = false;
    private String d = "";
    private String e = "";

    public final int a() {
        return this.a;
    }

    public final void a(int versionCode) {
        this.a = versionCode;
    }

    private String e() {
        return this.b;
    }

    public final void a(String versionName) {
        this.b = versionName;
    }

    public final boolean b() {
        return this.c;
    }

    public final void a(boolean isMustUpdate) {
        this.c = isMustUpdate;
    }

    public final String c() {
        return this.d;
    }

    public final void b(String url) {
        this.d = url;
    }

    public final String d() {
        return this.e;
    }

    public final void c(String updateTime) {
        this.e = updateTime;
    }
}
