package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.reportsdk.DeviceInfoProvider;
import com.xiaomi.gamecenter.reportsdk.ReportManager;
import com.xiaomi.gamecenter.reportsdk.ReportType;
import com.xiaomi.gamecenter.reportsdk.model.Bid522Report;
import com.xiaomi.gamecenter.reportsdk.model.EXT;
import com.xiaomi.gamecenter.reportsdk.model.XmsdkReport;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.LogConfig;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.thread.AppExecutors;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReporterUtils {
    private static ReporterUtils b;
    private static String c;
    public static ChangeQuickRedirect changeQuickRedirect;
    private static String d;
    private static String e;
    private static String f;
    private static String g;
    private static String h;
    private static String i;
    private Context a;

    private ReporterUtils(Context context) {
        this.a = context;
        h = MD5.c(UUID.randomUUID().toString().getBytes());
    }

    public static String ChangeIndex(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1944, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            str = MD5.c(UUID.randomUUID().toString().getBytes());
        }
        h = str;
        return h;
    }

    static /* synthetic */ String a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1951, new Class[]{String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : b(str);
    }

    private static String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1950, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            String str2 = Client.c;
            if (!TextUtils.isEmpty(str2)) {
                jSONObject.put(ChannelPreference.b, str2);
            }
            if (!TextUtils.isEmpty(str)) {
                jSONObject.put(OneTrackParams.XMSdkParams.MID, str);
            }
            if (jSONObject.length() > 0) {
                return new String(jSONObject.toString().getBytes());
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    public static String getFuid() {
        return i;
    }

    public static ReporterUtils getInstance() {
        return b;
    }

    public static String getsIndex() {
        return h;
    }

    public static void init(Context context, String str, String str2, String str3, int i2, String str4) {
        if (PatchProxy.proxy(new Object[]{context, str, str2, str3, new Integer(i2), str4}, null, changeQuickRedirect, true, 1943, new Class[]{Context.class, String.class, String.class, String.class, Integer.TYPE, String.class}, Void.TYPE).isSupported) {
            return;
        }
        if (b == null) {
            ReportManager.Init(context.getApplicationContext(), true, new DeviceInfoProvider() { // from class: com.xiaomi.gamecenter.sdk.utils.ReporterUtils.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // com.xiaomi.gamecenter.reportsdk.DeviceInfoProvider
                public String getDeviceInfo(String str5) {
                    PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str5}, this, changeQuickRedirect, false, 1952, new Class[]{String.class}, String.class);
                    if (patchProxyResultProxy.isSupported) {
                        return (String) patchProxyResultProxy.result;
                    }
                    str5.hashCode();
                    switch (str5) {
                        case "ua":
                            return Client.g;
                        case "ver":
                            return String.valueOf(Client.o);
                        case "imei":
                            return Client.c;
                        default:
                            return "";
                    }
                }
            });
            ReportManager.getInstance().setDebug(DebugUtils.b());
            ReportManager.getInstance().forceSendReport();
            b = new ReporterUtils(context);
        }
        c = str;
        d = str2;
        e = str3;
        f = String.valueOf(i2);
        g = str4;
    }

    public static void setFuid(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1942, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        i = str;
        LogConfig.a(Long.valueOf(Long.parseLong(str)));
    }

    public void report(int i2) {
        if (PatchProxy.proxy(new Object[]{new Integer(i2)}, this, changeQuickRedirect, false, 1945, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i2).build());
    }

    public void report(final int i2, final String str) {
        if (PatchProxy.proxy(new Object[]{new Integer(i2), str}, this, changeQuickRedirect, false, 1946, new Class[]{Integer.TYPE, String.class}, Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.ReporterUtils.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1953, new Class[0], Void.TYPE).isSupported || DataCollectFactory.oneTrackNotInited()) {
                    return;
                }
                try {
                    XmsdkReport xmsdkReport = new XmsdkReport(ReporterUtils.this.a);
                    xmsdkReport.setAppid(ReporterUtils.c);
                    xmsdkReport.setNum(i2 + "");
                    xmsdkReport.setClient(ReporterUtils.d);
                    xmsdkReport.setUid(ReporterUtils.i);
                    xmsdkReport.setCID(Client.i(ReporterUtils.this.a));
                    xmsdkReport.setCpChannel(Client.i(ReporterUtils.this.a));
                    xmsdkReport.setMd5imei(Client.f);
                    xmsdkReport.ver = ReporterUtils.e;
                    xmsdkReport.index = ReporterUtils.h;
                    if (TextUtils.isEmpty(xmsdkReport.imei)) {
                        xmsdkReport.imei = Client.d;
                    }
                    if (!TextUtils.isEmpty(Client.getOAID())) {
                        xmsdkReport.setOaid(Client.c());
                    }
                    xmsdkReport.setStep(str);
                    EXT ext = xmsdkReport.getExt();
                    if (ext != null) {
                        ext.from = ReporterUtils.g;
                    }
                    xmsdkReport.send();
                } catch (Exception unused) {
                }
            }
        });
    }

    public void reportLive() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1947, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            Bid522Report bid522Report = new Bid522Report(this.a);
            bid522Report.setAppid(c);
            bid522Report.ver = e;
            bid522Report.setChannelId(Client.i(this.a));
            bid522Report.setCpChannel(Client.i(this.a));
            bid522Report.setClient(d);
            if (TextUtils.isEmpty(bid522Report.imei)) {
                bid522Report.imei = Client.d;
            }
            if (!TextUtils.isEmpty(Client.getOAID())) {
                bid522Report.setOaid(Client.c());
            }
            bid522Report.setMd5imei(Client.f);
            EXT ext = bid522Report.getExt();
            if (ext != null) {
                ext.from = g;
                ext.code = Client.p ? "1" : SDefine.p;
            }
            bid522Report.send();
        } catch (Exception unused) {
        }
    }

    public void xmsdkReport(int i2, String str) {
        if (PatchProxy.proxy(new Object[]{new Integer(i2), str}, this, changeQuickRedirect, false, 1948, new Class[]{Integer.TYPE, String.class}, Void.TYPE).isSupported) {
            return;
        }
        xmsdkReport(ReportType.LOGIN, i2, str, null);
    }

    public void xmsdkReport(final ReportType reportType, final int i2, final String str, final String str2) {
        if (PatchProxy.proxy(new Object[]{reportType, new Integer(i2), str, str2}, this, changeQuickRedirect, false, 1949, new Class[]{ReportType.class, Integer.TYPE, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.ReporterUtils.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1954, new Class[0], Void.TYPE).isSupported || DataCollectFactory.oneTrackNotInited()) {
                    return;
                }
                try {
                    XmsdkReport xmsdkReport = new XmsdkReport(ReporterUtils.this.a);
                    xmsdkReport.setClient(ReporterUtils.d);
                    if (!TextUtils.isEmpty(str)) {
                        xmsdkReport.setStep(str);
                    }
                    xmsdkReport.ver = ReporterUtils.e;
                    if (TextUtils.isEmpty(xmsdkReport.imei)) {
                        xmsdkReport.imei = Client.d;
                    }
                    if (!TextUtils.isEmpty(ReporterUtils.c)) {
                        xmsdkReport.setAppid(ReporterUtils.c);
                    }
                    if (!TextUtils.isEmpty(ReporterUtils.i)) {
                        xmsdkReport.setUid(ReporterUtils.i);
                    }
                    String strI = Client.i(ReporterUtils.this.a);
                    xmsdkReport.setCID(strI);
                    xmsdkReport.setCpChannel(strI);
                    ReportType reportType2 = reportType;
                    if (reportType2 == null) {
                        reportType2 = ReportType.LOGIN;
                    }
                    xmsdkReport.setType(reportType2);
                    String str3 = Client.f;
                    if (!TextUtils.isEmpty(str3)) {
                        xmsdkReport.setMd5imei(str3);
                    }
                    if (!TextUtils.isEmpty(Client.getOAID())) {
                        xmsdkReport.setOaid(Client.c());
                    }
                    if (i2 != -1) {
                        xmsdkReport.setNum(i2 + "");
                    }
                    xmsdkReport.index = ReporterUtils.h;
                    xmsdkReport.jarver = ReporterUtils.f;
                    EXT ext = xmsdkReport.getExt();
                    if (ext != null) {
                        String strA = ReporterUtils.a(ReporterUtils.i);
                        if (!TextUtils.isEmpty(strA)) {
                            ext.sext = strA;
                        }
                        ext.packageName = ReporterUtils.this.a.getPackageName();
                        ext.from = ReporterUtils.g;
                    }
                    if (!TextUtils.isEmpty(str2)) {
                        ext.exStack = str2;
                    }
                    xmsdkReport.send();
                } catch (Exception unused) {
                }
            }
        });
    }
}
