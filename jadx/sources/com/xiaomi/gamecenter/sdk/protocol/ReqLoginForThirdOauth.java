package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import java.net.URLEncoder;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReqLoginForThirdOauth extends ReqBase {
    private static final String b = Logger.DEF_TAG + ".ReqLoginForThirdOauth";
    public static ChangeQuickRedirect changeQuickRedirect;
    String a;
    private final Context c;

    public ReqLoginForThirdOauth(Context context, int i, String str, String str2, String str3, boolean z) {
        this.a = "";
        this.c = context;
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder("accountType=");
        sb.append(Constants.a());
        sb.append("?");
        sb2.append(i);
        if (!TextUtils.isEmpty(str)) {
            sb2.append("&code=");
            sb2.append(str);
        }
        if (!TextUtils.isEmpty(str2)) {
            sb2.append("&openid=");
            sb2.append(str2);
        }
        if (!TextUtils.isEmpty(str3)) {
            sb2.append("&accessToken=");
            sb2.append(str3);
        }
        sb2.append("&isSaveSt=");
        sb2.append(z);
        sb2.append("&appid=2000202&channelId=");
        sb2.append(Client.i(context));
        sb2.append("&sdkVersion=SDK_MI_SP_3.4.7&devAppid=");
        sb2.append(MiCommplatform.appInfo.getAppId());
        sb2.append("&oaid=");
        sb2.append(Client.e(context));
        sb2.append("&ua=");
        sb2.append(Client.g);
        try {
            String strA = com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(sb2.toString(), ProDefine.I.getBytes()));
            sb.append("p=");
            sb.append(URLEncoder.encode(strA, "UTF-8"));
        } catch (Exception unused) {
        }
        this.a = sb.toString();
        Logger.d(b, "Menu Info request=" + ((Object) sb));
    }

    public JSONObject a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1050, new Class[0], JSONObject.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONObject) patchProxyResultProxy.result;
        }
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(this.a, QHttpRequest.RequestMethod.GET, null, null, true), false);
            if (qHttpResponseA == null) {
                return null;
            }
            return a(qHttpResponseA);
        } catch (Exception unused) {
            return null;
        }
    }
}
