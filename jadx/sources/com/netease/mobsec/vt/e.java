package com.netease.mobsec.vt;

import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class e {
    public static final BlockingQueue<Runnable> b = new LinkedBlockingQueue();
    public static volatile e c;
    public final ExecutorService a = new ThreadPoolExecutor(2, 2, 60, TimeUnit.SECONDS, b, new a(this));

    public class a implements ThreadFactory {
        public a(e eVar) {
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            char[] cArr = {19, 247, 247, 170, 25, 192, 175, 'h', 228, 'p', 171, 127};
            for (int i = 0; i < 12; i++) {
                char c = cArr[i];
                if (c > 255) {
                    cArr[i] = (char) ((c ^ (255 & "ʔ̜͗ʣ˪̻".charAt(i % 6))) & 65535);
                } else {
                    int i2 = ((((((((c << 7) | (c >> 1)) & 255) + i) & 255) ^ i) & 255) + 12) & 255;
                    int i3 = (((((i2 << 7) & 255) ^ ((i2 >> 1) & 255)) & 255) - 244) & 255;
                    cArr[i] = (char) ((((((i3 << 5) & 255) | ((i3 >> 3) & 255)) & 255) ^ "ʔ̜͗ʣ˪̻".charAt(i % 6)) & 255 & 255);
                }
            }
            return new Thread(runnable, new String(cArr));
        }
    }
}
