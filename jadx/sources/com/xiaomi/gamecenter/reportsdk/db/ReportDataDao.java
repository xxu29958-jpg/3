package com.xiaomi.gamecenter.reportsdk.db;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteStatement;
import com.alipay.sdk.m.p.e;
import com.xiaomi.gamecenter.sdk.web.webview.webkit.BridgeHandler;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.Property;
import com.xiaomi.greendao.internal.DaoConfig;

/* JADX INFO: loaded from: classes3.dex */
public class ReportDataDao extends AbstractDao<ReportData, Long> {
    public static final String TABLENAME = "REPORT_DATA";

    public static class Properties {
        public static final Property Id = new Property(0, Long.class, "id", true, "_id");
        public static final Property Method = new Property(1, String.class, e.s, false, "METHOD");
        public static final Property Param = new Property(2, String.class, BridgeHandler.j, false, "PARAM");
    }

    public ReportDataDao(DaoConfig daoConfig) {
        super(daoConfig);
    }

    public ReportDataDao(DaoConfig daoConfig, DaoSession daoSession) {
        super(daoConfig, daoSession);
    }

    public static void createTable(SQLiteDatabase sQLiteDatabase, boolean z) {
        sQLiteDatabase.execSQL("CREATE TABLE " + (z ? "IF NOT EXISTS " : "") + "'REPORT_DATA' ('_id' INTEGER PRIMARY KEY ,'METHOD' TEXT NOT NULL ,'PARAM' TEXT);");
    }

    public static void dropTable(SQLiteDatabase sQLiteDatabase, boolean z) {
        StringBuilder sb = new StringBuilder("DROP TABLE ");
        sb.append(z ? "IF EXISTS " : "");
        sb.append("'REPORT_DATA'");
        sQLiteDatabase.execSQL(sb.toString());
    }

    @Override // com.xiaomi.greendao.AbstractDao
    public void bindValues(SQLiteStatement sQLiteStatement, ReportData reportData) {
        sQLiteStatement.clearBindings();
        Long id = reportData.getId();
        if (id != null) {
            sQLiteStatement.bindLong(1, id.longValue());
        }
        sQLiteStatement.bindString(2, reportData.getMethod());
        String param = reportData.getParam();
        if (param != null) {
            sQLiteStatement.bindString(3, param);
        }
    }

    @Override // com.xiaomi.greendao.AbstractDao
    public Long getKey(ReportData reportData) {
        if (reportData != null) {
            return reportData.getId();
        }
        return null;
    }

    @Override // com.xiaomi.greendao.AbstractDao
    public boolean isEntityUpdateable() {
        return true;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.xiaomi.greendao.AbstractDao
    public ReportData readEntity(Cursor cursor, int i) {
        Long lValueOf = cursor.isNull(i) ? null : Long.valueOf(cursor.getLong(i));
        String string = cursor.getString(i + 1);
        int i2 = i + 2;
        return new ReportData(lValueOf, string, cursor.isNull(i2) ? null : cursor.getString(i2));
    }

    @Override // com.xiaomi.greendao.AbstractDao
    public void readEntity(Cursor cursor, ReportData reportData, int i) {
        reportData.setId(cursor.isNull(i) ? null : Long.valueOf(cursor.getLong(i)));
        reportData.setMethod(cursor.getString(i + 1));
        int i2 = i + 2;
        reportData.setParam(cursor.isNull(i2) ? null : cursor.getString(i2));
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.xiaomi.greendao.AbstractDao
    public Long readKey(Cursor cursor, int i) {
        if (cursor.isNull(i)) {
            return null;
        }
        return Long.valueOf(cursor.getLong(i));
    }

    @Override // com.xiaomi.greendao.AbstractDao
    public Long updateKeyAfterInsert(ReportData reportData, long j) {
        reportData.setId(Long.valueOf(j));
        return Long.valueOf(j);
    }
}
