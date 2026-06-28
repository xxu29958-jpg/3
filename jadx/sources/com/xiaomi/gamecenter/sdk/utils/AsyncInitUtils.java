package com.xiaomi.gamecenter.sdk.utils;

import android.text.TextUtils;
import com.loopj.android.http.RequestParams;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.anti.MiAntiConstants;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.bean.AntiMsgInfo;
import com.xiaomi.gamecenter.sdk.anti.core.reporter.HeartBeatTimeReporter;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.entry.SdkServiceUpgradeConfig;
import com.xiaomi.gamecenter.sdk.log.CrashUploader;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import java.io.UnsupportedEncodingException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class AsyncInitUtils {
    private static final String a = "AsyncInitUtils";
    public static ChangeQuickRedirect changeQuickRedirect;

    private static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1743, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://migame-manager-staging.g.mi.srv" : "https://hysdkservice.g.mi.com";
    }

    public static void a(MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{miAppInfo}, null, changeQuickRedirect, true, 1742, new Class[]{MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        QHttpRequest qHttpRequestA = QHttpRequest.a(a() + "/sdkservice/api/sdkconfig/init/v2", QHttpRequest.RequestMethod.POST, b(miAppInfo).getBytes(), RequestParams.APPLICATION_JSON, true);
        qHttpRequestA.a("Authorization", "Basic c2RrOnNka1Bhc3M=");
        QHttpResponse qHttpResponseA = new MiHttpUtils().a(qHttpRequestA, false);
        if (qHttpResponseA == null || qHttpResponseA.f() != 200) {
            return;
        }
        a(qHttpResponseA.a(), miAppInfo);
    }

    public static void a(JSONObject jSONObject, MiAppInfo miAppInfo) {
        AntiMsgInfo antiMsgInfoA;
        AntiMsgInfo antiMsgInfoA2;
        boolean z = false;
        if (PatchProxy.proxy(new Object[]{jSONObject, miAppInfo}, null, changeQuickRedirect, true, 1746, new Class[]{JSONObject.class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        int iOptInt = jSONObject.optInt("retCode");
        if (iOptInt != 200) {
            Logger.e(a, "init request failed " + iOptInt);
            Logger.e(a, String.format("请检查AppId：%s, AppKey：%s, PackageName：与开发者站配置是否一致", miAppInfo.getAppId(), miAppInfo.getAppKey()));
            return;
        }
        MiAntiConstants.b = jSONObject.optBoolean("addiction");
        MiAntiConstants.a = jSONObject.optBoolean("visitor");
        String strOptString = jSONObject.optString("noGamesAfterMillisOfDay");
        if (!TextUtils.isEmpty(strOptString)) {
            MiAntiConstants.d = Long.parseLong(strOptString);
        }
        String strOptString2 = jSONObject.optString("noGamesBeforeMillisOfDay");
        if (!TextUtils.isEmpty(strOptString2)) {
            MiAntiConstants.e = Long.parseLong(strOptString2);
        }
        String strOptString3 = jSONObject.optString("workdayDuration");
        if (!TextUtils.isEmpty(strOptString3)) {
            MiAntiConstants.f = Long.parseLong(strOptString3);
        }
        String strOptString4 = jSONObject.optString("freeDayDuration");
        if (!TextUtils.isEmpty(strOptString4)) {
            MiAntiConstants.g = Long.parseLong(strOptString4);
        }
        MiAntiConstants.c = jSONObject.optBoolean("openSmallJar");
        if (MiAntiConstants.b && MiAntiConstants.c) {
            z = true;
        }
        MiAntiConstants.b = z;
        String strOptString5 = jSONObject.optString("redirectButtonName");
        if (!TextUtils.isEmpty(strOptString5)) {
            MiAntiConstants.h = strOptString5;
        }
        String strOptString6 = jSONObject.optString("redirectUrl");
        if (!TextUtils.isEmpty(strOptString6)) {
            MiAntiConstants.i = strOptString6;
        }
        String strOptString7 = jSONObject.optString("noGamesRemind");
        if (!TextUtils.isEmpty(strOptString7) && (antiMsgInfoA2 = AntiMsgInfo.a(strOptString7)) != null) {
            MiAntiConstants.j = antiMsgInfoA2;
        }
        String strOptString8 = jSONObject.optString("gameCountdownRemind");
        if (!TextUtils.isEmpty(strOptString8) && (antiMsgInfoA = AntiMsgInfo.a(strOptString8)) != null) {
            MiAntiConstants.k = antiMsgInfoA;
        }
        Logger.d(MiAntiSDK.a, "MiAntiConstants.addiction " + MiAntiConstants.b);
        Logger.d(MiAntiSDK.a, "MiAntiConstants.jarEnabled " + MiAntiConstants.c);
        Logger.d(MiAntiSDK.a, "MiAntiConstants.sSupportVisitorMode " + MiAntiConstants.a);
    }

    private static void a(byte[] bArr, MiAppInfo miAppInfo) {
        boolean z = true;
        if (PatchProxy.proxy(new Object[]{bArr, miAppInfo}, null, changeQuickRedirect, true, 1745, new Class[]{byte[].class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        try {
            String str = new String(bArr, "UTF-8");
            Logger.d(a, "parseInitResult: ".concat(str));
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("realNameParamConfigDTO");
            if (jSONObjectOptJSONObject != null) {
                if (jSONObjectOptJSONObject.optInt("reportSwitch") != 1) {
                    z = false;
                }
                HeartBeatTimeReporter.h = z;
                HeartBeatTimeReporter.i = jSONObjectOptJSONObject.optInt("reportInterval");
                HeartBeatTimeReporter.i *= 1000;
            }
            if (jSONObject.optInt("uploadCrashConfig") == 2) {
                CrashUploader.a = false;
            }
            SdkServiceUpgradeConfig.getInstance().parseConfig(jSONObject);
        } catch (UnsupportedEncodingException | JSONException unused) {
        }
    }

    private static String b(MiAppInfo miAppInfo) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miAppInfo}, null, changeQuickRedirect, true, 1744, new Class[]{MiAppInfo.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(ChannelPreference.b, Client.c);
            jSONObject.put("oaid", Client.c());
            jSONObject.put(ChannelPreference.a, Client.i(miAppInfo.getCtx()));
            jSONObject.put(OneTrackParams.CommonParams.UA, Client.g);
            jSONObject.put("sdkVersion", miAppInfo.getSdkVerName());
            jSONObject.put("devAppId", miAppInfo.getAppId());
        } catch (JSONException unused) {
        }
        return jSONObject.toString();
    }
}
