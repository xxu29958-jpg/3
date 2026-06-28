package com.xiaomi.onetrack.api;

import android.content.Context;
import com.xiaomi.onetrack.Configuration;

/* JADX INFO: loaded from: classes3.dex */
public class ar extends c {
    public static volatile boolean h = true;
    private static final String i = "OneTrackImp";

    public static void a(String str, String str2) {
    }

    public ar(Context context, Configuration configuration) {
        super(context, configuration);
    }

    @Override // com.xiaomi.onetrack.api.c
    protected void a(Context context) {
        if (com.xiaomi.onetrack.util.r.b() && k() && b()) {
            com.xiaomi.onetrack.util.p.a().a((Boolean) true);
            this.a = new au(this.e, this.g);
        } else {
            com.xiaomi.onetrack.util.p.a().a((Boolean) false);
            this.a = new as(context, this.e, this.g);
        }
        ah.a().a(this.a);
    }

    @Override // com.xiaomi.onetrack.api.c
    protected boolean a() {
        return com.xiaomi.onetrack.util.r.b() && k() && b();
    }
}
