package com.xiaomi.greendao.test;

import android.test.AndroidTestCase;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.DaoLog;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AbstractDaoTestLongPk<D extends AbstractDao<T, Long>, T> extends AbstractDaoTestSinglePk<D, T, Long> {
    public AbstractDaoTestLongPk(Class<D> cls) {
        super(cls);
    }

    @Override // com.xiaomi.greendao.test.AbstractDaoTestSinglePk
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public Long f() {
        return Long.valueOf(this.i.nextLong());
    }

    public void e() {
        if (!this.c.b()) {
            DaoLog.b("Skipping testAssignPk for not updateable " + this.a);
            return;
        }
        T tA = a((Object) null);
        if (tA == null) {
            DaoLog.b("Skipping testAssignPk for " + this.a + " (createEntity returned null for null key)");
            return;
        }
        T tA2 = a((Object) null);
        this.b.insert(tA);
        this.b.insert(tA2);
        Long l = (Long) this.c.a(tA);
        AndroidTestCase.assertNotNull(l);
        Long l2 = (Long) this.c.a(tA2);
        AndroidTestCase.assertNotNull(l2);
        AndroidTestCase.assertFalse(l.equals(l2));
        AndroidTestCase.assertNotNull(this.b.load(l));
        AndroidTestCase.assertNotNull(this.b.load(l2));
    }
}
