package com.xiaomi.greendao.query;

import com.xiaomi.gamecenter.reportsdk.e;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.DaoException;
import com.xiaomi.greendao.DaoLog;
import com.xiaomi.greendao.Property;
import com.xiaomi.greendao.internal.SqlUtils;
import com.xiaomi.onetrack.util.aa;
import cz.msebera.android.httpclient.message.TokenParser;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class QueryBuilder<T> {
    public static boolean a;
    public static boolean b;
    public final e<T> c;
    public StringBuilder d;
    public final List<Object> e;
    public final List<Join<T, ?>> f;
    public final AbstractDao<T, ?> g;
    public final String h;
    public Integer i;
    public Integer j;
    public boolean k;

    public QueryBuilder(AbstractDao<T, ?> abstractDao) {
        this(abstractDao, "T");
    }

    public QueryBuilder(AbstractDao<T, ?> abstractDao, String str) {
        this.g = abstractDao;
        this.h = str;
        this.e = new ArrayList();
        this.f = new ArrayList();
        this.c = new e<>(abstractDao, str);
    }

    private int a(StringBuilder sb) {
        if (this.i == null) {
            return -1;
        }
        sb.append(" LIMIT ?");
        this.e.add(this.i);
        return this.e.size() - 1;
    }

    private <J> Join<T, J> a(String str, Property property, AbstractDao<J, ?> abstractDao, Property property2) {
        Join<T, J> join = new Join<>(str, property, abstractDao, property2, "J" + (this.f.size() + 1));
        this.f.add(join);
        return join;
    }

    public static <T2> QueryBuilder<T2> a(AbstractDao<T2, ?> abstractDao) {
        return new QueryBuilder<>(abstractDao);
    }

    private void a(String str, Property... propertyArr) {
        for (Property property : propertyArr) {
            m();
            a(this.d, property);
            if (String.class.equals(property.b)) {
                this.d.append(" COLLATE LOCALIZED");
            }
            this.d.append(str);
        }
    }

    private void a(StringBuilder sb, String str) {
        this.e.clear();
        for (Join<T, ?> join : this.f) {
            sb.append(" JOIN ");
            sb.append(join.b.getTablename());
            sb.append(TokenParser.SP);
            sb.append(join.e);
            sb.append(" ON ");
            SqlUtils.a(sb, join.a, join.c).append(com.alipay.sdk.m.n.a.h);
            SqlUtils.a(sb, join.e, join.d);
        }
        boolean zA = this.c.a();
        boolean z = !zA;
        if (!zA) {
            sb.append(" WHERE ");
            this.c.a(sb, str, this.e);
        }
        for (Join<T, ?> join2 : this.f) {
            if (!join2.f.a()) {
                if (z) {
                    sb.append(" AND ");
                } else {
                    sb.append(" WHERE ");
                    z = true;
                }
                join2.f.a(sb, join2.e, this.e);
            }
        }
    }

    private int b(StringBuilder sb) {
        if (this.j == null) {
            return -1;
        }
        if (this.i == null) {
            throw new IllegalStateException("Offset cannot be set without limit");
        }
        sb.append(" OFFSET ?");
        this.e.add(this.j);
        return this.e.size() - 1;
    }

    private void b(String str) {
        if (a) {
            DaoLog.b("Built SQL for query: " + str);
        }
        if (b) {
            DaoLog.b("Values for query: " + this.e);
        }
    }

    private void m() {
        StringBuilder sb = this.d;
        if (sb == null) {
            this.d = new StringBuilder();
        } else if (sb.length() > 0) {
            this.d.append(aa.b);
        }
    }

    private StringBuilder n() {
        StringBuilder sb = new StringBuilder(SqlUtils.a(this.g.getTablename(), this.h, this.g.getAllColumns(), this.k));
        a(sb, this.h);
        StringBuilder sb2 = this.d;
        if (sb2 != null && sb2.length() > 0) {
            sb.append(" ORDER BY ");
            sb.append((CharSequence) this.d);
        }
        return sb;
    }

    public <J> Join<T, J> a(Property property, Class<J> cls) {
        AbstractDao<?, ?> dao = this.g.getSession().getDao(cls);
        return a(this.h, property, dao, dao.getPkProperty());
    }

    public <J> Join<T, J> a(Property property, Class<J> cls, Property property2) {
        return a(this.h, property, this.g.getSession().getDao(cls), property2);
    }

    public <J> Join<T, J> a(Join<?, T> join, Property property, Class<J> cls, Property property2) {
        return a(join.e, property, this.g.getSession().getDao(cls), property2);
    }

    public <J> Join<T, J> a(Class<J> cls, Property property) {
        return a(this.g.getPkProperty(), cls, property);
    }

    public QueryBuilder<T> a() {
        this.k = true;
        return this;
    }

    public QueryBuilder<T> a(int i) {
        this.i = Integer.valueOf(i);
        return this;
    }

    public QueryBuilder<T> a(Property property, String str) {
        m();
        a(this.d, property).append(TokenParser.SP);
        this.d.append(str);
        return this;
    }

    public QueryBuilder<T> a(WhereCondition whereCondition, WhereCondition whereCondition2, WhereCondition... whereConditionArr) {
        this.c.a(b(whereCondition, whereCondition2, whereConditionArr), new WhereCondition[0]);
        return this;
    }

    public QueryBuilder<T> a(WhereCondition whereCondition, WhereCondition... whereConditionArr) {
        this.c.a(whereCondition, whereConditionArr);
        return this;
    }

    public QueryBuilder<T> a(String str) {
        m();
        this.d.append(str);
        return this;
    }

    public QueryBuilder<T> a(Property... propertyArr) {
        a(" ASC", propertyArr);
        return this;
    }

    public StringBuilder a(StringBuilder sb, Property property) {
        this.c.a(property);
        sb.append(this.h);
        sb.append('.');
        sb.append('\'');
        sb.append(property.e);
        sb.append('\'');
        return sb;
    }

    public Query<T> b() {
        StringBuilder sbN = n();
        int iA = a(sbN);
        int iB = b(sbN);
        String string = sbN.toString();
        b(string);
        return Query.a(this.g, string, this.e.toArray(), iA, iB);
    }

    public QueryBuilder<T> b(int i) {
        this.j = Integer.valueOf(i);
        return this;
    }

    public QueryBuilder<T> b(Property... propertyArr) {
        a(" DESC", propertyArr);
        return this;
    }

    public WhereCondition b(WhereCondition whereCondition, WhereCondition whereCondition2, WhereCondition... whereConditionArr) {
        return this.c.a(" OR ", whereCondition, whereCondition2, whereConditionArr);
    }

    public CursorQuery c() {
        StringBuilder sbN = n();
        int iA = a(sbN);
        int iB = b(sbN);
        String string = sbN.toString();
        b(string);
        return CursorQuery.a(this.g, string, this.e.toArray(), iA, iB);
    }

    public WhereCondition c(WhereCondition whereCondition, WhereCondition whereCondition2, WhereCondition... whereConditionArr) {
        return this.c.a(" AND ", whereCondition, whereCondition2, whereConditionArr);
    }

    public DeleteQuery<T> d() {
        if (!this.f.isEmpty()) {
            throw new DaoException("JOINs are not supported for DELETE queries");
        }
        String tablename = this.g.getTablename();
        StringBuilder sb = new StringBuilder(SqlUtils.a(tablename, (String[]) null));
        a(sb, this.h);
        String strReplace = sb.toString().replace(this.h + ".\"", "\"" + tablename + "\".\"");
        b(strReplace);
        return DeleteQuery.a(this.g, strReplace, this.e.toArray());
    }

    public CountQuery<T> e() {
        StringBuilder sb = new StringBuilder(SqlUtils.a(this.g.getTablename(), this.h));
        a(sb, this.h);
        String string = sb.toString();
        b(string);
        return CountQuery.a(this.g, string, this.e.toArray());
    }

    public List<T> f() {
        return b().b();
    }

    public LazyList<T> g() {
        return b().c();
    }

    public LazyList<T> h() {
        return b().d();
    }

    public a<T> i() {
        return b().e();
    }

    public T j() {
        return b().f();
    }

    public T k() {
        return b().g();
    }

    public long l() {
        return e().b();
    }
}
