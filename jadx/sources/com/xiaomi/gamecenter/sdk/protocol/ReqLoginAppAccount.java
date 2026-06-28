package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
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
public class ReqLoginAppAccount extends ReqBase {
    private static final String b = Logger.DEF_TAG + ".ReqLoginAppAccount";
    public static ChangeQuickRedirect changeQuickRedirect;
    byte[] a;
    private final Context c;

    public ReqLoginAppAccount(Context context, long j, String str, MiAppEntry miAppEntry) {
        this.a = null;
        this.c = context;
        StringBuilder sb = new StringBuilder("fuid=");
        sb.append(j);
        String str2 = Client.d;
        str2 = TextUtils.isEmpty(str2) ? "" : str2;
        if (miAppEntry != null) {
            sb.append("&devAppId=");
            sb.append(miAppEntry.getNewAppId());
        }
        sb.append("&toke=");
        sb.append(str);
        sb.append("&imei=");
        sb.append(str2);
        sb.append("&sdkVersion=SDK_MI_SP_3.4.7&channel=");
        sb.append(Client.i(context));
        sb.append("&ua=");
        sb.append(Client.g);
        sb.append("&currentChannel=");
        sb.append(Client.i(context));
        sb.append("&imeiMd5=");
        sb.append(Client.f);
        sb.append("&firstChannel=");
        sb.append(ChannelPreference.a(context, ChannelPreference.a));
        sb.append("&oaid=");
        sb.append(Client.getOAID());
        sb.append("&needRealNameInfo=false&needServiceToken=true&needRiskControl=true");
        try {
            String str3 = b;
            Logger.e(str3, "request params before:" + ((Object) sb));
            String str4 = "p=" + URLEncoder.encode(com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(sb.toString(), ProDefine.I.getBytes())), "UTF-8");
            Logger.e(str3, "request params encode after:" + str4);
            this.a = str4.getBytes("UTF-8");
        } catch (Exception unused) {
        }
    }

    public JSONObject a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1049, new Class[0], JSONObject.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONObject) patchProxyResultProxy.result;
        }
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(Constants.b(), QHttpRequest.RequestMethod.POST, this.a, null, true), false);
            if (qHttpResponseA == null) {
                return null;
            }
            return a(qHttpResponseA);
        } catch (Exception unused) {
            return null;
        }
    }
}
