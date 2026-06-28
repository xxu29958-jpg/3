package com.xiaomi.gamecenter.reportsdk;

import android.database.sqlite.SQLiteDatabase;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.xiaomi.greendao.DaoException;
import com.xiaomi.greendao.DaoLog;
import com.xiaomi.greendao.async.AsyncOperation;
import com.xiaomi.greendao.query.Query;
import java.util.ArrayList;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public class a implements Handler.Callback, Runnable {
    public static ExecutorService k = Executors.newCachedThreadPool();
    public volatile boolean b;
    public volatile com.xiaomi.greendao.async.a d;
    public volatile com.xiaomi.greendao.async.a e;
    public int g;
    public int h;
    public Handler i;
    public int j;
    public final BlockingQueue<AsyncOperation> a = new LinkedBlockingQueue();
    public volatile int c = 50;
    public volatile int f = 50;

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.reportsdk.a$a, reason: collision with other inner class name */
    public static /* synthetic */ class C0063a {
        public static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[AsyncOperation.OperationType.values().length];
            a = iArr;
            try {
                iArr[AsyncOperation.OperationType.Delete.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[AsyncOperation.OperationType.DeleteInTxIterable.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[AsyncOperation.OperationType.DeleteInTxArray.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                a[AsyncOperation.OperationType.Insert.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                a[AsyncOperation.OperationType.InsertInTxIterable.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                a[AsyncOperation.OperationType.InsertInTxArray.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                a[AsyncOperation.OperationType.InsertOrReplace.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                a[AsyncOperation.OperationType.InsertOrReplaceInTxIterable.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                a[AsyncOperation.OperationType.InsertOrReplaceInTxArray.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                a[AsyncOperation.OperationType.Update.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                a[AsyncOperation.OperationType.UpdateInTxIterable.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                a[AsyncOperation.OperationType.UpdateInTxArray.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                a[AsyncOperation.OperationType.TransactionRunnable.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                a[AsyncOperation.OperationType.TransactionCallable.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                a[AsyncOperation.OperationType.QueryList.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                a[AsyncOperation.OperationType.QueryUnique.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                a[AsyncOperation.OperationType.DeleteByKey.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                a[AsyncOperation.OperationType.DeleteAll.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                a[AsyncOperation.OperationType.Load.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                a[AsyncOperation.OperationType.LoadAll.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                a[AsyncOperation.OperationType.Count.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                a[AsyncOperation.OperationType.Refresh.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
        }
    }

    public com.xiaomi.greendao.async.a a() {
        return this.d;
    }

    public void a(int i) {
        this.c = i;
    }

    public void a(AsyncOperation asyncOperation) {
        synchronized (this) {
            int i = this.j + 1;
            this.j = i;
            asyncOperation.p = i;
            this.a.add(asyncOperation);
            this.g++;
            if (!this.b) {
                this.b = true;
                k.execute(this);
            }
        }
    }

    public final void a(AsyncOperation asyncOperation, AsyncOperation asyncOperation2) {
        boolean z;
        ArrayList<AsyncOperation> arrayList = new ArrayList();
        arrayList.add(asyncOperation);
        arrayList.add(asyncOperation2);
        SQLiteDatabase sQLiteDatabaseF = asyncOperation.f();
        sQLiteDatabaseF.beginTransaction();
        boolean z2 = false;
        for (int i = 0; i < arrayList.size(); i++) {
            try {
                AsyncOperation asyncOperation3 = (AsyncOperation) arrayList.get(i);
                b(asyncOperation3);
                if (asyncOperation3.j()) {
                    break;
                }
                z = true;
                if (i == arrayList.size() - 1) {
                    AsyncOperation asyncOperationPeek = this.a.peek();
                    if (i >= this.c || !asyncOperation3.a(asyncOperationPeek)) {
                        sQLiteDatabaseF.setTransactionSuccessful();
                        break;
                    }
                    AsyncOperation asyncOperationRemove = this.a.remove();
                    if (asyncOperationRemove != asyncOperationPeek) {
                        throw new DaoException("Internal error: peeked op did not match removed op");
                    }
                    arrayList.add(asyncOperationRemove);
                }
            } catch (Throwable th) {
                try {
                    sQLiteDatabaseF.endTransaction();
                } catch (RuntimeException e) {
                    DaoLog.c("Async transaction could not be ended, success so far was: false", e);
                }
                throw th;
            }
        }
        z = false;
        try {
            sQLiteDatabaseF.endTransaction();
            z2 = z;
        } catch (RuntimeException e2) {
            DaoLog.c("Async transaction could not be ended, success so far was: " + z, e2);
        }
        if (z2) {
            int size = arrayList.size();
            for (AsyncOperation asyncOperation4 : arrayList) {
                asyncOperation4.o = size;
                f(asyncOperation4);
            }
            return;
        }
        DaoLog.c("Reverted merged transaction because one of the operations failed. Executing operations one by one instead...");
        for (AsyncOperation asyncOperation5 : arrayList) {
            asyncOperation5.q();
            c(asyncOperation5);
        }
    }

    public void a(com.xiaomi.greendao.async.a aVar) {
        this.d = aVar;
    }

    public com.xiaomi.greendao.async.a b() {
        return this.e;
    }

    public void b(int i) {
        this.f = i;
    }

    public final void b(AsyncOperation asyncOperation) {
        Object objB;
        asyncOperation.i = System.currentTimeMillis();
        try {
        } catch (Throwable th) {
            asyncOperation.l = th;
        }
        switch (C0063a.a[asyncOperation.d.ordinal()]) {
            case 1:
                asyncOperation.e.delete(asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 2:
                asyncOperation.e.deleteInTx((Iterable<Object>) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 3:
                asyncOperation.e.deleteInTx((Object[]) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 4:
                asyncOperation.e.insert(asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 5:
                asyncOperation.e.insertInTx((Iterable<Object>) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 6:
                asyncOperation.e.insertInTx((Object[]) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 7:
                asyncOperation.e.insertOrReplace(asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 8:
                asyncOperation.e.insertOrReplaceInTx((Iterable<Object>) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 9:
                asyncOperation.e.insertOrReplaceInTx((Object[]) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 10:
                asyncOperation.e.update(asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 11:
                asyncOperation.e.updateInTx((Iterable<Object>) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 12:
                asyncOperation.e.updateInTx((Object[]) asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 13:
                e(asyncOperation);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 14:
                d(asyncOperation);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 15:
                objB = ((Query) asyncOperation.g).a().b();
                asyncOperation.n = objB;
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 16:
                objB = ((Query) asyncOperation.g).a().f();
                asyncOperation.n = objB;
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 17:
                asyncOperation.e.deleteByKey(asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 18:
                asyncOperation.e.deleteAll();
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 19:
                objB = asyncOperation.e.load(asyncOperation.g);
                asyncOperation.n = objB;
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 20:
                objB = asyncOperation.e.loadAll();
                asyncOperation.n = objB;
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 21:
                objB = Long.valueOf(asyncOperation.e.count());
                asyncOperation.n = objB;
                asyncOperation.j = System.currentTimeMillis();
                return;
            case 22:
                asyncOperation.e.refresh(asyncOperation.g);
                asyncOperation.j = System.currentTimeMillis();
                return;
            default:
                throw new DaoException("Unsupported operation: " + asyncOperation.d);
        }
    }

    public void b(com.xiaomi.greendao.async.a aVar) {
        this.e = aVar;
    }

    public int c() {
        return this.c;
    }

    public final void c(AsyncOperation asyncOperation) {
        b(asyncOperation);
        f(asyncOperation);
    }

    public synchronized boolean c(int i) {
        if (!e()) {
            try {
                wait(i);
            } catch (InterruptedException e) {
                throw new DaoException("Interrupted while waiting for all operations to complete", e);
            }
        }
        return e();
    }

    public int d() {
        return this.f;
    }

    public final void d(AsyncOperation asyncOperation) {
        SQLiteDatabase sQLiteDatabaseF = asyncOperation.f();
        sQLiteDatabaseF.beginTransaction();
        try {
            asyncOperation.n = ((Callable) asyncOperation.g).call();
            sQLiteDatabaseF.setTransactionSuccessful();
        } finally {
            sQLiteDatabaseF.endTransaction();
        }
    }

    public final void e(AsyncOperation asyncOperation) {
        SQLiteDatabase sQLiteDatabaseF = asyncOperation.f();
        sQLiteDatabaseF.beginTransaction();
        try {
            ((Runnable) asyncOperation.g).run();
            sQLiteDatabaseF.setTransactionSuccessful();
        } finally {
            sQLiteDatabaseF.endTransaction();
        }
    }

    public synchronized boolean e() {
        return this.g == this.h;
    }

    public synchronized void f() {
        while (!e()) {
            try {
                wait();
            } catch (InterruptedException e) {
                throw new DaoException("Interrupted while waiting for all operations to complete", e);
            }
        }
    }

    public final void f(AsyncOperation asyncOperation) {
        asyncOperation.m();
        com.xiaomi.greendao.async.a aVar = this.d;
        if (aVar != null) {
            aVar.a(asyncOperation);
        }
        if (this.e != null) {
            if (this.i == null) {
                this.i = new Handler(Looper.getMainLooper(), this);
            }
            this.i.sendMessage(this.i.obtainMessage(1, asyncOperation));
        }
        synchronized (this) {
            int i = this.h + 1;
            this.h = i;
            if (i == this.g) {
                notifyAll();
            }
        }
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        com.xiaomi.greendao.async.a aVar = this.e;
        if (aVar == null) {
            return false;
        }
        aVar.a((AsyncOperation) message.obj);
        return false;
    }

    @Override // java.lang.Runnable
    public void run() {
        AsyncOperation asyncOperationPoll;
        AsyncOperation asyncOperationPoll2;
        while (true) {
            try {
                asyncOperationPoll = this.a.poll(1L, TimeUnit.SECONDS);
            } catch (InterruptedException e) {
                DaoLog.d(Thread.currentThread().getName() + " was interruppted", e);
                return;
            } finally {
                this.b = false;
            }
            if (asyncOperationPoll == null) {
                synchronized (this) {
                    asyncOperationPoll = this.a.poll();
                    if (asyncOperationPoll == null) {
                        return;
                    }
                    DaoLog.d(Thread.currentThread().getName() + " was interruppted", e);
                    return;
                }
            }
            if (!asyncOperationPoll.e() || (asyncOperationPoll2 = this.a.poll(this.f, TimeUnit.MILLISECONDS)) == null) {
                c(asyncOperationPoll);
            } else if (asyncOperationPoll.a(asyncOperationPoll2)) {
                a(asyncOperationPoll, asyncOperationPoll2);
            } else {
                c(asyncOperationPoll);
                c(asyncOperationPoll2);
            }
        }
    }
}
