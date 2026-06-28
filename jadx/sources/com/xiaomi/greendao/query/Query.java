package com.xiaomi.greendao.query;

import com.xiaomi.gamecenter.reportsdk.c;
import com.xiaomi.gamecenter.reportsdk.d;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.DaoException;
import java.util.Date;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class Query<T> extends d<T> {
    public final b<T> a;

    public static final class b<T2> extends c<T2, Query<T2>> {
        public final int e;
        public final int f;

        public b(AbstractDao<T2, ?> abstractDao, String str, String[] strArr, int i, int i2) {
            super(abstractDao, str, strArr);
            this.e = i;
            this.f = i2;
        }

        @Override // com.xiaomi.gamecenter.reportsdk.c
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public Query<T2> a() {
            return new Query<>(this, this.b, this.a, (String[]) this.c.clone(), this.e, this.f);
        }
    }

    public Query(b<T> bVar, AbstractDao<T, ?> abstractDao, String str, String[] strArr, int i, int i2) {
        super(abstractDao, str, strArr, i, i2);
        this.a = bVar;
    }

    public static <T2> Query<T2> a(AbstractDao<T2, ?> abstractDao, String str, Object[] objArr) {
        return a(abstractDao, str, objArr, -1, -1);
    }

    public static <T2> Query<T2> a(AbstractDao<T2, ?> abstractDao, String str, Object[] objArr, int i, int i2) {
        return new b(abstractDao, str, com.xiaomi.gamecenter.reportsdk.b.toStringArray(objArr), i, i2).b();
    }

    public Query<T> a() {
        return (Query) this.a.a(this);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public Query<T> setParameter(int i, Boolean bool) {
        return (Query) super.setParameter(i, bool);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d, com.xiaomi.gamecenter.reportsdk.b
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public Query<T> setParameter(int i, Object obj) {
        return (Query) super.setParameter(i, obj);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public Query<T> setParameter(int i, Date date) {
        return (Query) super.setParameter(i, date);
    }

    public List<T> b() {
        checkThread();
        return this.daoAccess.a(this.dao.getDatabase().rawQuery(this.sql, this.parameters));
    }

    public LazyList<T> c() {
        checkThread();
        return new LazyList<>(this.daoAccess, this.dao.getDatabase().rawQuery(this.sql, this.parameters), true);
    }

    public LazyList<T> d() {
        checkThread();
        return new LazyList<>(this.daoAccess, this.dao.getDatabase().rawQuery(this.sql, this.parameters), false);
    }

    public com.xiaomi.greendao.query.a<T> e() {
        return d().g();
    }

    public T f() {
        checkThread();
        return this.daoAccess.b(this.dao.getDatabase().rawQuery(this.sql, this.parameters));
    }

    public T g() {
        T tF = f();
        if (tF != null) {
            return tF;
        }
        throw new DaoException("No entity found for query");
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    public /* bridge */ /* synthetic */ void setLimit(int i) {
        super.setLimit(i);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    public /* bridge */ /* synthetic */ void setOffset(int i) {
        super.setOffset(i);
    }
}
