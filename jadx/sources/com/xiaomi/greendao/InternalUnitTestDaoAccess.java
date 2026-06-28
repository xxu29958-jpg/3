package com.xiaomi.greendao;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.greendao.identityscope.a;
import com.xiaomi.greendao.internal.DaoConfig;

/* JADX INFO: loaded from: classes3.dex */
public class InternalUnitTestDaoAccess<T, K> {
    public final AbstractDao<T, K> a;

    public InternalUnitTestDaoAccess(SQLiteDatabase sQLiteDatabase, Class<AbstractDao<T, K>> cls, a<?, ?> aVar) {
        DaoConfig daoConfig = new DaoConfig(sQLiteDatabase, cls);
        daoConfig.a(aVar);
        this.a = cls.getConstructor(DaoConfig.class).newInstance(daoConfig);
    }

    public T a(Cursor cursor, int i) {
        return this.a.readEntity(cursor, i);
    }

    public K a(T t) {
        return this.a.getKey(t);
    }

    public Property[] a() {
        return this.a.getProperties();
    }

    public K b(Cursor cursor, int i) {
        return this.a.readKey(cursor, i);
    }

    public boolean b() {
        return this.a.isEntityUpdateable();
    }

    public AbstractDao<T, K> c() {
        return this.a;
    }
}
