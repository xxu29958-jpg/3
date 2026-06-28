package com.xiaomi.gamecenter.reportsdk;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.reportsdk.db.DBManager;
import com.xiaomi.gamecenter.reportsdk.db.ReportData;
import com.xiaomi.gamecenter.reportsdk.log.ReportLog;
import com.xiaomi.gamecenter.reportsdk.model.BaseReport;
import com.xiaomi.gamecenter.reportsdk.model.XmsdkReport;
import com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory;
import com.xiaomi.gamecenter.reportsdk.utils.ReportThreadPool;
import com.xiaomi.gamecenter.reportsdk.utils.ReportUtils;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReportManager {
    public static long DELAY_LOOP_TIME = 60000;
    public static String GET_URL = "https://data.game.xiaomi.com/1px.gif?";
    public static final String GET_URL_TEST = "http://tj-g-vm-staging-live-acc010.kscn:8101/1px.gif?";
    public static final int MAX_REPORT_COUNT = 10;
    public static final int METHOD_GET = 0;
    public static final int METHOD_POST = 1;
    public static int MSG_FORCE_SEND_REPORT = 48;
    public static final String POST_URL = "https://data.game.xiaomi.com/p.do";
    public static final String REPORT_VERSION = "report_sdk_1.0.1";
    public static final String TAG = "ReportManager";
    public static boolean isCTAluseable;
    public static ReportManager mInstance;
    public Context ctx;
    public DeviceInfoProvider deviceInfoProvider;
    public boolean isDebugging = false;
    public ReportDBObserver mDBObserver;
    public Handler mHandler;
    public ReportLog mReportLog;
    public HandlerThread mReportThread;
    public static final Object mDBSyncObj = new Object();
    public static String[] SYNCUPLOADAC = {OneTrackParams.OneTrackAc.BID522, OneTrackParams.OneTrackAc.XMSDK, ReportAction.XM_CLIENT};

    public ReportManager(Context context) {
        this.ctx = context;
        try {
            HandlerThread handlerThread = new HandlerThread("gamecenter_report");
            this.mReportThread = handlerThread;
            handlerThread.start();
            this.mHandler = new Handler(this.mReportThread.getLooper()) { // from class: com.xiaomi.gamecenter.reportsdk.ReportManager.1
                @Override // android.os.Handler
                public void handleMessage(Message message) {
                    super.handleMessage(message);
                    if (ReportManager.MSG_FORCE_SEND_REPORT == message.what) {
                        ReportManager.getInstance().triggerDbObserverChange(false);
                    }
                }
            };
        } catch (Throwable th) {
            th.printStackTrace();
        }
        DBManager.init(context);
        this.mDBObserver = new ReportDBObserver(context);
        this.mReportLog = new ReportLog(context, "report.log");
    }

    public static void Init(Context context) {
        if (mInstance == null) {
            mInstance = new ReportManager(context);
        }
    }

    public static void Init(Context context, boolean z, DeviceInfoProvider deviceInfoProvider) {
        if (mInstance == null) {
            ReportManager reportManager = new ReportManager(context);
            mInstance = reportManager;
            reportManager.deviceInfoProvider = deviceInfoProvider;
            if (z) {
                reportManager.triggerDbObserverChange(false);
            }
        }
    }

    public static ReportManager getInstance() {
        return mInstance;
    }

    private String report_string_post(ArrayList<String> arrayList) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("uid", ReportBaseParams.getInstance().uid);
            jSONObject.put("os", ReportBaseParams.getInstance().os);
            jSONObject.put("app_version", ReportBaseParams.getInstance().version_name);
            JSONArray jSONArray = new JSONArray();
            jSONObject.put("content", jSONArray);
            for (int i = 0; i < arrayList.size(); i++) {
                if (!TextUtils.isEmpty(arrayList.get(i))) {
                    jSONArray.put(i, new JSONObject(arrayList.get(i)));
                }
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        if (this.isDebugging) {
            Log.e("report_string_post", jSONObject.toString());
        }
        return jSONObject.toString();
    }

    public static ArrayList<String> spiltReportToJson(String str) {
        ArrayList<String> arrayList = new ArrayList<>();
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("content")) {
                return null;
            }
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("content");
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                arrayList.add(jSONArrayOptJSONArray.getJSONObject(i).toString());
            }
            return arrayList;
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void triggerDbObserverChange(boolean z) {
        ReportDBObserver reportDBObserver = this.mDBObserver;
        if (reportDBObserver != null) {
            reportDBObserver.onChange(z);
        }
    }

    public void checkTime() {
        Handler handler = this.mHandler;
        if (handler != null) {
            if (handler.hasMessages(MSG_FORCE_SEND_REPORT)) {
                this.mHandler.removeMessages(MSG_FORCE_SEND_REPORT);
            }
            this.mHandler.sendEmptyMessageDelayed(MSG_FORCE_SEND_REPORT, DELAY_LOOP_TIME);
        }
    }

    public void forceSendReport() {
        Handler handler = this.mHandler;
        if (handler != null) {
            if (handler.hasMessages(MSG_FORCE_SEND_REPORT)) {
                this.mHandler.removeMessages(MSG_FORCE_SEND_REPORT);
            }
            this.mHandler.sendEmptyMessage(MSG_FORCE_SEND_REPORT);
        }
    }

    public DeviceInfoProvider getDeviceInfoProvider() {
        return this.deviceInfoProvider;
    }

    public boolean isDebug() {
        return this.isDebugging;
    }

    public boolean isSyncUpload(String str) {
        for (String str2 : SYNCUPLOADAC) {
            if (str.equals(str2)) {
                return true;
            }
        }
        return false;
    }

    public void postReport(ArrayList<String> arrayList) {
        AutoThreadFactory.AppendTask("_rr_", new InsertRecord(report_string_post(arrayList), 1, -1L), 1);
    }

    public void release() {
        if (this.mDBObserver != null) {
            this.mDBObserver = null;
        }
    }

    public ReportLog reportLog() {
        return this.mReportLog;
    }

    public void saveReport(Report report) {
        if (report == null) {
            return;
        }
        saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.b, report.getParamsToJSON(this.ctx), false);
    }

    public long saveReportToDB(String str, String str2, boolean z) {
        long jInsert = -1;
        try {
            ReportData reportData = new ReportData(null, str, ReportUtils.encryptUrl(str2));
            synchronized (mDBSyncObj) {
                jInsert = DBManager.getReportDao().insert(reportData);
            }
            if (this.isDebugging) {
                Log.e(TAG, "save data:" + str + "<<>>" + str2);
            }
            ReportDBObserver reportDBObserver = this.mDBObserver;
            if (reportDBObserver != null && z) {
                reportDBObserver.onChange(true);
            }
            return jInsert;
        } catch (Throwable th) {
            th.printStackTrace();
            return jInsert;
        }
    }

    public void sendReport(Report report) {
        if (report == null) {
            return;
        }
        ReportType type = report.getType();
        if (this.isDebugging) {
            Log.e(TAG, "type=" + type);
        }
        String client = report.getClient();
        if (type == ReportType.VIEW && !TextUtils.equals(client, ReportClient.TRACK)) {
            saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.b, report.getParamsToJSON(this.ctx), true);
        } else if (isCTAluseable) {
            saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, report.getParamsToString(this.ctx), false);
        } else {
            AutoThreadFactory.AppendTask("_rr_", new InsertRecord(report.getParamsToString(this.ctx), 0, -1L), 1);
        }
    }

    public synchronized void sendReport(ReportType reportType, String str, final int i, final String str2, final String str3, final ReportDataCreator reportDataCreator) throws Throwable {
        Throwable th;
        try {
            try {
            } catch (Throwable th2) {
                th = th2;
                th = th;
            }
        } catch (Throwable th3) {
            th = th3;
        }
        if (isSyncUpload(str)) {
            try {
            } catch (Throwable th4) {
                th = th4;
            }
            if (!isCTAluseable) {
                if (reportType == ReportType.JARCRASH) {
                    saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.b, reportDataCreator.createReportData(str3).toJson(), true);
                    forceSendReport();
                } else {
                    Runnable runnable = new Runnable() { // from class: com.xiaomi.gamecenter.reportsdk.ReportManager.2
                        @Override // java.lang.Runnable
                        public void run() {
                            BaseReport baseReportCreateReportData = reportDataCreator.createReportData(str3);
                            if (baseReportCreateReportData instanceof XmsdkReport) {
                                ((XmsdkReport) baseReportCreateReportData).setUid(str2);
                            }
                            String string = baseReportCreateReportData.toString();
                            long jSaveReportToDB = ReportManager.this.saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, string, false);
                            if (jSaveReportToDB < 0) {
                                return;
                            }
                            InsertRecord insertRecord = new InsertRecord(string, 0, i, jSaveReportToDB);
                            insertRecord.setUid(str2);
                            insertRecord.setMid(str3);
                            insertRecord.run();
                        }
                    };
                    if (i == 1 || i == 4142 || i == 20) {
                        ReportThreadPool.getInstance().executeHighPriority(runnable);
                    } else {
                        AutoThreadFactory.AppendTask(runnable);
                    }
                }
                throw th;
            }
            saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, reportDataCreator.createReportData(str3).toString(), false);
        } else {
            saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.b, reportDataCreator.createReportData(str3).toJson(), true);
        }
    }

    public void sendReport(BaseReport baseReport) {
        int i;
        XmsdkReport xmsdkReport;
        if (baseReport == null) {
            return;
        }
        ReportType type = baseReport.getType();
        if (this.isDebugging) {
            Log.e(TAG, "type=" + type);
        }
        if (!isSyncUpload(baseReport.getAc())) {
            saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.b, baseReport.toJson(), true);
            return;
        }
        if (isCTAluseable) {
            saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, baseReport.toString(), false);
            return;
        }
        if (type == ReportType.JARCRASH) {
            saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.b, baseReport.toJson(), true);
            forceSendReport();
            return;
        }
        if (!(baseReport instanceof XmsdkReport) || (xmsdkReport = (XmsdkReport) baseReport) == null) {
            i = -1;
        } else {
            try {
                i = Integer.parseInt(xmsdkReport.getNum());
            } catch (NumberFormatException unused) {
                i = -1;
            }
        }
        int i2 = i;
        if (getInstance().isDebug()) {
            Log.e(TAG, "sendReport: " + i2);
        }
        long jSaveReportToDB = saveReportToDB(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, baseReport.toString(), false);
        if (jSaveReportToDB < 0) {
            return;
        }
        AutoThreadFactory.AppendTask("_rr_", new InsertRecord(baseReport.toString(), 0, i2, jSaveReportToDB), 1);
    }

    public void setCTAUseable(boolean z) {
        isCTAluseable = z;
    }

    public void setDebug(boolean z) {
        this.isDebugging = z;
        if (z) {
            GET_URL = GET_URL_TEST;
        }
    }

    public void stopCheck() {
        Handler handler = this.mHandler;
        if (handler == null || !handler.hasMessages(MSG_FORCE_SEND_REPORT)) {
            return;
        }
        this.mHandler.removeMessages(MSG_FORCE_SEND_REPORT);
    }

    public void syncReport() {
        triggerDbObserverChange(true);
    }
}
