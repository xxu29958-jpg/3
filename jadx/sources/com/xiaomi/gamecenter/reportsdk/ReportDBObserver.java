package com.xiaomi.gamecenter.reportsdk;

import android.content.Context;
import android.util.Log;
import com.xiaomi.gamecenter.reportsdk.db.DBManager;
import com.xiaomi.gamecenter.reportsdk.db.ReportData;
import com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory;
import com.xiaomi.gamecenter.reportsdk.utils.ReportUtils;
import com.xiaomi.greendao.query.QueryBuilder;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class ReportDBObserver {
    public Context mContext;

    public ReportDBObserver(Context context) {
        this.mContext = context;
    }

    public void onChange(boolean z) {
        long jL;
        ReportManager.getInstance();
        if (ReportManager.isCTAluseable) {
            if (ReportManager.getInstance().isDebugging) {
                Log.e(ReportManager.TAG, "CTA mode");
                return;
            }
            return;
        }
        if (ReportManager.getInstance().isDebugging) {
            Log.e(ReportManager.TAG, "***** Report database is changed ***** selfChange=" + z);
        }
        if (DBManager.getReportDao() == null) {
            return;
        }
        ReportManager.getInstance().stopCheck();
        ArrayList<String> arrayList = new ArrayList<>();
        QueryBuilder<ReportData> queryBuilder = null;
        try {
            try {
                try {
                } catch (Throwable th) {
                    th = th;
                    th.printStackTrace();
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            jL = 0;
        }
        synchronized (ReportManager.mDBSyncObj) {
            try {
                queryBuilder = DBManager.getReportDao().queryBuilder();
                if (queryBuilder != null) {
                    jL = queryBuilder.l();
                    if (ReportManager.getInstance().isDebugging) {
                        Log.e(ReportManager.TAG, "before cursor count = " + jL);
                    }
                    if (jL >= 1000) {
                        DBManager.getReportDao().deleteAll();
                        queryBuilder = DBManager.getReportDao().queryBuilder();
                    }
                } else {
                    jL = 0;
                }
                if (queryBuilder != null) {
                    jL = queryBuilder.l();
                }
                if (ReportManager.getInstance().isDebugging) {
                    Log.e(ReportManager.TAG, "after cursor count = " + jL);
                }
                if (jL <= 0) {
                    ReportManager.getInstance().checkTime();
                    return;
                }
                if (jL < 10 && z) {
                    ReportManager.getInstance().checkTime();
                    return;
                }
                try {
                    ArrayList arrayList2 = new ArrayList();
                    for (ReportData reportData : queryBuilder.f()) {
                        Long id = reportData.getId();
                        long jLongValue = id.longValue();
                        arrayList2.add(id);
                        String method = reportData.getMethod();
                        String strDecryptUrl = ReportUtils.decryptUrl(reportData.getParam());
                        if (com.xiaomi.gamecenter.sdk.web.webview.webkit.a.b.equals(method)) {
                            if (ReportManager.getInstance().isDebugging) {
                                Log.e(ReportManager.TAG, "POST cursor value = " + strDecryptUrl);
                            }
                            arrayList.add(strDecryptUrl);
                        } else {
                            if (ReportManager.getInstance().isDebugging) {
                                Log.e(ReportManager.TAG, "GET cursor value = " + strDecryptUrl);
                            }
                            AutoThreadFactory.AppendTask("_rr_", new InsertRecord(strDecryptUrl, 0, jLongValue), 10);
                        }
                    }
                    if (arrayList.size() > 0) {
                        ReportManager.getInstance().postReport(arrayList);
                        if (arrayList2.size() > 1) {
                            synchronized (ReportManager.mDBSyncObj) {
                                DBManager.getReportDao().deleteByKeyInTx(arrayList2);
                            }
                        }
                    }
                } catch (Throwable th4) {
                    if (ReportManager.getInstance().isDebugging) {
                        th4.printStackTrace();
                    }
                }
            } catch (Throwable th5) {
                th = th5;
                throw th;
            }
        }
    }
}
