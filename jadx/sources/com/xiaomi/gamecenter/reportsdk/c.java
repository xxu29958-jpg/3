package com.xiaomi.gamecenter.reportsdk;

import android.os.Process;
import android.util.SparseArray;
import com.xiaomi.gamecenter.reportsdk.b;
import com.xiaomi.greendao.AbstractDao;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c<T, Q extends b<T>> {
    public final String a;
    public final AbstractDao<T, ?> b;
    public final String[] c;
    public final SparseArray<WeakReference<Q>> d = new SparseArray<>();

    public c(AbstractDao<T, ?> abstractDao, String str, String[] strArr) {
        this.b = abstractDao;
        this.a = str;
        this.c = strArr;
    }

    public abstract Q a();

    public Q a(Q q) {
        if (Thread.currentThread() != q.ownerThread) {
            return (Q) b();
        }
        String[] strArr = this.c;
        System.arraycopy(strArr, 0, q.parameters, 0, strArr.length);
        return q;
    }

    public Q b() {
        Q q;
        int iMyTid = Process.myTid();
        if (iMyTid == 0) {
            long id = Thread.currentThread().getId();
            if (id < 0 || id > 2147483647L) {
                throw new RuntimeException("Cannot handle thread ID: " + id);
            }
            iMyTid = (int) id;
        }
        synchronized (this.d) {
            WeakReference<Q> weakReference = this.d.get(iMyTid);
            q = weakReference != null ? weakReference.get() : null;
            if (q == null) {
                c();
                q = (Q) a();
                this.d.put(iMyTid, new WeakReference<>(q));
            } else {
                System.arraycopy(this.c, 0, q.parameters, 0, this.c.length);
            }
        }
        return q;
    }

    public void c() {
        synchronized (this.d) {
            for (int size = this.d.size() - 1; size >= 0; size--) {
                if (this.d.valueAt(size).get() == null) {
                    SparseArray<WeakReference<Q>> sparseArray = this.d;
                    sparseArray.remove(sparseArray.keyAt(size));
                }
            }
        }
    }
}
