package com.xiaomi.greendao.test;

import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.greendao.AbstractDaoMaster;
import com.xiaomi.greendao.AbstractDaoSession;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AbstractDaoSessionTest<T extends AbstractDaoMaster, S extends AbstractDaoSession> extends DbTest {
    public final Class<T> a;
    public T b;
    public S c;

    public AbstractDaoSessionTest(Class<T> cls) {
        this(cls, true);
    }

    public AbstractDaoSessionTest(Class<T> cls, boolean z) {
        super(z);
        this.a = cls;
    }

    @Override // com.xiaomi.greendao.test.DbTest
    public void setUp() {
        super.setUp();
        try {
            this.b = this.a.getConstructor(SQLiteDatabase.class).newInstance(this.k);
            this.a.getMethod("createAllTables", SQLiteDatabase.class, Boolean.TYPE).invoke(null, this.k, false);
            this.c = (S) this.b.newSession();
        } catch (Exception e) {
            throw new RuntimeException("Could not prepare DAO session test", e);
        }
    }
}
