package com.xiaomi.gamecenter.sdk.log;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class LogConfig {
    static Context a;
    static String b;
    static String c;
    public static ChangeQuickRedirect changeQuickRedirect;
    static Long d = 0L;
    static String e;
    static String f;

    public static class Builder {
        private static Builder a = new Builder();
        public static ChangeQuickRedirect changeQuickRedirect;

        public static Builder a(Context context) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 893, new Class[]{Context.class}, Builder.class);
            if (patchProxyResultProxy.isSupported) {
                return (Builder) patchProxyResultProxy.result;
            }
            LogConfig.a = context.getApplicationContext();
            try {
                LogConfig.f = context.getPackageName();
            } catch (Exception unused) {
            }
            return a;
        }

        public Builder a(Long l) {
            LogConfig.d = l;
            return a;
        }

        public Builder a(String str) {
            LogConfig.b = str;
            return a;
        }

        public Builder b(String str) {
            LogConfig.c = str;
            return a;
        }

        public Builder c(String str) {
            LogConfig.e = str;
            return a;
        }
    }

    public static Context a() {
        return a;
    }

    public static void a(Long l) {
        d = l;
    }

    public static String b() {
        return b;
    }

    public static String c() {
        return c;
    }

    public static Long d() {
        return d;
    }

    public static String e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 892, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : TextUtils.isEmpty(e) ? "MI_SDK_JAR" : e;
    }

    public static String f() {
        return f;
    }
}
