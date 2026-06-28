package com.xiaomi.gamecenter.sdk.utils;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.SDKConnection;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.onetrack.util.aa;

/* JADX INFO: loaded from: classes3.dex */
public class e {
    private static final String b = "MiForegroundListenerManager";
    public static ChangeQuickRedirect changeQuickRedirect;
    private Application a;
    private Application.ActivityLifecycleCallbacks c;

    public static class a {
        private static final e a = new e();
        public static ChangeQuickRedirect changeQuickRedirect;

        private a() {
        }
    }

    private e() {
        this.c = new Application.ActivityLifecycleCallbacks() { // from class: com.xiaomi.gamecenter.sdk.utils.e.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityCreated(Activity activity, Bundle bundle) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityDestroyed(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPaused(Activity activity) {
                if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 1884, new Class[]{Activity.class}, Void.TYPE).isSupported) {
                    return;
                }
                e.a(e.this, activity.getPackageName(), activity.getClass().getName(), false);
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityResumed(Activity activity) {
                if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 1883, new Class[]{Activity.class}, Void.TYPE).isSupported) {
                    return;
                }
                e.a(e.this, activity.getPackageName(), activity.getClass().getName(), true);
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStarted(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStopped(Activity activity) {
            }
        };
    }

    public static final e a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1879, new Class[0], e.class);
        return patchProxyResultProxy.isSupported ? (e) patchProxyResultProxy.result : a.a;
    }

    static /* synthetic */ void a(e eVar, String str, String str2, boolean z) {
        if (PatchProxy.proxy(new Object[]{eVar, str, str2, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 1882, new Class[]{e.class, String.class, String.class, Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        eVar.a(str, str2, z);
    }

    private void a(final String str, final String str2, final boolean z) {
        if (PatchProxy.proxy(new Object[]{str, str2, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1881, new Class[]{String.class, String.class, Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.e.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                boolean z2 = false;
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1885, new Class[0], Void.TYPE).isSupported || TextUtils.isEmpty(Client.g)) {
                    return;
                }
                try {
                    if (HyUtils.e(e.this.a)) {
                        if (MiCommplatform.getInstance().getMiAppInfo() != null && MiCommplatform.getInstance().getMiAppInfo().getAccount() != null) {
                            z2 = true;
                        }
                        Log.i(e.b, "foregroundChange " + str + ",=" + str2 + aa.b + z + aa.b + z2);
                        SDKConnection.b(true).foregroundChange(str, str2, z, z2);
                    }
                } catch (Throwable unused) {
                }
            }
        });
    }

    public void a(Context context) {
        if (!PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1880, new Class[]{Context.class}, Void.TYPE).isSupported && this.a == null) {
            Application application = (Application) context.getApplicationContext();
            this.a = application;
            application.registerActivityLifecycleCallbacks(this.c);
        }
    }
}
