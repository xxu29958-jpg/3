package com.bantuxiaomi.c;

import android.os.Handler;
import android.os.Message;

/* JADX INFO: compiled from: UpdateHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class d extends Handler {
    public static final int a = 1;
    public static final int b = 2;
    public static final int c = 3;
    public static final int d = 4;
    public static final int e = 5;
    public static final int f = 6;
    public static final int g = 7;
    public static final String h = "1";
    private com.bantuxiaomi.entity.b i = new com.bantuxiaomi.entity.b();
    private e j;

    public d(e updateManager) {
        this.j = updateManager;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message msg) {
        switch (msg.what) {
            case 1:
                this.i.a(Integer.parseInt(msg.getData().getString("versionCode")));
                this.i.b(msg.getData().getString("versionUrl"));
                this.i.a("1".equals(msg.getData().getString("isMust")));
                this.i.c(msg.getData().getString("updateTime"));
                this.i.a(msg.getData().getString("versionName"));
                this.j.a(this.i);
                break;
            case 2:
                this.j.a();
                break;
            case 3:
                this.j.b();
                break;
            case 4:
                this.j.c();
                break;
            case 5:
                this.j.e();
                break;
            case 6:
                this.j.d();
                break;
            case 7:
                this.j.f();
                break;
        }
    }

    private void a(Message msg) {
        this.i.a(Integer.parseInt(msg.getData().getString("versionCode")));
        this.i.b(msg.getData().getString("versionUrl"));
        String isMust = msg.getData().getString("isMust");
        this.i.a("1".equals(isMust));
        this.i.c(msg.getData().getString("updateTime"));
        this.i.a(msg.getData().getString("versionName"));
    }
}
