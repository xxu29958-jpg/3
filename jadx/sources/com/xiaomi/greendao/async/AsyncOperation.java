package com.xiaomi.greendao.async;

import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.DaoException;

/* JADX INFO: loaded from: classes3.dex */
public class AsyncOperation {
    public static final int a = 1;
    public static final int b = 2;
    public static final int c = 4;
    public final OperationType d;
    public final AbstractDao<Object, Object> e;
    public final SQLiteDatabase f;
    public final Object g;
    public final int h;
    public volatile long i;
    public volatile long j;
    public volatile boolean k;
    public volatile Throwable l;
    public final Exception m;
    public volatile Object n;
    public volatile int o;
    public int p;

    public enum OperationType {
        Insert,
        InsertInTxIterable,
        InsertInTxArray,
        InsertOrReplace,
        InsertOrReplaceInTxIterable,
        InsertOrReplaceInTxArray,
        Update,
        UpdateInTxIterable,
        UpdateInTxArray,
        Delete,
        DeleteInTxIterable,
        DeleteInTxArray,
        DeleteByKey,
        DeleteAll,
        TransactionRunnable,
        TransactionCallable,
        QueryList,
        QueryUnique,
        Load,
        LoadAll,
        Count,
        Refresh
    }

    public AsyncOperation(OperationType operationType, AbstractDao<?, ?> abstractDao, SQLiteDatabase sQLiteDatabase, Object obj, int i) {
        this.d = operationType;
        this.h = i;
        this.e = abstractDao;
        this.f = sQLiteDatabase;
        this.g = obj;
        this.m = (i & 4) != 0 ? new Exception("AsyncOperation was created here") : null;
    }

    public Throwable a() {
        return this.l;
    }

    public void a(Throwable th) {
        this.l = th;
    }

    public synchronized boolean a(int i) {
        if (!this.k) {
            try {
                wait(i);
            } catch (InterruptedException e) {
                throw new DaoException("Interrupted while waiting for operation to complete", e);
            }
        }
        return this.k;
    }

    public boolean a(AsyncOperation asyncOperation) {
        return asyncOperation != null && e() && asyncOperation.e() && f() == asyncOperation.f();
    }

    public OperationType b() {
        return this.d;
    }

    public Object c() {
        return this.g;
    }

    public synchronized Object d() {
        if (!this.k) {
            l();
        }
        if (this.l != null) {
            throw new AsyncDaoException(this, this.l);
        }
        return this.n;
    }

    public boolean e() {
        return (this.h & 1) != 0;
    }

    public SQLiteDatabase f() {
        SQLiteDatabase sQLiteDatabase = this.f;
        return sQLiteDatabase != null ? sQLiteDatabase : this.e.getDatabase();
    }

    public long g() {
        return this.i;
    }

    public long h() {
        return this.j;
    }

    public long i() {
        if (this.j != 0) {
            return this.j - this.i;
        }
        throw new DaoException("This operation did not yet complete");
    }

    public boolean j() {
        return this.l != null;
    }

    public boolean k() {
        return this.k;
    }

    public synchronized Object l() {
        while (!this.k) {
            try {
                wait();
            } catch (InterruptedException e) {
                throw new DaoException("Interrupted while waiting for operation to complete", e);
            }
        }
        return this.n;
    }

    public synchronized void m() {
        this.k = true;
        notifyAll();
    }

    public boolean n() {
        return this.k && this.l == null;
    }

    public int o() {
        return this.o;
    }

    public int p() {
        return this.p;
    }

    public void q() {
        this.i = 0L;
        this.j = 0L;
        this.k = false;
        this.l = null;
        this.n = null;
        this.o = 0;
    }

    public Exception r() {
        return this.m;
    }
}
