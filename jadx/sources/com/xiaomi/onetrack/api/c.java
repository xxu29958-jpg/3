package com.xiaomi.onetrack.api;

import android.app.Application;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.onetrack.Configuration;
import com.xiaomi.onetrack.OnMainThreadException;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.ServiceQualityEvent;
import com.xiaomi.onetrack.util.DeviceUtil;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c {
    protected static ExecutorService b = null;
    private static final String h = "BaseOneTrackImp";
    protected ao a;
    protected Context c;
    protected ap d;
    protected Configuration e;
    protected OneTrack.ICommonPropertyProvider f;
    protected com.xiaomi.onetrack.util.w g;
    private Handler i;

    protected abstract void a(Context context);

    protected abstract boolean a();

    public c(Context context, Configuration configuration) {
        Context applicationContext = context.getApplicationContext();
        this.c = applicationContext;
        this.e = configuration;
        e(applicationContext);
        Log.d(h, "OneTrackImp init : " + configuration.toString());
        Log.d(h, "OneTrackImp sdk ver : 3.1.2");
        com.xiaomi.onetrack.util.q.a(h, "BuildConfig.Channel:noimei");
    }

    private void e(Context context) {
        com.xiaomi.onetrack.util.r.a(this.e.isInternational(), this.e.getRegion(), this.e.getMode());
        if (this.e.getMode() == OneTrack.Mode.APP) {
            com.xiaomi.onetrack.util.r.a(this.e.isOverrideMiuiRegionSetting());
        }
        if (b == null) {
            b = new ThreadPoolExecutor(0, 1, 60L, TimeUnit.SECONDS, new LinkedBlockingQueue());
        }
        this.g = new com.xiaomi.onetrack.util.w(this.e);
        a(context);
        m();
        if (this.e.getMode() == OneTrack.Mode.APP) {
            b(context);
            if (this.e.isExceptionCatcherEnable()) {
                com.xiaomi.onetrack.util.i.a(new d(this, context));
            }
        }
        b.execute(new o(this));
    }

    private void m() {
        Handler handler = new Handler(Looper.getMainLooper());
        this.i = handler;
        if (handler.getLooper() != null) {
            com.xiaomi.onetrack.util.i.a(new z(this));
            this.i.postDelayed(new ab(this), ((long) (Math.random() * 1000.0d * 20.0d)) + 10000);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void n() {
        com.xiaomi.onetrack.util.q.a(h, "triggerOTMonitorBusiness");
        com.xiaomi.onetrack.util.i.a(new ac(this));
        Handler handler = this.i;
        if (handler == null || handler.getLooper() == null) {
            return;
        }
        this.i.postDelayed(new ad(this), 1800000L);
    }

    protected boolean b() {
        if (this.e.isOverrideMiuiRegionSetting()) {
            return TextUtils.equals(com.xiaomi.onetrack.util.r.m(), this.e.getRegion());
        }
        return true;
    }

    public void a(String str, String str2, Map<String, Object> map) {
        b.execute(new ae(this, str2, map, str));
    }

    public void a(String str, Map<String, Object> map) {
        b.execute(new af(this, str, map));
    }

    public void a(String str, Map<String, Object> map, List<String> list) {
        b.execute(new ag(this, str, map, list));
    }

    public void a(String str) {
        b.execute(new e(this, str));
    }

    public void a(String str, String str2, String str3, String str4, String str5, long j, Map<String, Object> map, boolean z) {
        b.execute(new f(this, z, str3, map, str, str2, str5, str4, j));
    }

    public void a(Map<String, Object> map) {
        b.execute(new g(this, map));
    }

    public void a(String str, Object obj) {
        b.execute(new h(this, obj, str));
    }

    public void a(String str, OneTrack.UserIdType userIdType, Map<String, Object> map, boolean z) {
        b.execute(new i(this, str, userIdType, z, map));
    }

    public void b(Map<String, ? extends Number> map) {
        b.execute(new j(this, map));
    }

    public void a(String str, Number number) {
        b.execute(new k(this, str, number));
    }

    public void a(Map<String, Object> map, boolean z) {
        b.execute(new l(this, z, map));
    }

    protected void b(Context context) {
        ((Application) context).registerActivityLifecycleCallbacks(new m(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o() {
        b.execute(new n(this));
    }

    protected void a(String str, boolean z) {
        b.execute(new p(this, str, z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, long j) {
        b.execute(new q(this, str, j));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e(boolean z) {
        b.execute(new r(this, z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean e(String str) {
        boolean zA = com.xiaomi.onetrack.util.s.a(str);
        if (!zA) {
            com.xiaomi.onetrack.util.q.b(h, String.format("Invalid eventname: %s. Eventname can only consist of numbers, letters, underscores ,and can not start with a number or \"onetrack_\" or \"ot_\"", str));
        }
        return !zA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean f(String str) {
        if ("onetrack_dau".equals(str) || al.ah.equals(str) || "ot_login".equals(str) || "ot_logout".equals(str)) {
            return false;
        }
        boolean zA = com.xiaomi.onetrack.util.s.a(str);
        if (!zA) {
            com.xiaomi.onetrack.util.q.b(h, String.format("Invalid eventname: %s. Eventname can only consist of numbers, letters, underscores ,and can not start with a number or \"onetrack_\" or \"ot_\"", str));
        }
        return !zA;
    }

    public void c(Map<String, Object> map) {
        if (map == null) {
            return;
        }
        b.execute(new s(this, map));
    }

    public void c() {
        b.execute(new t(this));
    }

    public void b(String str) {
        b.execute(new u(this, str));
    }

    public void a(OneTrack.ICommonPropertyProvider iCommonPropertyProvider) {
        this.f = iCommonPropertyProvider;
    }

    public OneTrack.ICommonPropertyProvider d() {
        return this.f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONObject g(String str) throws Throwable {
        try {
            OneTrack.ICommonPropertyProvider iCommonPropertyProvider = this.f;
            JSONObject jSONObjectA = com.xiaomi.onetrack.util.s.a(iCommonPropertyProvider != null ? iCommonPropertyProvider.getDynamicProperty(str) : null, false);
            String strA = com.xiaomi.onetrack.util.l.a(com.xiaomi.onetrack.util.s.a(this.e));
            return com.xiaomi.onetrack.util.s.a(jSONObjectA, !TextUtils.isEmpty(strA) ? new JSONObject(strA) : null);
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(h, "getCommonProperty failed, e: " + e.getMessage());
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONObject d(Map<String, Object> map) throws Throwable {
        try {
            JSONObject jSONObjectA = com.xiaomi.onetrack.util.s.a(map, false);
            String strA = com.xiaomi.onetrack.util.l.a(com.xiaomi.onetrack.util.s.a(this.e));
            return com.xiaomi.onetrack.util.s.a(jSONObjectA, !TextUtils.isEmpty(strA) ? new JSONObject(strA) : null);
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(h, "getCommonPropertyForException failed, e: " + e.getMessage());
            return null;
        }
    }

    public void c(String str) {
        if (!TextUtils.isEmpty(str)) {
            str = str.toUpperCase();
        }
        com.xiaomi.onetrack.util.r.a(this.e.isInternational(), str, this.e.getMode());
        com.xiaomi.onetrack.b.a.a().d(str);
    }

    public void d(String str) {
        b.execute(new v(this, str));
    }

    public String e() throws OnMainThreadException {
        if (com.xiaomi.onetrack.util.x.a()) {
            throw new OnMainThreadException("Can't call this method on main thread");
        }
        return com.xiaomi.onetrack.util.p.a().b();
    }

    public String c(Context context) throws OnMainThreadException {
        if (com.xiaomi.onetrack.util.x.a()) {
            throw new OnMainThreadException("Can't call this method on main thread");
        }
        return DeviceUtil.j(context);
    }

    public String d(Context context) throws OnMainThreadException {
        if (com.xiaomi.onetrack.util.x.a()) {
            throw new OnMainThreadException("Can't call this method on main thread");
        }
        return DeviceUtil.k(context);
    }

    public void f() {
        DeviceUtil.e();
    }

    public boolean g() {
        return DeviceUtil.f();
    }

    public void a(ServiceQualityEvent serviceQualityEvent) {
        if (serviceQualityEvent == null) {
            return;
        }
        b.execute(new w(this, serviceQualityEvent));
    }

    public void a(boolean z) {
        com.xiaomi.onetrack.util.q.a = z;
    }

    private void p() {
        b.execute(new x(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void q() {
        if (com.xiaomi.onetrack.c.j.d()) {
            b.execute(new y(this));
        }
    }

    protected void h() {
        try {
            if (!i() && this.e.getMode() == OneTrack.Mode.APP) {
                long jD = com.xiaomi.onetrack.f.a.d();
                String strA = a(jD, com.xiaomi.onetrack.f.a.c());
                String strV = com.xiaomi.onetrack.util.ab.v();
                if (TextUtils.isEmpty(strV)) {
                    com.xiaomi.onetrack.util.ab.i(strA);
                    return;
                }
                JSONObject jSONObject = new JSONObject(strV);
                long jOptLong = jSONObject.optLong(al.Z);
                String strOptString = jSONObject.optString(al.aa);
                if (jOptLong != jD) {
                    com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), al.l, com.xiaomi.onetrack.h.d.a.e, "", 1);
                    com.xiaomi.onetrack.util.ab.i(strA);
                    j().a(al.l, am.a(jOptLong, strOptString, jD, com.xiaomi.onetrack.f.a.f(), this.e, this.g));
                }
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(h, "trackUpgradeEvent error: " + e.toString());
            if (e instanceof JSONException) {
                com.xiaomi.onetrack.h.d.b.a(this.e.getAppId(), al.l, com.xiaomi.onetrack.h.d.a.g, "", 1);
                a(j(), this.e, this.g, al.l, com.xiaomi.onetrack.h.d.a.g, "");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void r() {
        if (i()) {
            return;
        }
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            long jB = com.xiaomi.onetrack.util.ab.B();
            if (jCurrentTimeMillis - jB > 0 && com.xiaomi.onetrack.util.ad.a(jB)) {
                com.xiaomi.onetrack.util.q.a(h, "trackMonitorEvent has been tracked today");
                return;
            }
            int i = 0;
            do {
                com.xiaomi.onetrack.h.c.a aVarB = com.xiaomi.onetrack.h.b.b.a().b();
                if (aVarB != null) {
                    j().a(al.f, am.a(aVarB, this.e, this.g));
                    com.xiaomi.onetrack.h.b.b.a().a(aVarB.b(), aVarB.a());
                }
                i++;
                if (aVarB == null) {
                    break;
                }
            } while (i <= 100);
            com.xiaomi.onetrack.util.ab.j(System.currentTimeMillis());
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(h, "trackMonitorEvent error: " + e.toString());
        }
    }

    private String a(long j, String str) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(al.aa, str);
        jSONObject.put(al.Z, j);
        return jSONObject.toString();
    }

    public void a(OneTrack.IEventHook iEventHook) {
        this.g.a(iEventHook);
    }

    public void b(boolean z) {
        if (this.e.isUseCustomPrivacyPolicy()) {
            b.execute(new aa(this, z));
        }
    }

    public void c(boolean z) {
        com.xiaomi.onetrack.util.w wVar = this.g;
        if (wVar != null) {
            wVar.b(z);
        }
    }

    public void d(boolean z) {
        com.xiaomi.onetrack.util.oaid.a.a().a(z);
    }

    public boolean i() {
        if (!OneTrack.isDisable()) {
            return false;
        }
        com.xiaomi.onetrack.util.q.a(h, "isDisable is true,Not allowed Track");
        return true;
    }

    protected ao j() {
        return this.a;
    }

    public String a(Intent intent) throws OnMainThreadException {
        if (!com.xiaomi.onetrack.util.r.k()) {
            if (com.xiaomi.onetrack.util.x.a()) {
                throw new OnMainThreadException("Can't call this method on main thread");
            }
            if (intent == null || !a.a().c()) {
                com.xiaomi.onetrack.util.q.b(h, "Not allowed to call,intent is null or Not specify the package name");
                return "";
            }
            return a.a().a(intent);
        }
        com.xiaomi.onetrack.util.q.a(h, "this appActiveBroadcast method is not supported in the international version");
        return "";
    }

    protected boolean k() {
        if (com.xiaomi.onetrack.util.q.a) {
            com.xiaomi.onetrack.util.q.a(h, "enable:" + l() + " isSupportEmptyEvent: " + s() + "_isSupportAdMonitor():" + t());
        }
        return l() && s() && t();
    }

    protected boolean l() {
        try {
            int componentEnabledSetting = com.xiaomi.onetrack.f.a.b().getPackageManager().getComponentEnabledSetting(new ComponentName(ax.a, ax.b));
            return componentEnabledSetting == 1 || componentEnabledSetting == 0;
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(h, "enable error:" + e.toString());
            return false;
        }
    }

    private static boolean s() {
        try {
            int i = com.xiaomi.onetrack.f.a.b().getPackageManager().getPackageInfo(ax.a, 0).versionCode;
            if (i >= 2020062900) {
                return true;
            }
            com.xiaomi.onetrack.util.q.a(h, "system analytics version: " + i);
        } catch (Throwable th) {
            com.xiaomi.onetrack.util.q.b(h, "isSupportEmptyEvent error:" + th.getMessage());
        }
        return false;
    }

    private boolean t() {
        try {
            if (TextUtils.isEmpty(this.e.getAdEventAppId()) || OneTrack.isUseSystemNetTrafficOnly()) {
                return true;
            }
            int i = com.xiaomi.onetrack.f.a.b().getPackageManager().getPackageInfo(ax.a, 0).versionCode;
            com.xiaomi.onetrack.util.q.a(h, "system analytics version: " + i);
            return i >= 2022042900;
        } catch (Throwable th) {
            com.xiaomi.onetrack.util.q.b(h, "isSupportAdMonitor error:" + th.getMessage());
            return true;
        }
    }

    public static void a(ao aoVar, Configuration configuration, com.xiaomi.onetrack.util.w wVar, String str, String str2, String str3) {
        try {
            if (!com.xiaomi.onetrack.h.a.a.a().b(configuration.getAppId(), str)) {
                com.xiaomi.onetrack.util.q.a(h, "trackFailedEvent, should not record");
            } else {
                aoVar.a(al.g, am.a(str, str2, str3, configuration, wVar));
                com.xiaomi.onetrack.h.a.a.a().c(configuration.getAppId(), str);
            }
        } catch (Exception e) {
            com.xiaomi.onetrack.util.q.b(h, "trackFailedEvent error: " + e.toString());
        }
    }
}
