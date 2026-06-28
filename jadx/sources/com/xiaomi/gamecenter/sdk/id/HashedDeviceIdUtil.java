package com.xiaomi.gamecenter.sdk.id;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.id.PlainDeviceIdUtil;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class HashedDeviceIdUtil {
    private static final String a = "android_pseudo_";
    private static final String b = "deviceId";
    private static final String c = "hashedDeviceId";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "HashedDeviceIdUtil";
    private final Context e;
    private final PlainDeviceIdUtil.b f;

    public enum DeviceIdPolicy {
        RUNTIME_DEVICE_ID_ONLY,
        CACHED_THEN_RUNTIME_THEN_PSEUDO;

        public static ChangeQuickRedirect changeQuickRedirect;

        public static DeviceIdPolicy valueOf(String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 847, new Class[]{String.class}, DeviceIdPolicy.class);
            return (DeviceIdPolicy) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(DeviceIdPolicy.class, str));
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static DeviceIdPolicy[] valuesCustom() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 846, new Class[0], DeviceIdPolicy[].class);
            return (DeviceIdPolicy[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
        }
    }

    public static class a {
        public static DeviceIdPolicy a = DeviceIdPolicy.RUNTIME_DEVICE_ID_ONLY;
        private static final a c = new a();
        public static ChangeQuickRedirect changeQuickRedirect;
        private DeviceIdPolicy b = a;

        private a() {
        }

        public static a a() {
            return c;
        }

        public void a(DeviceIdPolicy deviceIdPolicy) {
            this.b = deviceIdPolicy;
        }
    }

    public HashedDeviceIdUtil(Context context) {
        this(context, PlainDeviceIdUtil.a());
    }

    public HashedDeviceIdUtil(Context context, PlainDeviceIdUtil.b bVar) {
        if (bVar == null) {
            throw new IllegalArgumentException("plainDeviceIdFetcher == null");
        }
        this.e = context == null ? null : context.getApplicationContext();
        this.f = bVar;
    }

    public boolean a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 835, new Class[0], Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : a(h());
    }

    boolean a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 841, new Class[]{String.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : !TextUtils.isEmpty(str);
    }

    DeviceIdPolicy b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 836, new Class[0], DeviceIdPolicy.class);
        return patchProxyResultProxy.isSupported ? (DeviceIdPolicy) patchProxyResultProxy.result : a.a().b;
    }

    public void b(String str) {
        SharedPreferences sharedPreferencesI;
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 844, new Class[]{String.class}, Void.TYPE).isSupported || (sharedPreferencesI = i()) == null) {
            return;
        }
        sharedPreferencesI.edit().putString(c, str).commit();
    }

    public String c() throws IllegalDeviceException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 837, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        String strD = d();
        if (strD != null) {
            return strD;
        }
        throw new IllegalDeviceException("null device id");
    }

    public String d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 838, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        DeviceIdPolicy deviceIdPolicyB = b();
        if (deviceIdPolicyB == DeviceIdPolicy.RUNTIME_DEVICE_ID_ONLY) {
            return e();
        }
        if (deviceIdPolicyB != DeviceIdPolicy.CACHED_THEN_RUNTIME_THEN_PSEUDO) {
            throw new IllegalStateException("unknown policy " + deviceIdPolicyB);
        }
        String strH = h();
        if (a(strH)) {
            return strH;
        }
        String strE = e();
        if (strE != null) {
            b(strE);
            return strE;
        }
        String strG = g();
        b(strG);
        return strG;
    }

    String e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 839, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            String strF = f();
            if (a(strF)) {
                return DeviceIdHasher.a(strF);
            }
            return null;
        } catch (SecurityException unused) {
            return null;
        }
    }

    String f() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 840, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : this.f.a(this.e);
    }

    String g() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 842, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : String.format("%s%s", a, UUID.randomUUID().toString());
    }

    public String h() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 843, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        SharedPreferences sharedPreferencesI = i();
        if (sharedPreferencesI == null) {
            return null;
        }
        return sharedPreferencesI.getString(c, null);
    }

    SharedPreferences i() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 845, new Class[0], SharedPreferences.class);
        if (patchProxyResultProxy.isSupported) {
            return (SharedPreferences) patchProxyResultProxy.result;
        }
        Context context = this.e;
        if (context == null) {
            return null;
        }
        return context.getSharedPreferences(b, 0);
    }
}
