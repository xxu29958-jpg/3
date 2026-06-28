package com.xiaomi.gamecenter.sdk.milink;

import com.xiaomi.gamecenter.sdk.entry.MemInfo;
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
public class ReqForMemInfo {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static MemInfo a(long j, String str) throws JSONException, UnsupportedEncodingException {
        JSONObject jSONObjectOptJSONObject;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Long(j), str}, null, changeQuickRedirect, true, 978, new Class[]{Long.TYPE, String.class}, MemInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (MemInfo) patchProxyResultProxy.result;
        }
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(a() + "?fuid=" + j + "&token=" + URLEncoder.encode(str, RSASignature.c), QHttpRequest.RequestMethod.GET, null, null, true), false);
            if (qHttpResponseA != null && qHttpResponseA.a() != null) {
                JSONObject jSONObject = new JSONObject(new String(qHttpResponseA.a()));
                if (jSONObject.optInt(com.xiaomi.onetrack.g.a.d) == 200 && (jSONObjectOptJSONObject = jSONObject.optJSONObject("data")) != null) {
                    return new MemInfo(jSONObjectOptJSONObject);
                }
            }
        } catch (Exception unused) {
        }
        return null;
    }

    private static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 979, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return (DebugUtils.b() ? "http://tj-g-vm-staging-migc-bill012.kscn:8085/gamevip" : "https://micro.game.xiaomi.com/gamevip").concat("/api/sdk/user/vip");
    }
}
