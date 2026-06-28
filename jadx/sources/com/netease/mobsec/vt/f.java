package com.netease.mobsec.vt;

import java.util.concurrent.ArrayBlockingQueue;

/* JADX INFO: loaded from: classes.dex */
public class f {
    public static volatile f b;
    public final ArrayBlockingQueue<c> a = new ArrayBlockingQueue<>(1000);

    public static f a() {
        if (b == null) {
            synchronized (e.class) {
                if (b == null) {
                    b = new f();
                }
            }
        }
        return b;
    }
}
