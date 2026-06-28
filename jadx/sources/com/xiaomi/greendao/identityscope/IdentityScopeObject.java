package com.xiaomi.greendao.identityscope;

import java.lang.ref.Reference;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Iterator;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes3.dex */
public class IdentityScopeObject<K, T> implements a<K, T> {
    public final HashMap<K, Reference<T>> a = new HashMap<>();
    public final ReentrantLock b = new ReentrantLock();

    @Override // com.xiaomi.greendao.identityscope.a
    public T a(K k) {
        this.b.lock();
        try {
            Reference<T> reference = this.a.get(k);
            if (reference != null) {
                return reference.get();
            }
            return null;
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a() {
        this.b.lock();
        try {
            this.a.clear();
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a(int i) {
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a(Iterable<K> iterable) {
        this.b.lock();
        try {
            Iterator<K> it = iterable.iterator();
            while (it.hasNext()) {
                this.a.remove(it.next());
            }
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void a(K k, T t) {
        this.b.lock();
        try {
            this.a.put(k, new WeakReference(t));
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public T b(K k) {
        Reference<T> reference = this.a.get(k);
        if (reference != null) {
            return reference.get();
        }
        return null;
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void b() {
        this.b.lock();
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void b(K k, T t) {
        this.a.put(k, new WeakReference(t));
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void c() {
        this.b.unlock();
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public void c(K k) {
        this.b.lock();
        try {
            this.a.remove(k);
        } finally {
            this.b.unlock();
        }
    }

    @Override // com.xiaomi.greendao.identityscope.a
    public boolean c(K k, T t) {
        this.b.lock();
        try {
            if (a(k) != t || t == null) {
                this.b.unlock();
                return false;
            }
            c(k);
            this.b.unlock();
            return true;
        } catch (Throwable th) {
            this.b.unlock();
            throw th;
        }
    }
}
