package cn.thinkingdata.analytics.g;

import android.content.SharedPreferences;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
abstract class i<T> {
    protected T a;
    final String b;
    private final Future<SharedPreferences> c;

    i(Future<SharedPreferences> future, String str) {
        this.c = future;
        this.b = str;
    }

    private SharedPreferences.Editor c() {
        SharedPreferences sharedPreferences;
        try {
            sharedPreferences = this.c.get();
        } catch (InterruptedException e) {
            e.printStackTrace();
            sharedPreferences = null;
        } catch (ExecutionException e2) {
            e2.printStackTrace();
            sharedPreferences = null;
        }
        if (sharedPreferences != null) {
            return sharedPreferences.edit();
        }
        return null;
    }

    T a() {
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void a(SharedPreferences.Editor editor, T t) {
        editor.putString(this.b, (String) t);
        editor.apply();
    }

    void a(SharedPreferences sharedPreferences) {
        T t = (T) sharedPreferences.getString(this.b, null);
        if (t == null) {
            a(a());
        } else {
            this.a = t;
        }
    }

    public void a(T t) {
        this.a = t;
        synchronized (this.c) {
            SharedPreferences.Editor editorC = c();
            if (editorC != null) {
                a(editorC, this.a);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x001e A[Catch: all -> 0x0010, TryCatch #0 {, blocks: (B:6:0x0007, B:16:0x001e, B:17:0x0021, B:11:0x0013, B:13:0x0018), top: B:23:0x0007, inners: #1, #2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public T b() {
        /*
            r2 = this;
            T r0 = r2.a
            if (r0 != 0) goto L25
            java.util.concurrent.Future<android.content.SharedPreferences> r0 = r2.c
            monitor-enter(r0)
            java.util.concurrent.Future<android.content.SharedPreferences> r1 = r2.c     // Catch: java.lang.Throwable -> L10 java.util.concurrent.ExecutionException -> L12 java.lang.InterruptedException -> L17
            java.lang.Object r1 = r1.get()     // Catch: java.lang.Throwable -> L10 java.util.concurrent.ExecutionException -> L12 java.lang.InterruptedException -> L17
            android.content.SharedPreferences r1 = (android.content.SharedPreferences) r1     // Catch: java.lang.Throwable -> L10 java.util.concurrent.ExecutionException -> L12 java.lang.InterruptedException -> L17
            goto L1c
        L10:
            r1 = move-exception
            goto L23
        L12:
            r1 = move-exception
            r1.printStackTrace()     // Catch: java.lang.Throwable -> L10
            goto L1b
        L17:
            r1 = move-exception
            r1.printStackTrace()     // Catch: java.lang.Throwable -> L10
        L1b:
            r1 = 0
        L1c:
            if (r1 == 0) goto L21
            r2.a(r1)     // Catch: java.lang.Throwable -> L10
        L21:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L10
            goto L25
        L23:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L10
            throw r1
        L25:
            T r0 = r2.a
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.g.i.b():java.lang.Object");
    }
}
