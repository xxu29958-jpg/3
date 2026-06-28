package com.xiaomi.greendao.test;

import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.DaoLog;
import com.xiaomi.greendao.InternalUnitTestDaoAccess;
import com.xiaomi.greendao.Property;
import com.xiaomi.greendao.identityscope.a;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AbstractDaoTest<D extends AbstractDao<T, K>, T, K> extends DbTest {
    public final Class<D> a;
    public D b;
    public InternalUnitTestDaoAccess<T, K> c;
    public Property d;
    public a<K, T> e;

    public AbstractDaoTest(Class<D> cls) {
        this(cls, true);
    }

    public AbstractDaoTest(Class<D> cls, boolean z) {
        super(z);
        this.a = cls;
    }

    public void a() throws IllegalAccessException, InvocationTargetException {
        try {
            this.a.getMethod("createTable", SQLiteDatabase.class, Boolean.TYPE).invoke(null, this.k, false);
        } catch (NoSuchMethodException unused) {
            DaoLog.c("No createTable method");
        }
    }

    public void a(a<K, T> aVar) {
        this.e = aVar;
    }

    public void b() {
        String str;
        a<K, T> aVar = this.e;
        if (aVar != null) {
            aVar.a();
            str = "Identity scope cleared";
        } else {
            str = "No identity scope to clear";
        }
        DaoLog.b(str);
    }

    public void c() {
        a(this.b.getTablename());
    }

    @Override // com.xiaomi.greendao.test.DbTest
    public void setUp() {
        super.setUp();
        try {
            a();
            InternalUnitTestDaoAccess<T, K> internalUnitTestDaoAccess = new InternalUnitTestDaoAccess<>(this.k, this.a, this.e);
            this.c = internalUnitTestDaoAccess;
            this.b = internalUnitTestDaoAccess.c();
        } catch (Exception e) {
            throw new RuntimeException("Could not prepare DAO Test", e);
        }
    }
}
