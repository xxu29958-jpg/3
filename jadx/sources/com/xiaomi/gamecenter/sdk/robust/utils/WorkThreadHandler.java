package com.xiaomi.gamecenter.sdk.robust.utils;

import android.os.Handler;
import android.os.HandlerThread;

/* JADX INFO: loaded from: classes3.dex */
public class WorkThreadHandler {
    private static Handler mHandler;
    private static HandlerThread mThread;
    private static WorkThreadHandler sInstance;

    private WorkThreadHandler() {
    }

    public static WorkThreadHandler getInstance() {
        if (sInstance == null) {
            synchronized (WorkThreadHandler.class) {
                if (sInstance == null) {
                    if (mThread == null) {
                        mThread = new HandlerThread("backgroundtask");
                    }
                    mThread.start();
                    mHandler = new Handler(mThread.getLooper());
                    sInstance = new WorkThreadHandler();
                }
            }
        }
        return sInstance;
    }

    public void post(Runnable runnable) {
        Handler handler = mHandler;
        if (handler != null) {
            handler.post(runnable);
        }
    }
}
