package com.xiaomi.gamecenter.sdk.statistics;

import android.content.Context;
import android.text.TextUtils;
import com.alipay.sdk.m.s.a;
import com.xiaomi.gamecenter.reportsdk.ReportType;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.LogConfig;
import com.xiaomi.gamecenter.sdk.log.MonitorTagData;
import com.xiaomi.gamecenter.sdk.log.d;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.thread.AppExecutors;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import com.xiaomi.onetrack.OnMainThreadException;
import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public class DataCollectFactory {
    private static final String TAG = "DataCollectFactory";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static volatile boolean hasInit = false;
    private static Context mContext = null;
    private static String sActionOperatorPay = null;
    private static String sAppId = null;
    private static volatile String sClient = "";
    private static int sSdKVersionCodeInt;
    private static String sSdkJarVersion;

    private DataCollectFactory() {
    }

    static /* synthetic */ void access$100(OneTrackNumBean oneTrackNumBean) {
        if (PatchProxy.proxy(new Object[]{oneTrackNumBean}, null, changeQuickRedirect, true, 1100, new Class[]{OneTrackNumBean.class}, Void.TYPE).isSupported) {
            return;
        }
        logMonitorTag(oneTrackNumBean);
    }

    public static String getOaid() throws OnMainThreadException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1091, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : OneTrackManager.getInstance().getOaid(mContext);
    }

    public static void init(Context context, String str, String str2, String str3, int i, String str4) {
        if (PatchProxy.proxy(new Object[]{context, str, str2, str3, new Integer(i), str4}, null, changeQuickRedirect, true, 1090, new Class[]{Context.class, String.class, String.class, String.class, Integer.TYPE, String.class}, Void.TYPE).isSupported) {
            return;
        }
        mContext = context.getApplicationContext();
        sClient = str2;
        sAppId = str;
        sSdkJarVersion = str3;
        sSdKVersionCodeInt = i;
        sActionOperatorPay = str4;
        oneTrackNotInited();
    }

    private static void logMonitorTag(OneTrackNumBean oneTrackNumBean) {
        if (PatchProxy.proxy(new Object[]{oneTrackNumBean}, null, changeQuickRedirect, true, 1099, new Class[]{OneTrackNumBean.class}, Void.TYPE).isSupported) {
            return;
        }
        MonitorTagData monitorTagData = new MonitorTagData(oneTrackNumBean.eventType, BuildConfig.j, oneTrackNumBean.num, LogConfig.b(), LogConfig.f());
        String str = TextUtils.equals(oneTrackNumBean.eventType, OneTrackParams.OneTrackEventType.EVENT_PAY) ? "pay" : "login";
        d.a().b(LogConfig.b(), "", str + a.n + monitorTagData.p().toString());
    }

    public static boolean oneTrackNotInited() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1092, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (hasInit) {
            return false;
        }
        if (mContext == null) {
            return true;
        }
        synchronized (DataCollectFactory.class) {
            if (!hasInit) {
                ReporterUtils.init(mContext, sAppId, sClient, sSdkJarVersion, sSdKVersionCodeInt, sActionOperatorPay);
                try {
                    System.loadLibrary("msaoaidsec");
                } catch (Throwable unused) {
                }
                OneTrackManager.getInstance().addCommonProperty(mContext);
                hasInit = true;
            }
        }
        return false;
    }

    public static void trackClick(final OneTrackEventBean oneTrackEventBean) {
        if (PatchProxy.proxy(new Object[]{oneTrackEventBean}, null, changeQuickRedirect, true, 1095, new Class[]{OneTrackEventBean.class}, Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1101, new Class[0], Void.TYPE).isSupported || DataCollectFactory.oneTrackNotInited()) {
                    return;
                }
                HashMap<String, Object> map = new HashMap<>();
                if (!TextUtils.isEmpty(oneTrackEventBean.clientVersion)) {
                    map.put(OneTrackParams.DataSdkParams.CLIENT_VERSION, oneTrackEventBean.clientVersion);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.fuid)) {
                    map.put(OneTrackParams.CommonParams.FUID, oneTrackEventBean.fuid);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.trackId)) {
                    map.put(OneTrackParams.CommonParams.TRACK_ID, oneTrackEventBean.trackId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.extra)) {
                    map.put(OneTrackParams.CommonParams.EXTRA, oneTrackEventBean.extra);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.lang)) {
                    map.put(OneTrackParams.DataSdkParams.LANG, oneTrackEventBean.lang);
                }
                map.put(OneTrackParams.CommonParams.AC, OneTrackParams.OneTrackAc.GAMESDKSTAT);
                if (!TextUtils.isEmpty(oneTrackEventBean.sdkServiceVersion)) {
                    map.put(OneTrackParams.DataSdkParams.SDK_SERVICE_VERSION, oneTrackEventBean.sdkServiceVersion);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.unionid)) {
                    map.put(OneTrackParams.DataSdkParams.UNIONID, oneTrackEventBean.unionid);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.sdkSessionId)) {
                    map.put(OneTrackParams.DataSdkParams.SDK_SESSIONID, oneTrackEventBean.sdkSessionId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageName)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_NAME, oneTrackEventBean.curpageName);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageId)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_ID, oneTrackEventBean.curpageId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventName)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_NAME, oneTrackEventBean.curpageEventName);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventId)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_ID, oneTrackEventBean.curpageEventId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageItemPos)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_ITEM_POS, oneTrackEventBean.curpageItemPos);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventLoginType)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_LOGIN_TYPE, oneTrackEventBean.curpageEventLoginType);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventPayType)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_PAY_TYPE, oneTrackEventBean.curpageEventPayType);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventErrcode)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_ERR_CODE, oneTrackEventBean.curpageEventErrcode);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventStrategyId)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_STRATEGY_ID, oneTrackEventBean.curpageEventStrategyId);
                }
                map.put("client", DataCollectFactory.sClient);
                map.put("data_type", SDefine.p);
                OneTrackManager.getInstance().track(OneTrackParams.OneTrackEventType.EVENT_CLICK, map);
            }
        });
    }

    public static void trackLive() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1098, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory.4
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1104, new Class[0], Void.TYPE).isSupported || DataCollectFactory.oneTrackNotInited()) {
                    return;
                }
                HashMap<String, Object> map = new HashMap<>();
                map.put("client", DataCollectFactory.sClient);
                map.put(OneTrackParams.CommonParams.AC, OneTrackParams.OneTrackAc.BID522);
                String str = SDefine.p;
                map.put("data_type", SDefine.p);
                if (Client.p) {
                    str = "1";
                }
                map.put("xmsdk_scene", str);
                OneTrackManager.getInstance().track(OneTrackParams.OneTrackEventType.EVENT_OPEN, map);
                ReporterUtils.getInstance().reportLive();
            }
        });
    }

    public static void trackNum(final OneTrackNumBean oneTrackNumBean) {
        if (PatchProxy.proxy(new Object[]{oneTrackNumBean}, null, changeQuickRedirect, true, 1097, new Class[]{OneTrackNumBean.class}, Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                OneTrackManager oneTrackManager;
                String str;
                ReporterUtils reporterUtils;
                ReportType reportType;
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1103, new Class[0], Void.TYPE).isSupported || DataCollectFactory.oneTrackNotInited()) {
                    return;
                }
                HashMap<String, Object> map = new HashMap<>();
                if (!TextUtils.isEmpty(oneTrackNumBean.fuid)) {
                    map.put(OneTrackParams.CommonParams.FUID, oneTrackNumBean.fuid);
                }
                if (!TextUtils.isEmpty(oneTrackNumBean.trackId)) {
                    map.put(OneTrackParams.CommonParams.TRACK_ID, oneTrackNumBean.trackId);
                }
                if (!TextUtils.isEmpty(oneTrackNumBean.extra)) {
                    map.put(OneTrackParams.CommonParams.EXTRA, oneTrackNumBean.extra);
                }
                if (!TextUtils.isEmpty(oneTrackNumBean.exception)) {
                    map.put(OneTrackParams.CommonParams.EXCEPTION, oneTrackNumBean.exception);
                }
                if (!TextUtils.isEmpty(oneTrackNumBean.mid)) {
                    map.put(OneTrackParams.XMSdkParams.MID, oneTrackNumBean.mid);
                }
                if (!TextUtils.isEmpty(oneTrackNumBean.step)) {
                    map.put(OneTrackParams.XMSdkParams.STEP, oneTrackNumBean.step);
                }
                if (!TextUtils.isEmpty(oneTrackNumBean.exStack)) {
                    map.put(OneTrackParams.XMSdkParams.exStack, oneTrackNumBean.exStack);
                }
                if (!TextUtils.isEmpty(oneTrackNumBean.orderId)) {
                    map.put(OneTrackParams.XMSdkParams.ORDERID, oneTrackNumBean.orderId);
                }
                map.put("client", DataCollectFactory.sClient);
                map.put(OneTrackParams.XMSdkParams.NUM, Integer.valueOf(oneTrackNumBean.num));
                map.put(OneTrackParams.CommonParams.AC, OneTrackParams.OneTrackAc.XMSDK);
                map.put("data_type", SDefine.p);
                if (TextUtils.isEmpty(oneTrackNumBean.eventType)) {
                    oneTrackManager = OneTrackManager.getInstance();
                    str = OneTrackParams.OneTrackEventType.EVENT_LOGIN;
                } else {
                    oneTrackManager = OneTrackManager.getInstance();
                    str = oneTrackNumBean.eventType;
                }
                oneTrackManager.track(str, map);
                DataCollectFactory.access$100(oneTrackNumBean);
                String str2 = oneTrackNumBean.eventType;
                str2.hashCode();
                if (str2.equals(OneTrackParams.OneTrackEventType.EVENT_PAY)) {
                    reporterUtils = ReporterUtils.getInstance();
                    reportType = ReportType.PAY;
                } else if (str2.equals(OneTrackParams.OneTrackEventType.EVENT_UPDATE)) {
                    reporterUtils = ReporterUtils.getInstance();
                    reportType = ReportType.UPDATE;
                } else {
                    reporterUtils = ReporterUtils.getInstance();
                    reportType = ReportType.LOGIN;
                }
                reporterUtils.xmsdkReport(reportType, oneTrackNumBean.num, oneTrackNumBean.step, oneTrackNumBean.exStack);
            }
        });
    }

    public static void trackPV(final OneTrackEventBean oneTrackEventBean) {
        if (PatchProxy.proxy(new Object[]{oneTrackEventBean}, null, changeQuickRedirect, true, 1096, new Class[]{OneTrackEventBean.class}, Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1102, new Class[0], Void.TYPE).isSupported || DataCollectFactory.oneTrackNotInited()) {
                    return;
                }
                HashMap<String, Object> map = new HashMap<>();
                if (!TextUtils.isEmpty(oneTrackEventBean.clientVersion)) {
                    map.put(OneTrackParams.DataSdkParams.CLIENT_VERSION, oneTrackEventBean.clientVersion);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.fuid)) {
                    map.put(OneTrackParams.CommonParams.FUID, oneTrackEventBean.fuid);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.trackId)) {
                    map.put(OneTrackParams.CommonParams.TRACK_ID, oneTrackEventBean.trackId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.extra)) {
                    map.put(OneTrackParams.CommonParams.EXTRA, oneTrackEventBean.extra);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.lang)) {
                    map.put(OneTrackParams.DataSdkParams.LANG, oneTrackEventBean.lang);
                }
                map.put(OneTrackParams.CommonParams.AC, OneTrackParams.OneTrackAc.GAMESDKSTAT);
                if (!TextUtils.isEmpty(oneTrackEventBean.sdkServiceVersion)) {
                    map.put(OneTrackParams.DataSdkParams.SDK_SERVICE_VERSION, oneTrackEventBean.sdkServiceVersion);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.unionid)) {
                    map.put(OneTrackParams.DataSdkParams.UNIONID, oneTrackEventBean.unionid);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.sdkSessionId)) {
                    map.put(OneTrackParams.DataSdkParams.SDK_SESSIONID, oneTrackEventBean.sdkSessionId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageName)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_NAME, oneTrackEventBean.curpageName);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageId)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_ID, oneTrackEventBean.curpageId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventName)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_NAME, oneTrackEventBean.curpageEventName);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventId)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_ID, oneTrackEventBean.curpageEventId);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageItemPos)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_ITEM_POS, oneTrackEventBean.curpageItemPos);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventLoginType)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_LOGIN_TYPE, oneTrackEventBean.curpageEventLoginType);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventPayType)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_PAY_TYPE, oneTrackEventBean.curpageEventPayType);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventErrcode)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_ERR_CODE, oneTrackEventBean.curpageEventErrcode);
                }
                if (!TextUtils.isEmpty(oneTrackEventBean.curpageEventStrategyId)) {
                    map.put(OneTrackParams.DataSdkParams.CURPAGE_EVENT_STRATEGY_ID, oneTrackEventBean.curpageEventStrategyId);
                }
                map.put("client", DataCollectFactory.sClient);
                map.put("data_type", SDefine.p);
                OneTrackManager.getInstance().track(OneTrackParams.OneTrackEventType.EVENT_PV, map);
            }
        });
    }

    public static void updateFuid(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1093, new Class[]{String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str)) {
            return;
        }
        OneTrackManager.getInstance().updateFuid(str);
        ReporterUtils.setFuid(str);
    }

    public static void updateTrackId(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1094, new Class[]{String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str)) {
            return;
        }
        OneTrackManager.getInstance().updateTrackId(str);
        ReporterUtils.ChangeIndex(str);
    }
}
