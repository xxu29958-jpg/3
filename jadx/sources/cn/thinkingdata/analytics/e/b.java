package cn.thinkingdata.analytics.e;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.SystemClock;
import android.text.TextUtils;
import cn.thinkingdata.analytics.ScreenAutoTracker;
import cn.thinkingdata.analytics.TDPresetProperties;
import cn.thinkingdata.analytics.ThinkingAnalyticsSDK;
import cn.thinkingdata.analytics.ThinkingDataAutoTrackAppViewScreenUrl;
import cn.thinkingdata.analytics.f.d;
import cn.thinkingdata.analytics.utils.f;
import cn.thinkingdata.analytics.utils.j;
import cn.thinkingdata.analytics.utils.p;
import cn.thinkingdata.core.utils.TDLog;
import com.xiaomi.onetrack.a.a;
import java.lang.ref.WeakReference;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TimerTask;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class b implements Application.ActivityLifecycleCallbacks {
    private final ThinkingAnalyticsSDK c;
    private d e;
    private WeakReference<Activity> f;
    private boolean a = false;
    private final Object b = new Object();
    private volatile Boolean d = true;
    private final List<WeakReference<Activity>> g = new ArrayList();
    private boolean h = false;

    class a implements Runnable {
        final /* synthetic */ JSONObject a;
        final /* synthetic */ cn.thinkingdata.analytics.utils.d b;
        final /* synthetic */ String c;
        final /* synthetic */ String d;
        final /* synthetic */ boolean e;

        a(JSONObject jSONObject, cn.thinkingdata.analytics.utils.d dVar, String str, String str2, boolean z) {
            this.a = jSONObject;
            this.b = dVar;
            this.c = str;
            this.d = str2;
            this.e = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            JSONObject autoTrackStartProperties = b.this.c.getAutoTrackStartProperties();
            try {
                p.a(this.a, autoTrackStartProperties, b.this.c.mConfig.getDefaultTimeZone());
            } catch (JSONException e) {
                TDLog.i("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", e);
            }
            cn.thinkingdata.analytics.f.a aVar = new cn.thinkingdata.analytics.f.a(b.this.c, j.TRACK, autoTrackStartProperties, this.b, this.c, this.d, this.e);
            aVar.a = "ta_app_start";
            b.this.c.trackInternal(aVar);
        }
    }

    /* JADX INFO: renamed from: cn.thinkingdata.analytics.e.b$b, reason: collision with other inner class name */
    class C0009b extends TimerTask {
        final /* synthetic */ cn.thinkingdata.analytics.utils.d a;

        C0009b(cn.thinkingdata.analytics.utils.d dVar) {
            this.a = dVar;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (b.this.d.booleanValue()) {
                b.this.d = false;
                JSONObject jSONObject = new JSONObject();
                try {
                    if (!TDPresetProperties.disableList.contains("#resume_from_background")) {
                        jSONObject.put("#resume_from_background", b.this.a);
                    }
                    if (!TDPresetProperties.disableList.contains("#start_reason")) {
                        String strA = b.this.a();
                        if (!strA.equals(new JSONObject().toString())) {
                            jSONObject.put("#start_reason", strA);
                        }
                    }
                } catch (Exception unused) {
                } catch (Throwable th) {
                    b.this.c.autoTrack("ta_app_start", jSONObject, this.a);
                    b.this.c.flush();
                    b.this.h = true;
                    throw th;
                }
                b.this.c.autoTrack("ta_app_start", jSONObject, this.a);
                b.this.c.flush();
                b.this.h = true;
            }
        }
    }

    public b(ThinkingAnalyticsSDK thinkingAnalyticsSDK, String str) {
        this.c = thinkingAnalyticsSDK;
    }

    public static JSONArray a(Object obj) throws JSONException {
        JSONArray jSONArray = new JSONArray();
        if (!obj.getClass().isArray()) {
            throw new JSONException("Not a primitive array: " + obj.getClass());
        }
        int length = Array.getLength(obj);
        for (int i = 0; i < length; i++) {
            jSONArray.put(b(Array.get(obj, i)));
        }
        return jSONArray;
    }

    private void a(Activity activity, cn.thinkingdata.analytics.utils.d dVar) {
        if (this.d.booleanValue() || this.a) {
            this.c.mSessionManager.b();
            if (this.c.isAutoTrackEnabled()) {
                try {
                    if (!this.c.isAutoTrackEventTypeIgnored(ThinkingAnalyticsSDK.AutoTrackEventType.APP_START)) {
                        this.d = false;
                        JSONObject jSONObject = new JSONObject();
                        if (!TDPresetProperties.disableList.contains("#resume_from_background")) {
                            jSONObject.put("#resume_from_background", this.a);
                        }
                        if (!TDPresetProperties.disableList.contains("#start_reason")) {
                            String strA = a();
                            if (!strA.equals(new JSONObject().toString())) {
                                jSONObject.put("#start_reason", strA);
                            }
                        }
                        p.a(jSONObject, activity);
                        if (this.e != null) {
                            double d = Double.parseDouble(this.e.a(SystemClock.elapsedRealtime()));
                            if (d > 0.0d && !TDPresetProperties.disableList.contains("#background_duration")) {
                                jSONObject.put("#background_duration", d);
                            }
                        }
                        if (dVar == null) {
                            this.c.autoTrack("ta_app_start", jSONObject);
                        } else {
                            if (this.c.getStatusHasDisabled()) {
                                return;
                            }
                            String statusAccountId = this.c.getStatusAccountId();
                            this.c.mTrackTaskManager.a(new a(jSONObject, dVar, this.c.getStatusIdentifyId(), statusAccountId, this.c.isStatusTrackSaveOnly()));
                            this.h = true;
                        }
                    }
                    if (dVar == null && !this.c.isAutoTrackEventTypeIgnored(ThinkingAnalyticsSDK.AutoTrackEventType.APP_END)) {
                        this.c.timeEvent("ta_app_end");
                        this.h = true;
                    }
                } catch (Exception e) {
                    TDLog.i("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", e);
                }
            }
            try {
                this.c.appBecomeActive();
                this.e = null;
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    private boolean a(Activity activity, boolean z) {
        synchronized (this.b) {
            Iterator<WeakReference<Activity>> it = this.g.iterator();
            while (it.hasNext()) {
                if (it.next().get() == activity) {
                    if (z) {
                        it.remove();
                    }
                    return false;
                }
            }
            return true;
        }
    }

    public static Object b(Object obj) {
        if (obj == null) {
            return JSONObject.NULL;
        }
        if ((obj instanceof JSONArray) || (obj instanceof JSONObject) || obj.equals(JSONObject.NULL)) {
            return obj;
        }
        if (obj instanceof Collection) {
            return new JSONArray((Collection) obj);
        }
        if (obj.getClass().isArray()) {
            return a(obj);
        }
        if (obj instanceof Map) {
            return new JSONObject((Map) obj);
        }
        if (!(obj instanceof Boolean) && !(obj instanceof Byte) && !(obj instanceof Character) && !(obj instanceof Double) && !(obj instanceof Float) && !(obj instanceof Integer) && !(obj instanceof Long) && !(obj instanceof Short) && !(obj instanceof String)) {
            if (obj.getClass().getPackage().getName().startsWith("java.")) {
                return obj.toString();
            }
            return null;
        }
        return obj;
    }

    String a() {
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        WeakReference<Activity> weakReference = this.f;
        if (weakReference != null) {
            try {
                Intent intent = weakReference.get().getIntent();
                if (intent != null) {
                    String dataString = intent.getDataString();
                    if (!TextUtils.isEmpty(dataString)) {
                        jSONObject.put(a.C0079a.g, dataString);
                    }
                    Bundle extras = intent.getExtras();
                    if (extras != null) {
                        for (String str : extras.keySet()) {
                            Object obj = extras.get(str);
                            Object objB = b(obj);
                            if (objB != null && objB != JSONObject.NULL) {
                                jSONObject2.put(str, b(obj));
                            }
                        }
                        jSONObject.put("data", jSONObject2);
                    }
                }
            } catch (Exception unused) {
                return jSONObject.toString();
            }
        }
        return jSONObject.toString();
    }

    public void a(JSONObject jSONObject) {
        this.c.autoTrack("ta_app_crash", jSONObject);
        this.c.autoTrack("ta_app_end", new JSONObject());
        this.h = false;
        this.c.flush();
    }

    public void a(boolean z) {
        this.h = z;
    }

    boolean a(Context context) {
        try {
            Resources resources = context.getResources();
            return resources.getBoolean(resources.getIdentifier("TAEnableBackgroundStartEvent", "bool", context.getPackageName()));
        } catch (Exception unused) {
            return false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x005a A[Catch: all -> 0x005c, DONT_GENERATE, TryCatch #1 {, blocks: (B:4:0x0003, B:6:0x000b, B:8:0x001a, B:10:0x0024, B:12:0x0030, B:14:0x003c, B:17:0x0055, B:18:0x005a), top: B:25:0x0003, inners: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void b() {
        /*
            r5 = this;
            java.lang.Object r0 = r5.b
            monitor-enter(r0)
            java.lang.Boolean r1 = r5.d     // Catch: java.lang.Throwable -> L5c
            boolean r1 = r1.booleanValue()     // Catch: java.lang.Throwable -> L5c
            if (r1 == 0) goto L5a
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r1 = r5.c     // Catch: java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.h.a r1 = r1.mSessionManager     // Catch: java.lang.Throwable -> L5c
            r1.b()     // Catch: java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r1 = r5.c     // Catch: java.lang.Throwable -> L5c
            boolean r1 = r1.isAutoTrackEnabled()     // Catch: java.lang.Throwable -> L5c
            if (r1 == 0) goto L5a
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r1 = r5.c     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK$AutoTrackEventType r2 = cn.thinkingdata.analytics.ThinkingAnalyticsSDK.AutoTrackEventType.APP_START     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            boolean r1 = r1.isAutoTrackEventTypeIgnored(r2)     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            if (r1 != 0) goto L5a
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r1 = r5.c     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.TDConfig r1 = r1.mConfig     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            android.content.Context r1 = r1.mContext     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            boolean r1 = cn.thinkingdata.analytics.utils.p.e(r1)     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            if (r1 != 0) goto L3c
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r1 = r5.c     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.TDConfig r1 = r1.mConfig     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            android.content.Context r1 = r1.mContext     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            boolean r1 = r5.a(r1)     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            if (r1 == 0) goto L5a
        L3c:
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r1 = r5.c     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.utils.a r1 = r1.mCalibratedTimeManager     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.utils.d r1 = r1.a()     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            cn.thinkingdata.analytics.e.b$b r2 = new cn.thinkingdata.analytics.e.b$b     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            r2.<init>(r1)     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            java.util.Timer r1 = new java.util.Timer     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            r1.<init>()     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            r3 = 100
            r1.schedule(r2, r3)     // Catch: java.lang.Exception -> L54 java.lang.Throwable -> L5c
            goto L5a
        L54:
            r1 = move-exception
            java.lang.String r2 = "ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks"
            cn.thinkingdata.core.utils.TDLog.i(r2, r1)     // Catch: java.lang.Throwable -> L5c
        L5a:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L5c
            return
        L5c:
            r1 = move-exception
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L5c
            throw r1
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.e.b.b():void");
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
        TDLog.i("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", "onActivityCreated");
        this.f = new WeakReference<>(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        synchronized (this.b) {
            if (a(activity, false)) {
                TDLog.i("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", "onActivityPaused: the SDK was initialized after the onActivityStart of " + activity);
                this.g.add(new WeakReference<>(activity));
                if (this.g.size() == 1) {
                    a(activity, this.c.getAutoTrackStartTime());
                    this.c.flush();
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        synchronized (this.b) {
            if (a(activity, false)) {
                TDLog.i("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", "onActivityResumed: the SDK was initialized after the onActivityStart of " + activity);
                this.g.add(new WeakReference<>(activity));
                if (this.g.size() == 1) {
                    a(activity, this.c.getAutoTrackStartTime());
                    this.c.flush();
                }
            }
        }
        try {
            boolean z = !this.c.isActivityAutoTrackAppViewScreenIgnored(activity.getClass());
            if (this.c.isAutoTrackEnabled() && z && !this.c.isAutoTrackEventTypeIgnored(ThinkingAnalyticsSDK.AutoTrackEventType.APP_VIEW_SCREEN)) {
                try {
                    JSONObject jSONObject = new JSONObject();
                    if (!TDPresetProperties.disableList.contains("#screen_name")) {
                        jSONObject.put("#screen_name", activity.getClass().getCanonicalName());
                    }
                    p.a(jSONObject, activity);
                    if (activity instanceof ScreenAutoTracker) {
                        ScreenAutoTracker screenAutoTracker = (ScreenAutoTracker) activity;
                        String screenUrl = screenAutoTracker.getScreenUrl();
                        JSONObject trackProperties = screenAutoTracker.getTrackProperties();
                        if (trackProperties == null || !f.a(trackProperties)) {
                            TDLog.d("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", "invalid properties: " + trackProperties);
                        } else {
                            p.a(trackProperties, jSONObject, this.c.mConfig.getDefaultTimeZone());
                        }
                        this.c.trackViewScreenInternal(screenUrl, jSONObject);
                        return;
                    }
                    ThinkingDataAutoTrackAppViewScreenUrl thinkingDataAutoTrackAppViewScreenUrl = (ThinkingDataAutoTrackAppViewScreenUrl) activity.getClass().getAnnotation(ThinkingDataAutoTrackAppViewScreenUrl.class);
                    if (thinkingDataAutoTrackAppViewScreenUrl == null || !(TextUtils.isEmpty(thinkingDataAutoTrackAppViewScreenUrl.appId()) || this.c.getToken().equals(thinkingDataAutoTrackAppViewScreenUrl.appId()))) {
                        if (this.c.isIgnoreAppViewInExtPackage()) {
                            return;
                        }
                        this.c.autoTrack("ta_app_view", jSONObject);
                    } else {
                        String strUrl = thinkingDataAutoTrackAppViewScreenUrl.url();
                        if (TextUtils.isEmpty(strUrl)) {
                            strUrl = activity.getClass().getCanonicalName();
                        }
                        this.c.trackViewScreenInternal(strUrl, jSONObject);
                    }
                } catch (Exception e) {
                    TDLog.i("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", e);
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
        TDLog.i("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", "onActivityStarted");
        this.f = new WeakReference<>(activity);
        try {
            synchronized (this.b) {
                if (this.g.size() == 0) {
                    a(activity, (cn.thinkingdata.analytics.utils.d) null);
                }
                if (a(activity, false)) {
                    this.g.add(new WeakReference<>(activity));
                } else {
                    TDLog.w("ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks", "Unexpected state. The activity might not be stopped correctly: " + activity);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:52:0x007f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // android.app.Application.ActivityLifecycleCallbacks
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void onActivityStopped(android.app.Activity r6) {
        /*
            r5 = this;
            java.lang.String r0 = "onActivityStopped: the SDK might be initialized after the onActivityStart of "
            java.lang.String r1 = "ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks"
            java.lang.String r2 = "onActivityStopped"
            cn.thinkingdata.core.utils.TDLog.i(r1, r2)
            java.lang.Object r1 = r5.b     // Catch: java.lang.Exception -> L9b
            monitor-enter(r1)     // Catch: java.lang.Exception -> L9b
            r2 = 1
            boolean r3 = r5.a(r6, r2)     // Catch: java.lang.Throwable -> L98
            if (r3 == 0) goto L27
            java.lang.String r2 = "ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks"
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L98
            r3.<init>(r0)     // Catch: java.lang.Throwable -> L98
            java.lang.StringBuilder r6 = r3.append(r6)     // Catch: java.lang.Throwable -> L98
            java.lang.String r6 = r6.toString()     // Catch: java.lang.Throwable -> L98
            cn.thinkingdata.core.utils.TDLog.i(r2, r6)     // Catch: java.lang.Throwable -> L98
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L98
            return
        L27:
            java.util.List<java.lang.ref.WeakReference<android.app.Activity>> r0 = r5.g     // Catch: java.lang.Throwable -> L98
            int r0 = r0.size()     // Catch: java.lang.Throwable -> L98
            if (r0 != 0) goto L96
            r0 = 0
            r5.f = r0     // Catch: java.lang.Throwable -> L98
            boolean r0 = r5.h     // Catch: java.lang.Throwable -> L98
            if (r0 == 0) goto L91
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r0 = r5.c     // Catch: java.lang.Exception -> L3e java.lang.Throwable -> L98
            r0.appEnterBackground()     // Catch: java.lang.Exception -> L3e java.lang.Throwable -> L98
            r5.a = r2     // Catch: java.lang.Exception -> L3e java.lang.Throwable -> L98
            goto L42
        L3e:
            r0 = move-exception
            r0.printStackTrace()     // Catch: java.lang.Throwable -> L98
        L42:
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r0 = r5.c     // Catch: java.lang.Throwable -> L98
            boolean r0 = r0.isAutoTrackEnabled()     // Catch: java.lang.Throwable -> L98
            if (r0 == 0) goto L7f
            org.json.JSONObject r0 = new org.json.JSONObject     // Catch: java.lang.Throwable -> L98
            r0.<init>()     // Catch: java.lang.Throwable -> L98
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r2 = r5.c     // Catch: java.lang.Throwable -> L98
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK$AutoTrackEventType r3 = cn.thinkingdata.analytics.ThinkingAnalyticsSDK.AutoTrackEventType.APP_END     // Catch: java.lang.Throwable -> L98
            boolean r2 = r2.isAutoTrackEventTypeIgnored(r3)     // Catch: java.lang.Throwable -> L98
            if (r2 != 0) goto L7f
            r2 = 0
            cn.thinkingdata.analytics.utils.p.a(r0, r6)     // Catch: java.lang.Throwable -> L65 java.lang.Exception -> L67
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r6 = r5.c     // Catch: java.lang.Throwable -> L98
            java.lang.String r3 = "ta_app_end"
        L61:
            r6.autoTrack(r3, r0)     // Catch: java.lang.Throwable -> L98
            goto L72
        L65:
            r6 = move-exception
            goto L75
        L67:
            r6 = move-exception
            java.lang.String r3 = "ThinkingAnalytics.ThinkingDataActivityLifecycleCallbacks"
            cn.thinkingdata.core.utils.TDLog.i(r3, r6)     // Catch: java.lang.Throwable -> L65
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r6 = r5.c     // Catch: java.lang.Throwable -> L98
            java.lang.String r3 = "ta_app_end"
            goto L61
        L72:
            r5.h = r2     // Catch: java.lang.Throwable -> L98
            goto L7f
        L75:
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r3 = r5.c     // Catch: java.lang.Throwable -> L98
            java.lang.String r4 = "ta_app_end"
            r3.autoTrack(r4, r0)     // Catch: java.lang.Throwable -> L98
            r5.h = r2     // Catch: java.lang.Throwable -> L98
            throw r6     // Catch: java.lang.Throwable -> L98
        L7f:
            long r2 = android.os.SystemClock.elapsedRealtime()     // Catch: java.lang.Exception -> L8d java.lang.Throwable -> L98
            cn.thinkingdata.analytics.f.d r6 = new cn.thinkingdata.analytics.f.d     // Catch: java.lang.Exception -> L8d java.lang.Throwable -> L98
            java.util.concurrent.TimeUnit r0 = java.util.concurrent.TimeUnit.SECONDS     // Catch: java.lang.Exception -> L8d java.lang.Throwable -> L98
            r6.<init>(r0, r2)     // Catch: java.lang.Exception -> L8d java.lang.Throwable -> L98
            r5.e = r6     // Catch: java.lang.Exception -> L8d java.lang.Throwable -> L98
            goto L91
        L8d:
            r6 = move-exception
            r6.printStackTrace()     // Catch: java.lang.Throwable -> L98
        L91:
            cn.thinkingdata.analytics.ThinkingAnalyticsSDK r6 = r5.c     // Catch: java.lang.Throwable -> L98
            r6.flush()     // Catch: java.lang.Throwable -> L98
        L96:
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L98
            goto L9f
        L98:
            r6 = move-exception
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L98
            throw r6     // Catch: java.lang.Exception -> L9b
        L9b:
            r6 = move-exception
            r6.printStackTrace()
        L9f:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.e.b.onActivityStopped(android.app.Activity):void");
    }
}
