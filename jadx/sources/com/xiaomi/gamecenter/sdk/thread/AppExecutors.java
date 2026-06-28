package com.xiaomi.gamecenter.sdk.thread;

import android.os.Handler;
import android.os.Looper;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes3.dex */
public class AppExecutors {
    public static ChangeQuickRedirect changeQuickRedirect;
    private static AppExecutors e;
    private final Executor a;
    private final ExecutorService b;
    private final Executor c;
    private final Executor d;

    public static class MainExecutor implements Executor {
        public static ChangeQuickRedirect changeQuickRedirect;
        private Handler a = new Handler(Looper.getMainLooper());

        @Override // java.util.concurrent.Executor
        public void execute(Runnable runnable) {
            if (PatchProxy.proxy(new Object[]{runnable}, this, changeQuickRedirect, false, 1117, new Class[]{Runnable.class}, Void.TYPE).isSupported) {
                return;
            }
            this.a.post(runnable);
        }
    }

    public AppExecutors() {
        this(Executors.newSingleThreadExecutor(), Executors.newFixedThreadPool(3), new MainExecutor(), Executors.newCachedThreadPool());
    }

    public AppExecutors(ExecutorService executorService, ExecutorService executorService2, Executor executor, Executor executor2) {
        this.a = executorService;
        this.b = executorService2;
        this.c = executor;
        this.d = executor2;
    }

    public static AppExecutors a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1115, new Class[0], AppExecutors.class);
        if (patchProxyResultProxy.isSupported) {
            return (AppExecutors) patchProxyResultProxy.result;
        }
        if (e == null) {
            synchronized (AppExecutors.class) {
                if (e == null) {
                    e = new AppExecutors();
                }
            }
        }
        return e;
    }

    public Executor b() {
        return this.a;
    }

    public ExecutorService c() {
        return this.b;
    }

    public Executor d() {
        return this.c;
    }

    public Executor e() {
        return this.d;
    }

    public boolean f() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1116, new Class[0], Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : Looper.getMainLooper() == Looper.myLooper();
    }
}
