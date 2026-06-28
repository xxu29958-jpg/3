package com.xiaomi.greendao.query;

import android.database.Cursor;
import com.xiaomi.gamecenter.reportsdk.c;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.DaoException;

/* JADX INFO: loaded from: classes3.dex */
public class CountQuery<T> extends com.xiaomi.gamecenter.reportsdk.b<T> {
    public final b<T> a;

    public static final class b<T2> extends c<T2, CountQuery<T2>> {
        public b(AbstractDao<T2, ?> abstractDao, String str, String[] strArr) {
            super(abstractDao, str, strArr);
        }

        @Override // com.xiaomi.gamecenter.reportsdk.c
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public CountQuery<T2> a() {
            return new CountQuery<>(this, this.b, this.a, (String[]) this.c.clone());
        }
    }

    public CountQuery(b<T> bVar, AbstractDao<T, ?> abstractDao, String str, String[] strArr) {
        super(abstractDao, str, strArr);
        this.a = bVar;
    }

    public static <T2> CountQuery<T2> a(AbstractDao<T2, ?> abstractDao, String str, Object[] objArr) {
        return new b(abstractDao, str, com.xiaomi.gamecenter.reportsdk.b.toStringArray(objArr)).b();
    }

    public CountQuery<T> a() {
        return (CountQuery) this.a.a(this);
    }

    public long b() {
        checkThread();
        Cursor cursorRawQuery = this.dao.getDatabase().rawQuery(this.sql, this.parameters);
        try {
            if (!cursorRawQuery.moveToNext()) {
                throw new DaoException("No result for count");
            }
            if (!cursorRawQuery.isLast()) {
                throw new DaoException("Unexpected row count: " + cursorRawQuery.getCount());
            }
            if (cursorRawQuery.getColumnCount() == 1) {
                return cursorRawQuery.getLong(0);
            }
            throw new DaoException("Unexpected column count: " + cursorRawQuery.getColumnCount());
        } finally {
            cursorRawQuery.close();
        }
    }

    @Override // com.xiaomi.gamecenter.reportsdk.b
    public /* bridge */ /* synthetic */ com.xiaomi.gamecenter.reportsdk.b setParameter(int i, Object obj) {
        return super.setParameter(i, obj);
    }
}
