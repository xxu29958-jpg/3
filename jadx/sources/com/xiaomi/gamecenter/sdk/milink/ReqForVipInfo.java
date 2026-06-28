package com.xiaomi.gamecenter.sdk.milink;

import com.xiaomi.gamecenter.sdk.entry.VipInfo;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReqForVipInfo {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static VipInfo a(long j, String str) throws JSONException, UnsupportedEncodingException {
        JSONObject jSONObjectOptJSONObject;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Long(j), str}, null, changeQuickRedirect, true, 980, new Class[]{Long.TYPE, String.class}, VipInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (VipInfo) patchProxyResultProxy.result;
        }
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(a() + "?fuid=" + j + "&token=" + URLEncoder.encode(str, RSASignature.c), QHttpRequest.RequestMethod.GET, null, null, true), false);
            if (qHttpResponseA != null && qHttpResponseA.a() != null) {
                JSONObject jSONObject = new JSONObject(new String(qHttpResponseA.a()));
                if (jSONObject.optInt(com.xiaomi.onetrack.g.a.d) == 200 && (jSONObjectOptJSONObject = jSONObject.optJSONObject("data")) != null) {
                    return new VipInfo(jSONObjectOptJSONObject);
                }
            }
        } catch (Exception unused) {
        }
        return null;
    }

    private static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 981, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://tj-g-vm-staging-migc-bill014.kscn/vip/api/sdk/user/level" : "https://micro.game.xiaomi.com/migcvip/api/sdk/user/level";
    }
}
