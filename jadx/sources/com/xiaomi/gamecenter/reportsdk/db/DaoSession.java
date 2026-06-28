package com.xiaomi.gamecenter.reportsdk.db;

import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.AbstractDaoSession;
import com.xiaomi.greendao.identityscope.IdentityScopeType;
import com.xiaomi.greendao.internal.DaoConfig;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class DaoSession extends AbstractDaoSession {
    public final ReportDataDao reportDataDao;
    public final DaoConfig reportDataDaoConfig;

    public DaoSession(SQLiteDatabase sQLiteDatabase, IdentityScopeType identityScopeType, Map<Class<? extends AbstractDao<?, ?>>, DaoConfig> map) {
        super(sQLiteDatabase);
        DaoConfig daoConfigClone = map.get(ReportDataDao.class).clone();
        this.reportDataDaoConfig = daoConfigClone;
        daoConfigClone.a(identityScopeType);
        ReportDataDao reportDataDao = new ReportDataDao(daoConfigClone, this);
        this.reportDataDao = reportDataDao;
        registerDao(ReportData.class, reportDataDao);
    }

    public void clear() {
        this.reportDataDaoConfig.b().a();
    }

    public ReportDataDao getReportDataDao() {
        return this.reportDataDao;
    }
}
