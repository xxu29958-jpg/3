package com.xiaomi.greendao.test;

import com.xiaomi.greendao.AbstractDao;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AbstractDaoTestStringPk<D extends AbstractDao<T, String>, T> extends AbstractDaoTestSinglePk<D, T, String> {
    public AbstractDaoTestStringPk(Class<D> cls) {
        super(cls);
    }

    @Override // com.xiaomi.greendao.test.AbstractDaoTestSinglePk
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public String f() {
        int iNextInt = this.i.nextInt(30) + 1;
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < iNextInt; i++) {
            sb.append((char) (this.i.nextInt(25) + 97));
        }
        return sb.toString();
    }
}
