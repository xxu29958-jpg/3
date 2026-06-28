package com.xiaomi.greendao.identityscope;

import com.xiaomi.greendao.internal.LongHashMap;
import java.lang.ref.Reference;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes3.dex */
public class IdentityScopeLong<T> implements a<Long, T> {
    public final LongHashMap<Reference<T>> a = new LongHashMap<>();
    public final ReentrantLock b = new ReentrantLock();

    public T a(long j) {
        this.b.lock();
        try {
            Reference<T> referenceB = this.a.b(j);
            if (referenceB != null) {
                return referenceB.get();
            }
            return null;
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public T a(Long l) {
        return a(l.longValue());
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a() {
        this.b.lock();
        try {
            this.a.a();
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a(int i) {
        this.a.b(i);
    }

    public void a(long j, T t) {
        this.b.lock();
        try {
            this.a.a(j, new WeakReference(t));
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a(Iterable<Long> iterable) {
        this.b.lock();
        try {
            Iterator<Long> it = iterable.iterator();
            while (it.hasNext()) {
                this.a.c(it.next().longValue());
            }
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a(Long l, T t) {
        a(l.longValue(), t);
    }

    public T b(long j) {
        Reference<T> referenceB = this.a.b(j);
        if (referenceB != null) {
            return referenceB.get();
        }
        return null;
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public T b(Long l) {
        return b(l.longValue());
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void b() {
        this.b.lock();
    }

    public void b(long j, T t) {
        this.a.a(j, new WeakReference(t));
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void b(Long l, T t) {
        b(l.longValue(), t);
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void c() {
        this.b.unlock();
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void c(Long l) {
        this.b.lock();
        try {
            this.a.c(l.longValue());
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public boolean c(Long l, T t) {
        this.b.lock();
        try {
            if (a(l) != t || t == null) {
                this.b.unlock();
                return false;
            }
            c(l);
            this.b.unlock();
            return true;
        } catch (Throwable th) {
            this.b.unlock();
            throw th;
        }
    }
}
