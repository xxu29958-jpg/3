package com.xiaomi.onetrack.util;

import com.xiaomi.onetrack.Configuration;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.api.al;

/* JADX INFO: loaded from: classes3.dex */
public class w {
    private static final String a = "custom_open";
    private static final String b = "custom_close";
    private static final String c = "exprience_open";
    private static final String d = "exprience_close";
    private static final String e = "PrivacyManager";
    private static final long l = 900000;
    private OneTrack.IEventHook f;
    private Configuration g;
    private boolean h;
    private boolean i;
    private boolean j = false;
    private long k = 0;

    public w(Configuration configuration) {
        this.g = configuration;
        this.h = ab.j(s.a(configuration));
    }

    public boolean a(String str) {
        boolean zC;
        if (this.g.isUseCustomPrivacyPolicy()) {
            q.a(e, "use custom privacy policy, the policy is ".concat(this.h ? "open" : "close"));
            zC = this.h;
        } else {
            zC = c();
            q.a(e, "use system experience plan, the policy is ".concat(zC ? "open" : "close"));
        }
        if (zC) {
            return zC;
        }
        boolean zC2 = c(str);
        boolean zB = b(str);
        boolean zD = d(str);
        StringBuilder sb = new StringBuilder("This event ");
        sb.append(str);
        sb.append(zC2 ? " is " : " is not ");
        sb.append("basic event and ");
        sb.append(zB ? "is" : "is not");
        sb.append(" recommend event and ");
        sb.append(zD ? "is" : "is not");
        sb.append(" custom dau event");
        q.a(e, sb.toString());
        return zC2 || zB || zD;
    }

    private boolean c(String str) {
        return "onetrack_dau".equals(str) || al.i.equals(str);
    }

    public boolean b(String str) {
        OneTrack.IEventHook iEventHook = this.f;
        return iEventHook != null && iEventHook.isRecommendEvent(str);
    }

    private boolean d(String str) {
        OneTrack.IEventHook iEventHook = this.f;
        return iEventHook != null && iEventHook.isCustomDauEvent(str);
    }

    public void a(OneTrack.IEventHook iEventHook) {
        this.f = iEventHook;
    }

    public void a(boolean z) {
        this.h = z;
    }

    public String a() {
        if (this.g.isUseCustomPrivacyPolicy()) {
            if (this.h) {
                return a;
            }
            return b;
        }
        if (c()) {
            return c;
        }
        return d;
    }

    private boolean c() {
        if (Math.abs(System.currentTimeMillis() - this.k) > l) {
            this.k = System.currentTimeMillis();
            this.i = r.a(com.xiaomi.onetrack.f.a.b());
        }
        return this.i;
    }

    public boolean b() {
        return this.j;
    }

    public void b(boolean z) {
        this.j = z;
    }
}
