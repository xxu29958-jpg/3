package com.bantuxiaomi.ex;

import android.content.Context;
import android.os.Process;
import android.util.Log;
import com.bantuxiaomi.utility.h;
import java.lang.Thread;

/* JADX INFO: compiled from: ExHandler.java */
/* JADX INFO: loaded from: classes.dex */
public class b implements Thread.UncaughtExceptionHandler {
    private static final String a = "BaseLib ExH";
    private static volatile b b;
    private static Context c = null;
    private Thread.UncaughtExceptionHandler d;

    private b() {
    }

    public static b a(Context context) {
        if (b == null) {
            synchronized (b.class) {
                if (context == null) {
                    Log.e(a, "ExHandler getInstance context is null");
                    return null;
                }
                if (b == null) {
                    b = new b();
                    c = context;
                    h.a(a, "ExHandler getInstance mContext = " + c);
                }
            }
        }
        return b;
    }

    public final void a() {
        if (c == null) {
            Log.e(a, "ExHandler init context is null");
        } else {
            this.d = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(this);
        }
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public void uncaughtException(Thread thread, Throwable ex) {
        h.a(a, "ExHandler uncaughtException");
        if (c == null) {
            Log.e(a, "ExHandler uncaughtException context is null");
            return;
        }
        ExCollector.reportError(ex, ExNode.UNCERTAIN);
        ExUtils.printThrowableInfo(ex);
        if (this.d != null) {
            h.a(a, "ExHandler uncaughtException...if");
            this.d.uncaughtException(thread, ex);
        } else {
            h.a(a, "ExHandler uncaughtException...else");
            Process.killProcess(Process.myPid());
        }
    }
}
