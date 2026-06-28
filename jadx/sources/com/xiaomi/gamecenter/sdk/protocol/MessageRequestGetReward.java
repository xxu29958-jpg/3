package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import com.xiaomi.onetrack.c.y;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class MessageRequestGetReward {
    public static ChangeQuickRedirect changeQuickRedirect;
    private static final String f = Logger.DEF_TAG + ".MessageRequestGetReward";
    private Context a;
    private String b;
    private String c;
    private String d;
    private String e;

    public MessageRequestGetReward(Context context, String str, String str2, int i, String str3) {
        this.a = context;
        this.b = str2;
        this.c = str;
        this.d = String.valueOf(i);
        this.e = str3;
    }

    private String b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1035, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        DebugUtils.b();
        return "https://mis.migc.xiaomi.com/api/biz/game/launch";
    }

    public String a() {
        QHttpResponse qHttpResponseA;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1034, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        HashMap map = new HashMap();
        String str = Client.d;
        map.put(y.b, this.c);
        map.put("channelId", Client.i(this.a));
        map.put("launchFrom", this.b);
        map.put(ChannelPreference.b, str);
        map.put("imsi", Client.h);
        try {
            map.put(OneTrackParams.CommonParams.UA, URLEncoder.encode(Client.g, RSASignature.c));
        } catch (UnsupportedEncodingException unused) {
        }
        map.put("vc", this.d);
        map.put("vn", this.e);
        map.put("sdkVersion", BuildConfig.m);
        map.put("oaid", Client.getOAID());
        StringBuilder sb = new StringBuilder();
        for (Map.Entry entry : map.entrySet()) {
            sb.append(((String) entry.getKey()) + "=" + ((String) entry.getValue()) + com.alipay.sdk.m.s.a.n);
        }
        sb.substring(0, sb.length() - 2);
        try {
            qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(b(), QHttpRequest.RequestMethod.POST, sb.toString().getBytes(), null, false), false);
        } catch (Exception unused2) {
        }
        if (qHttpResponseA == null) {
            return "";
        }
        String str2 = new String(qHttpResponseA.a());
        if (!TextUtils.isEmpty(str2)) {
            Logger.e(f, "getServiceToken:".concat(str2));
            return str2;
        }
        return "";
    }
}
