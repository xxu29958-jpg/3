package com.xiaomi.onetrack;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.xiaomi.gamecenter.reportsdk.ReportOrigin;
import com.xiaomi.gamecenter.sdk.ui.BaseMiActivity;
import com.xiaomi.onetrack.api.ar;
import com.xiaomi.onetrack.c.j;
import com.xiaomi.onetrack.f.a;
import com.xiaomi.onetrack.util.aa;
import com.xiaomi.onetrack.util.i;
import com.xiaomi.onetrack.util.q;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class OneTrack {
    private static final String a = "OneTrack";
    private static boolean b;
    private static volatile int c;
    private static volatile boolean d;
    private static boolean e;
    private static boolean f;
    private static HttpRequestProperty h;
    private ar g;

    public interface ICommonPropertyProvider {
        Map<String, Object> getDynamicProperty(String str);
    }

    public interface IEventHook {
        boolean isCustomDauEvent(String str);

        boolean isRecommendEvent(String str);
    }

    public enum HttpRequestProperty {
        KEEP_ALIVE("keep-alive"),
        CLOSE("close");

        private String a;

        HttpRequestProperty(String str) {
            this.a = str;
        }

        public String getType() {
            return this.a;
        }
    }

    public enum Mode {
        APP(BaseMiActivity.a),
        PLUGIN("plugin"),
        SDK("sdk");

        private String a;

        Mode(String str) {
            this.a = str;
        }

        public String getType() {
            return this.a;
        }
    }

    public enum UserIdType {
        XIAOMI("xiaomi"),
        PHONE_NUMBER("phone_number"),
        WEIXIN("weixin"),
        WEIBO("weibo"),
        QQ("qq"),
        OTHER(ReportOrigin.ORIGIN_OTHER);

        private String a;

        UserIdType(String str) {
            this.a = str;
        }

        public String getUserIdType() {
            return this.a;
        }
    }

    public enum NetType {
        NOT_CONNECTED("NONE"),
        MOBILE_2G("2G"),
        MOBILE_3G("3G"),
        MOBILE_4G("4G"),
        MOBILE_5G("5G"),
        WIFI("WIFI"),
        ETHERNET("ETHERNET"),
        UNKNOWN("UNKNOWN"),
        CONNECTED("CONNECTED");

        private String a;

        NetType(String str) {
            this.a = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.a;
        }
    }

    private OneTrack(Context context, Configuration configuration) {
        a.a(context.getApplicationContext());
        this.g = new ar(context, configuration);
        setEventHook(new DefaultEventHook());
    }

    public static OneTrack createInstance(Context context, Configuration configuration) {
        return new OneTrack(context, configuration);
    }

    public static void setDebugMode(boolean z) {
        q.a(z);
    }

    public static void setDisable(boolean z) {
        b = z;
    }

    public static boolean isDisable() {
        return b;
    }

    public static void setUseSystemNetTrafficOnly() {
        e = true;
    }

    public static boolean isUseSystemNetTrafficOnly() {
        return e;
    }

    public static void setTestMode(boolean z) {
        q.b(z);
    }

    public static void registerCrashHook(Context context) {
        CrashAnalysis.a(context);
    }

    public static void setAccessNetworkEnable(Context context, final boolean z) {
        a(context);
        i.a(new Runnable() { // from class: com.xiaomi.onetrack.OneTrack.1
            @Override // java.lang.Runnable
            public void run() {
                j.a(z);
                j.b(z);
            }
        });
    }

    public static void setRestrictGetNetworkInfo(boolean z) {
        f = z;
    }

    public static boolean isRestrictGetNetworkInfo() {
        return f;
    }

    public static void setHttpReqPropConnection(HttpRequestProperty httpRequestProperty) {
        h = httpRequestProperty;
    }

    public static HttpRequestProperty getHttpReqPropConnection() {
        return h;
    }

    public static String sdkVersion() {
        return BuildConfig.SDK_VERSION;
    }

    private static void a(Context context) {
        if (context == null) {
            throw new IllegalStateException("context is null!");
        }
        a.a(context.getApplicationContext());
    }

    public void track(String str, Map<String, Object> map) {
        this.g.a(str, map);
    }

    public void trackEventFromH5(String str) {
        this.g.a(str);
    }

    public void track(String str, List<String> list, Map<String, Object> map) {
        HashMap map2 = new HashMap();
        if (map != null) {
            map2.putAll(map);
        }
        map2.put("exp_id", OneTrack$$ExternalSyntheticBackport0.m(aa.b, list));
        this.g.a(str, (Map<String, Object>) map2);
    }

    public void adTrack(String str, Map<String, Object> map) {
        this.g.a(str, map, (List<String>) null);
    }

    public void adTrack(String str, Map<String, Object> map, List<String> list) {
        this.g.a(str, map, list);
    }

    public void trackPluginEvent(String str, String str2, Map<String, Object> map) {
        this.g.a(str, str2, map);
    }

    public void login(String str, UserIdType userIdType, Map<String, Object> map, boolean z) {
        this.g.a(str, userIdType, map, z);
    }

    public void login(String str, UserIdType userIdType, Map<String, Object> map) {
        login(str, userIdType, map, false);
    }

    public void logout() {
        logout(null, false);
    }

    public void logout(Map<String, Object> map, boolean z) {
        this.g.a(map, z);
    }

    public void setCommonProperty(Map<String, Object> map) {
        this.g.c(map);
    }

    public void clearCommonProperty() {
        this.g.c();
    }

    public void removeCommonProperty(String str) {
        this.g.b(str);
    }

    public void setDynamicCommonProperty(ICommonPropertyProvider iCommonPropertyProvider) {
        this.g.a(iCommonPropertyProvider);
    }

    public void setUserProfile(Map<String, Object> map) {
        this.g.a(map);
    }

    public void setUserProfile(String str, Object obj) {
        this.g.a(str, obj);
    }

    public void userProfileIncrement(Map<String, ? extends Number> map) {
        this.g.b(map);
    }

    public void userProfileIncrement(String str, Number number) {
        this.g.a(str, number);
    }

    public void setInstanceId(String str) {
        this.g.d(str);
    }

    public String getInstanceId() throws OnMainThreadException {
        return this.g.e();
    }

    public String getOAID(Context context) throws OnMainThreadException {
        return this.g.c(context);
    }

    public String getAndroidId(Context context) throws OnMainThreadException {
        return this.g.d(context);
    }

    public void refreshGetOaidTime() {
        this.g.f();
    }

    public boolean hasMemoryOaid() {
        return this.g.g();
    }

    public void trackServiceQualityEvent(ServiceQualityEvent serviceQualityEvent) {
        this.g.a(serviceQualityEvent);
    }

    public void setEventHook(IEventHook iEventHook) {
        this.g.a(iEventHook);
    }

    public void setCustomPrivacyPolicyAccepted(boolean z) {
        this.g.b(z);
    }

    public void setBasicModeEnable(boolean z) {
        this.g.c(z);
    }

    public static void setGlobalBasicModeEnable(boolean z) {
        if (z) {
            c = 2;
        } else {
            c = 1;
        }
    }

    public static int getGlobalBasicModeEnable() {
        return c;
    }

    public void setCloseOaidDependMsaSDK(boolean z) {
        this.g.d(z);
    }

    public String appActiveBroadcast(Intent intent) throws OnMainThreadException {
        return this.g.a(intent);
    }

    public static void setForceDeviceProvisioned() {
        d = true;
    }

    public static boolean getForceDeviceProvisioned() {
        return d;
    }

    public void setRegion(String str) {
        if (!TextUtils.equals(a.e(), "com.xiaomi.smarthome")) {
            q.c(a, "only smarthome call this method! ");
        } else {
            this.g.c(str);
        }
    }

    public void trackException(String str, String str2, String str3, String str4, String str5, long j) {
        this.g.a(str, str2, str3, str4, str5, j, null, true);
    }
}
