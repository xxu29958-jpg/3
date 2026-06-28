package com.xiaomi.greendao.test;

import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.SQLException;
import android.test.AndroidTestCase;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.Property;
import com.xiaomi.greendao.internal.SqlUtils;
import com.xiaomi.onetrack.util.aa;
import cz.msebera.android.httpclient.message.TokenParser;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AbstractDaoTestSinglePk<D extends AbstractDao<T, K>, T, K> extends AbstractDaoTest<D, T, K> {
    public Set<K> f;
    public Property g;

    public AbstractDaoTestSinglePk(Class<D> cls) {
        super(cls);
        this.f = new HashSet();
    }

    public Cursor a(int i, String str, K k) {
        StringBuilder sb = new StringBuilder("SELECT ");
        for (int i2 = 0; i2 < i; i2++) {
            sb.append(str);
            sb.append(aa.b);
        }
        SqlUtils.a(sb, "T", this.b.getAllColumns()).append(" FROM ");
        sb.append(TokenParser.DQUOTE);
        sb.append(this.b.getTablename());
        sb.append(TokenParser.DQUOTE);
        sb.append(" T");
        if (k != null) {
            sb.append(" WHERE ");
            AndroidTestCase.assertEquals(1, this.b.getPkColumns().length);
            sb.append(this.b.getPkColumns()[0]);
            sb.append("=");
            DatabaseUtils.appendValueToSql(sb, k);
        }
        Cursor cursorRawQuery = this.k.rawQuery(sb.toString(), null);
        AndroidTestCase.assertTrue(cursorRawQuery.moveToFirst());
        for (int i3 = 0; i3 < i; i3++) {
            try {
                AndroidTestCase.assertEquals(str, cursorRawQuery.getString(i3));
            } catch (RuntimeException e) {
                cursorRawQuery.close();
                throw e;
            }
        }
        if (k == null) {
            return cursorRawQuery;
        }
        AndroidTestCase.assertEquals(1, cursorRawQuery.getCount());
        return cursorRawQuery;
    }

    public abstract T a(K k);

    public void a(int i) {
        K kX = x();
        this.b.insert(a(kX));
        Cursor cursorA = a(i, "42", kX);
        try {
            AndroidTestCase.assertEquals(kX, this.c.b(cursorA, i));
        } finally {
            cursorA.close();
        }
    }

    public abstract K f();

    public void g() {
        K kX = x();
        T tA = a(kX);
        this.b.insert(tA);
        AndroidTestCase.assertEquals(kX, this.c.a(tA));
        Object objLoad = this.b.load(kX);
        AndroidTestCase.assertNotNull(objLoad);
        AndroidTestCase.assertEquals(this.c.a(tA), this.c.a((T) objLoad));
    }

    public void h() {
        this.b.deleteAll();
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 20; i++) {
            arrayList.add(y());
        }
        this.b.insertInTx(arrayList);
        AndroidTestCase.assertEquals(arrayList.size(), this.b.count());
    }

    public void i() {
        this.b.deleteAll();
        AndroidTestCase.assertEquals(0L, this.b.count());
        this.b.insert(y());
        AndroidTestCase.assertEquals(1L, this.b.count());
        this.b.insert(y());
        AndroidTestCase.assertEquals(2L, this.b.count());
    }

    public void j() {
        T tA = a(x());
        this.b.insert(tA);
        try {
            this.b.insert(tA);
            AndroidTestCase.fail("Inserting twice should not work");
        } catch (SQLException unused) {
        }
    }

    public void k() {
        T tY = y();
        long jInsert = this.b.insert(tY);
        long jInsertOrReplace = this.b.insertOrReplace(tY);
        if (this.b.getPkProperty().b == Long.class) {
            AndroidTestCase.assertEquals(jInsert, jInsertOrReplace);
        }
    }

    public void l() {
        this.b.deleteAll();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (int i = 0; i < 20; i++) {
            T tY = y();
            if (i % 2 == 0) {
                arrayList.add(tY);
            }
            arrayList2.add(tY);
        }
        this.b.insertOrReplaceInTx(arrayList);
        this.b.insertOrReplaceInTx(arrayList2);
        AndroidTestCase.assertEquals(arrayList2.size(), this.b.count());
    }

    public void m() {
        K kX = x();
        this.b.deleteByKey(kX);
        this.b.insert(a(kX));
        AndroidTestCase.assertNotNull(this.b.load(kX));
        this.b.deleteByKey(kX);
        AndroidTestCase.assertNull(this.b.load(kX));
    }

    public void n() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            arrayList.add(y());
        }
        this.b.insertInTx(arrayList);
        this.b.deleteAll();
        AndroidTestCase.assertEquals(0L, this.b.count());
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            K kA = this.c.a((T) it.next());
            AndroidTestCase.assertNotNull(kA);
            AndroidTestCase.assertNull(this.b.load(kA));
        }
    }

    public void o() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            arrayList.add(y());
        }
        this.b.insertInTx(arrayList);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(arrayList.get(0));
        arrayList2.add(arrayList.get(3));
        arrayList2.add(arrayList.get(4));
        arrayList2.add(arrayList.get(8));
        this.b.deleteInTx(arrayList2);
        AndroidTestCase.assertEquals(arrayList.size() - arrayList2.size(), this.b.count());
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            K kA = this.c.a((T) it.next());
            AndroidTestCase.assertNotNull(kA);
            AndroidTestCase.assertNull(this.b.load(kA));
        }
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public void p() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            arrayList.add(y());
        }
        this.b.insertInTx(arrayList);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(this.c.a((T) arrayList.get(0)));
        arrayList2.add(this.c.a((T) arrayList.get(3)));
        arrayList2.add(this.c.a((T) arrayList.get(4)));
        arrayList2.add(this.c.a((T) arrayList.get(8)));
        this.b.deleteByKeyInTx(arrayList2);
        AndroidTestCase.assertEquals(arrayList.size() - arrayList2.size(), this.b.count());
        for (Object obj : arrayList2) {
            AndroidTestCase.assertNotNull(obj);
            AndroidTestCase.assertNull(this.b.load(obj));
        }
    }

    public void q() {
        AndroidTestCase.assertTrue(this.b.insert(y()) != this.b.insert(y()));
    }

    public void r() {
        this.b.deleteAll();
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 15; i++) {
            arrayList.add(a(x()));
        }
        this.b.insertInTx(arrayList);
        AndroidTestCase.assertEquals(arrayList.size(), this.b.loadAll().size());
    }

    public void s() {
        this.b.insert(y());
        K kX = x();
        this.b.insert(a(kX));
        this.b.insert(y());
        List<T> listQueryRaw = this.b.queryRaw("WHERE " + this.b.getPkColumns()[0] + "=?", kX.toString());
        AndroidTestCase.assertEquals(1, listQueryRaw.size());
        AndroidTestCase.assertEquals(kX, this.c.a(listQueryRaw.get(0)));
    }

    @Override // com.xiaomi.greendao.test.AbstractDaoTest, com.xiaomi.greendao.test.DbTest
    public void setUp() {
        super.setUp();
        for (Property property : this.c.a()) {
            if (property.d) {
                if (this.g != null) {
                    throw new RuntimeException("Test does not work with multiple PK columns");
                }
                this.g = property;
            }
        }
        if (this.g == null) {
            throw new RuntimeException("Test does not work without a PK column");
        }
    }

    public void t() {
        this.b.deleteAll();
        T tY = y();
        this.b.insert(tY);
        this.b.update(tY);
        AndroidTestCase.assertEquals(1L, this.b.count());
    }

    public void u() {
        K kX = x();
        this.b.insert(a(kX));
        Cursor cursorA = a(5, "42", kX);
        try {
            AndroidTestCase.assertEquals(kX, this.c.a(this.c.a(cursorA, 5)));
        } finally {
            cursorA.close();
        }
    }

    public void v() {
        a(10);
    }

    public void w() {
        a(0);
    }

    public K x() {
        for (int i = 0; i < 100000; i++) {
            K kF = f();
            if (this.f.add(kF)) {
                return kF;
            }
        }
        throw new IllegalStateException("Could not find a new PK");
    }

    public T y() {
        return a(x());
    }
}
