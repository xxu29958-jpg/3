package cn.thinkingdata.analytics.i;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static a b;
    private final ExecutorService a;

    /* JADX INFO: renamed from: cn.thinkingdata.analytics.i.a$a, reason: collision with other inner class name */
    class ThreadFactoryC0013a implements ThreadFactory {
        ThreadFactoryC0013a(a aVar) {
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            return new Thread(runnable, "TD.TaskExecuteThread");
        }
    }

    private a() {
        new LinkedBlockingQueue();
        this.a = new ThreadPoolExecutor(1, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(), new ThreadFactoryC0013a(this));
    }

    public static synchronized a a() {
        try {
        } catch (Exception e) {
            e.printStackTrace();
        }
        if (b == null) {
            b = new a();
        }
        return b;
    }

    public void a(Runnable runnable) {
        try {
            this.a.execute(runnable);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
