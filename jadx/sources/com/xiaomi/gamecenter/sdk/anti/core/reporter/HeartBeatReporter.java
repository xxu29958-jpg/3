package com.xiaomi.gamecenter.sdk.anti.core.reporter;

import android.content.Context;
import com.loopj.android.http.RequestParams;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.anti.core.d;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class HeartBeatReporter {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static ReportResult a(Context context, int i, ReportResult reportResult, UserInfo userInfo, DeviceInfo deviceInfo, GameInfo gameInfo, String str) {
        long jD;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, new Integer(i), reportResult, userInfo, deviceInfo, gameInfo, str}, null, changeQuickRedirect, true, 479, new Class[]{Context.class, Integer.TYPE, ReportResult.class, UserInfo.class, DeviceInfo.class, GameInfo.class, String.class}, ReportResult.class);
        if (patchProxyResultProxy.isSupported) {
            return (ReportResult) patchProxyResultProxy.result;
        }
        JSONObject jSONObject = new JSONObject();
        long j = 0;
        if (reportResult != null) {
            try {
                jD = reportResult.d();
            } catch (Exception unused) {
                return null;
            }
        } else {
            jD = 0;
        }
        jSONObject.put("lastServerTimeStamp", jD);
        jSONObject.put("heartbeatType", i);
        jSONObject.put("packageName", str);
        if (userInfo != null) {
            j = Long.parseLong(userInfo.a());
            jSONObject.put(OneTrackParams.CommonParams.FUID, j);
            jSONObject.put("di", j);
            jSONObject.put("openSession", userInfo.c());
            jSONObject.put("pi", userInfo.f());
            jSONObject.put("visitor", userInfo.d() ? 2 : 0);
        }
        if (deviceInfo != null) {
            jSONObject.put(ChannelPreference.b, deviceInfo.a());
            jSONObject.put("imsi", deviceInfo.b());
            jSONObject.put("oaid", deviceInfo.c());
            jSONObject.put("deviceNo", deviceInfo.d());
            jSONObject.put(OneTrackParams.CommonParams.UA, deviceInfo.e());
        }
        if (gameInfo != null) {
            jSONObject.put("gameId", gameInfo.b());
        }
        jSONObject.put("sdkVersion", d.a().j());
        jSONObject.put("clientTimeStamp", System.currentTimeMillis());
        jSONObject.put("sign", com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(j + jSONObject.optString("gameId") + jSONObject.optString("openSession") + jSONObject.optLong("lastServerTimeStamp"), (DebugUtils.b() ? "17C6F405FF99S37C" : "9SJ298S78EJSIE8F").getBytes(StandardCharsets.UTF_8))));
        String string = jSONObject.toString();
        Logger.d(HeartBeatTimeReporter.a, "report params : " + string);
        QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(a(), QHttpRequest.RequestMethod.POST, string.getBytes(StandardCharsets.UTF_8), RequestParams.APPLICATION_JSON, true), false);
        if (qHttpResponseA == null) {
            return null;
        }
        Logger.d(HeartBeatTimeReporter.a, "report response code : " + qHttpResponseA.f());
        if (qHttpResponseA.f() != 200) {
            return null;
        }
        String str2 = new String(qHttpResponseA.a());
        Logger.d(HeartBeatTimeReporter.a, "report response : ".concat(str2));
        JSONObject jSONObject2 = new JSONObject(str2);
        ReportResult reportResult2 = new ReportResult();
        reportResult2.a(jSONObject2.optInt(com.xiaomi.onetrack.g.a.d));
        reportResult2.c(jSONObject2.optLong("serverTimeStamp"));
        reportResult2.a(str);
        Logger.i(HeartBeatTimeReporter.a, "heart beat rsp : " + reportResult2.a());
        Logger.i(HeartBeatTimeReporter.a, "heart beat rsp : " + jSONObject2.optString("message"));
        return reportResult2;
    }

    private static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 480, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://sdk-anti-addiction-staging.g.mi.srv/behavior/heartbeatV2" : "https://sdk-anti-addiction.g.mi.com/behavior/heartbeatV2";
    }
}
