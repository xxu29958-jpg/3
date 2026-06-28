package com.xiaomi.gamecenter.reportsdk.db;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.gamecenter.reportsdk.db.DaoMaster;

/* JADX INFO: loaded from: classes3.dex */
public class DBManager {
    public static final String DB_NAME = "report2.db";
    public static DaoMaster.DevOpenHelper sDB;
    public static DaoMaster sDaoMaster;
    public static DaoSession sDaoSession;

    public static DaoSession getDaoSession() {
        return sDaoSession;
    }

    public static SQLiteDatabase getReadableDB() {
        DaoMaster.DevOpenHelper devOpenHelper = sDB;
        if (devOpenHelper != null) {
            return devOpenHelper.getReadableDatabase();
        }
        return null;
    }

    public static ReportDataDao getReportDao() {
        if (getDaoSession() != null) {
            return getDaoSession().getReportDataDao();
        }
        return null;
    }

    public static SQLiteDatabase getWritableDB() {
        DaoMaster.DevOpenHelper devOpenHelper = sDB;
        if (devOpenHelper != null) {
            return devOpenHelper.getWritableDatabase();
        }
        return null;
    }

    public static void init(Context context) {
        sDB = new DaoMaster.DevOpenHelper(context, DB_NAME, null);
        try {
            sDaoMaster = new DaoMaster(getWritableDB());
        } catch (Throwable th) {
            th.printStackTrace();
        }
        DaoMaster daoMaster = sDaoMaster;
        if (daoMaster != null) {
            sDaoSession = daoMaster.newSession();
        }
    }
}
