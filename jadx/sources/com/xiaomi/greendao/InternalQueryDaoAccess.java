package com.xiaomi.greendao;

import android.database.Cursor;
import com.xiaomi.greendao.internal.TableStatements;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class InternalQueryDaoAccess<T> {
    public final AbstractDao<T, ?> a;

    public InternalQueryDaoAccess(AbstractDao<T, ?> abstractDao) {
        this.a = abstractDao;
    }

    public static <T2> TableStatements a(AbstractDao<T2, ?> abstractDao) {
        return abstractDao.getStatements();
    }

    public TableStatements a() {
        return this.a.getStatements();
    }

    public T a(Cursor cursor, int i, boolean z) {
        return this.a.loadCurrent(cursor, i, z);
    }

    public List<T> a(Cursor cursor) {
        return this.a.loadAllAndCloseCursor(cursor);
    }

    public T b(Cursor cursor) {
        return this.a.loadUniqueAndCloseCursor(cursor);
    }
}
