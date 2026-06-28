package com.xiaomi.gamecenter.sdk.jar.watcher;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.os.Process;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.thread.GlobalMainHandler;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class SDKActivityLifeCycleManager implements Application.ActivityLifecycleCallbacks {
    private static final SDKActivityLifeCycleManager c = new SDKActivityLifeCycleManager();
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "ActivityLifeCycle";
    protected String a;
    private Application e;
    private String f;
    private Activity g;
    private int i;
    private List<a> h = new ArrayList();
    public ArrayList<Activity> b = new ArrayList<>();

    public static SDKActivityLifeCycleManager a() {
        return c;
    }

    public void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 858, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Application application = (Application) context.getApplicationContext();
        this.e = application;
        application.registerActivityLifecycleCallbacks(this);
    }

    public void a(a aVar) {
        if (PatchProxy.proxy(new Object[]{aVar}, this, changeQuickRedirect, false, 859, new Class[]{a.class}, Void.TYPE).isSupported) {
            return;
        }
        this.h.add(aVar);
        this.f = this.e.getPackageName();
    }

    public Activity b() {
        return this.g;
    }

    public void b(a aVar) {
        if (PatchProxy.proxy(new Object[]{aVar}, this, changeQuickRedirect, false, 860, new Class[]{a.class}, Void.TYPE).isSupported || aVar == null) {
            return;
        }
        this.h.remove(aVar);
    }

    public boolean c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 861, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        ArrayList<Activity> arrayList = this.b;
        return arrayList == null || arrayList.isEmpty();
    }

    public void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 869, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        if (!this.b.isEmpty()) {
            Iterator<Activity> it = this.b.iterator();
            while (it.hasNext()) {
                it.next().finish();
            }
        }
        this.b.clear();
        Process.killProcess(Process.myPid());
    }

    public boolean e() {
        return this.a != null;
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{activity, bundle}, this, changeQuickRedirect, false, 862, new Class[]{Activity.class, Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        this.b.add(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 868, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        this.b.remove(activity);
        Log.d(d, "onActivityDestroyed: " + activity.getClass().getSimpleName());
        if (this.b.isEmpty()) {
            Logger.d(d, "onActivityDestroyed and activityList is Empty");
            if (this.h.isEmpty()) {
                return;
            }
            GlobalMainHandler.a().postDelayed(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.jar.watcher.SDKActivityLifeCycleManager.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 870, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    Logger.d(SDKActivityLifeCycleManager.d, "onActivityDestroyed: double check activityList:" + SDKActivityLifeCycleManager.this.b);
                    if (SDKActivityLifeCycleManager.this.b.isEmpty()) {
                        Iterator it = SDKActivityLifeCycleManager.this.h.iterator();
                        while (it.hasNext()) {
                            ((a) it.next()).a();
                        }
                    }
                }
            }, 2000L);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 865, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        this.g = null;
        if (activity.getLocalClassName().contains("MiAntiAlertActivity") || this.h.isEmpty()) {
            return;
        }
        Iterator<a> it = this.h.iterator();
        while (it.hasNext()) {
            it.next().b(activity);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 864, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        this.g = activity;
        if (activity.getLocalClassName().contains("MiAntiAlertActivity") || this.h.isEmpty()) {
            return;
        }
        Iterator<a> it = this.h.iterator();
        while (it.hasNext()) {
            it.next().a(activity);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{activity, bundle}, this, changeQuickRedirect, false, 867, new Class[]{Activity.class, Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        Log.d(d, "onActivitySaveInstanceState: " + activity.getClass().getSimpleName());
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 863, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        Log.d(d, "onActivityStarted: " + activity.getClass().getSimpleName());
        if (activity.getLocalClassName().contains("MiAntiAlertActivity")) {
            return;
        }
        this.i++;
        Log.d(d, activity.getClass().getSimpleName() + "  Resumed: " + this.i);
        if (this.i == 1) {
            this.a = this.f;
            if (this.h.isEmpty()) {
                return;
            }
            Iterator<a> it = this.h.iterator();
            while (it.hasNext()) {
                it.next().a(this.a);
            }
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 866, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        Log.d(d, "onActivityStopped: " + activity.getClass().getSimpleName());
        if (activity.getLocalClassName().contains("MiAntiAlertActivity")) {
            return;
        }
        this.i--;
        Log.d(d, activity.getClass().getSimpleName() + " Stopped: " + this.i);
        if (this.i == 0) {
            String str = this.a;
            this.a = null;
            if (this.h.isEmpty()) {
                return;
            }
            Iterator<a> it = this.h.iterator();
            while (it.hasNext()) {
                it.next().b(str);
            }
        }
    }
}
