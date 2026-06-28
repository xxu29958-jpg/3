package com.bantuxiaomi.utility;

import android.annotation.SuppressLint;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: ThreadPool.java */
/* JADX INFO: loaded from: classes.dex */
public class j {
    private static volatile j a = null;
    private static final int b = 5;
    private static final int c = 8;
    private static final int d = 0;
    private ThreadPoolExecutor e;

    @SuppressLint({"NewApi"})
    private j() {
        this.e = null;
        if (this.e == null) {
            BlockingQueue<Runnable> workQueue = new LinkedBlockingDeque<>();
            this.e = new ThreadPoolExecutor(5, 8, 0L, TimeUnit.SECONDS, workQueue);
        }
    }

    public static j a() {
        if (a == null) {
            synchronized (j.class) {
                if (a == null) {
                    a = new j();
                }
            }
        }
        return a;
    }

    public final void a(Runnable command) {
        this.e.execute(command);
    }

    private void b() {
        this.e.shutdown();
    }
}
