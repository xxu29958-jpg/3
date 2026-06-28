package com.xiaomi.gamecenter.sdk.anti.core.reporter;

import android.content.Context;
import com.xiaomi.gamecenter.channel.v1reader.ChannelUtil;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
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
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class InternetReporter {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static ReportResult a(Context context, ReportResult reportResult, UserInfo userInfo, DeviceInfo deviceInfo, GameInfo gameInfo, String str, long j) {
        long jD;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, reportResult, userInfo, deviceInfo, gameInfo, str, new Long(j)}, null, changeQuickRedirect, true, 498, new Class[]{Context.class, ReportResult.class, UserInfo.class, DeviceInfo.class, GameInfo.class, String.class, Long.TYPE}, ReportResult.class);
        if (patchProxyResultProxy.isSupported) {
            return (ReportResult) patchProxyResultProxy.result;
        }
        JSONObject jSONObject = new JSONObject();
        long j2 = 0;
        if (reportResult != null) {
            try {
                jD = reportResult.d();
            } catch (UnsupportedEncodingException | JSONException unused) {
            }
        } else {
            jD = 0;
        }
        jSONObject.put("serviceTimeStamp", jD);
        jSONObject.put("deltaTime", j);
        jSONObject.put("packageName", str);
        if (userInfo != null) {
            j2 = Long.parseLong(userInfo.a());
            jSONObject.put(OneTrackParams.CommonParams.FUID, j2);
            jSONObject.put("openSession", userInfo.c());
            jSONObject.put("openId", userInfo.b());
            jSONObject.put("pi", userInfo.f());
            jSONObject.put("visitor", userInfo.d() ? 1 : 0);
        }
        if (deviceInfo != null) {
            jSONObject.put(ChannelPreference.b, deviceInfo.a());
            jSONObject.put("imsi", deviceInfo.b());
            jSONObject.put("oaid", deviceInfo.c());
            jSONObject.put("deviceNo", deviceInfo.d());
            jSONObject.put(OneTrackParams.CommonParams.UA, deviceInfo.e());
        }
        if (gameInfo != null) {
            jSONObject.put("devAppId", gameInfo.b());
            jSONObject.put("isForceRealName", gameInfo.e());
            jSONObject.put(ChannelPreference.a, ChannelUtil.readChannelId(context));
            jSONObject.put("isSingleSdk", gameInfo.a());
        }
        jSONObject.put("sdkVersion", d.a().j());
        long jCurrentTimeMillis = System.currentTimeMillis();
        jSONObject.put("clientTimeStamp", jCurrentTimeMillis);
        jSONObject.put("sign", URLEncoder.encode(com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(j + str + j2 + jCurrentTimeMillis, (DebugUtils.b() ? "17C6F405FF99S37C" : "9SJ298S78EJSIE8F").getBytes(StandardCharsets.UTF_8))), RSASignature.c));
        String str2 = "p=" + jSONObject;
        Logger.d(MiAntiSDK.a, "report params : " + str2);
        QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(a(), QHttpRequest.RequestMethod.POST, str2.getBytes("UTF-8"), null, true), false);
        if (qHttpResponseA != null && qHttpResponseA.f() == 200) {
            String str3 = new String(qHttpResponseA.a());
            Logger.d(MiAntiSDK.a, "report response : ".concat(str3));
            JSONObject jSONObject2 = new JSONObject(str3);
            ReportResult reportResult2 = new ReportResult(str);
            reportResult2.f(j2);
            reportResult2.a(false);
            reportResult2.a(jSONObject2.optInt("retCode"));
            reportResult2.b(jSONObject2.optInt("limitType"));
            reportResult2.d(System.nanoTime() / 1000000);
            reportResult2.a(jSONObject2.optLong("leftMillis"));
            reportResult2.c(jSONObject2.optLong("serverTimeStamp"));
            reportResult2.e(jSONObject2.optLong("totalMillis"));
            reportResult2.b(reportResult2.h() - reportResult2.b());
            return reportResult2;
        }
        return null;
    }

    private static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 499, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://sdk-anti-addiction-staging.g.mi.srv/migc-anti-addiction/timeReportV2" : "https://sdk-anti-addiction.g.mi.com/migc-anti-addiction/timeReportV2";
    }
}
