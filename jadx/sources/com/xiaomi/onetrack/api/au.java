package com.xiaomi.onetrack.api;

import android.os.Process;
import android.text.TextUtils;
import com.xiaomi.onetrack.Configuration;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.api.ax;
import com.xiaomi.onetrack.f.b;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class au implements ao, ax.a {
    private static final String a = "OneTrackSystemImp";
    private static final int b = 102400;
    private static final int c = 512000;
    private static final int d = 2;
    private final ConcurrentHashMap<String, String> e = new ConcurrentHashMap<>();
    private Configuration f;
    private ax g;
    private com.xiaomi.onetrack.util.w h;

    public au(Configuration configuration, com.xiaomi.onetrack.util.w wVar) {
        this.f = configuration;
        this.h = wVar;
        ax axVarA = ax.a();
        this.g = axVarA;
        axVarA.a(this);
        com.xiaomi.onetrack.util.i.a(new av(this));
    }

    @Override // com.xiaomi.onetrack.api.ao
    public void a(String str, String str2) {
        boolean zA = a(str2);
        com.xiaomi.onetrack.util.w wVar = this.h;
        if (wVar != null && !wVar.a(str) && !zA) {
            com.xiaomi.onetrack.util.q.a(a, "The privacy policy is not permitted, and the event is not basic or recommend event or custom dau event, skip it.");
            return;
        }
        if (!a(str, str2, zA)) {
            com.xiaomi.onetrack.h.d.b.a(this.f.getAppId(), str, com.xiaomi.onetrack.h.d.a.h, com.xiaomi.onetrack.h.d.a.m, 1);
            c.a(this, this.f, this.h, str, com.xiaomi.onetrack.h.d.a.h, com.xiaomi.onetrack.h.d.a.m);
            return;
        }
        if (!com.xiaomi.onetrack.c.j.b()) {
            if (!al.k.equalsIgnoreCase(str)) {
                com.xiaomi.onetrack.c.j.a(str, str2);
                return;
            }
        } else {
            com.xiaomi.onetrack.c.j.a(this);
        }
        if (com.xiaomi.onetrack.util.q.a) {
            com.xiaomi.onetrack.util.q.a(a, "track name:" + str + " data :" + str2 + " tid" + Process.myTid());
        }
        String appId = this.f.getAppId();
        if (zA) {
            appId = this.f.getAdEventAppId();
        }
        if (this.g.a(str, str2, appId)) {
            return;
        }
        if (com.xiaomi.onetrack.util.q.a) {
            com.xiaomi.onetrack.util.q.a(a, "track mIOneTrackService is null! SystemImpCacheManager cache data:" + str2);
        }
        if (!al.g.equals(str)) {
            com.xiaomi.onetrack.c.m.a().a(appId, str, str2);
        }
        com.xiaomi.onetrack.h.d.b.a(this.f.getAppId(), str, com.xiaomi.onetrack.h.d.a.h, com.xiaomi.onetrack.h.d.a.n, 1);
    }

    private boolean a(String str, String str2, boolean z) {
        if (OneTrack.isDisable()) {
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

    @Override // com.xiaomi.onetrack.api.ao
    public void a(int i) {
        this.g.a(i);
    }

    @Override // com.xiaomi.onetrack.api.ao
    public void a(boolean z) {
        if (ar.h) {
            com.xiaomi.onetrack.c.j.a(this);
        }
    }

    @Override // com.xiaomi.onetrack.api.ax.a
    public void a() {
        com.xiaomi.onetrack.util.i.a(new aw(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        try {
            com.xiaomi.onetrack.c.m.a().c(this.f.getAppId());
            if (TextUtils.isEmpty(this.f.getAdEventAppId())) {
                return;
            }
            com.xiaomi.onetrack.c.m.a().c(this.f.getAdEventAppId());
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.a(a, "trackCachedEvents: " + e.toString());
        }
    }

    private boolean a(String str) {
        try {
            return new JSONObject(str).optJSONObject(am.b).optBoolean(b.C0081b.F, false);
        } catch (Throwable unused) {
            com.xiaomi.onetrack.util.q.a(a, "");
            return false;
        }
    }
}
