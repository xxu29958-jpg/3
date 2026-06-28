package com.xiaomi.greendao.query;

import android.database.Cursor;
import com.xiaomi.gamecenter.reportsdk.c;
import com.xiaomi.gamecenter.reportsdk.d;
import com.xiaomi.greendao.AbstractDao;
import java.util.Date;

/* JADX INFO: loaded from: classes3.dex */
public class CursorQuery<T> extends d<T> {
    public final b<T> a;

    public static final class b<T2> extends c<T2, CursorQuery<T2>> {
        public final int e;
        public final int f;

        public b(AbstractDao abstractDao, String str, String[] strArr, int i, int i2) {
            super(abstractDao, str, strArr);
            this.e = i;
            this.f = i2;
        }

        @Override // com.xiaomi.gamecenter.reportsdk.c
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public CursorQuery<T2> a() {
            return new CursorQuery<>(this, this.b, this.a, (String[]) this.c.clone(), this.e, this.f);
        }
    }

    public CursorQuery(b<T> bVar, AbstractDao<T, ?> abstractDao, String str, String[] strArr, int i, int i2) {
        super(abstractDao, str, strArr, i, i2);
        this.a = bVar;
    }

    public static <T2> CursorQuery<T2> a(AbstractDao<T2, ?> abstractDao, String str, Object[] objArr) {
        return a(abstractDao, str, objArr, -1, -1);
    }

    public static <T2> CursorQuery<T2> a(AbstractDao<T2, ?> abstractDao, String str, Object[] objArr, int i, int i2) {
        return new b(abstractDao, str, com.xiaomi.gamecenter.reportsdk.b.toStringArray(objArr), i, i2).b();
    }

    public CursorQuery a() {
        return this.a.a(this);
    }

    public Cursor b() {
        checkThread();
        return this.dao.getDatabase().rawQuery(this.sql, this.parameters);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    public /* bridge */ /* synthetic */ void setLimit(int i) {
        super.setLimit(i);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    public /* bridge */ /* synthetic */ void setOffset(int i) {
        super.setOffset(i);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    public /* bridge */ /* synthetic */ d setParameter(int i, Boolean bool) {
        return super.setParameter(i, bool);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d, com.xiaomi.gamecenter.reportsdk.b
    public /* bridge */ /* synthetic */ d setParameter(int i, Object obj) {
        return super.setParameter(i, obj);
    }

    @Override // com.xiaomi.gamecenter.reportsdk.d
    public /* bridge */ /* synthetic */ d setParameter(int i, Date date) {
        return super.setParameter(i, date);
    }
}
