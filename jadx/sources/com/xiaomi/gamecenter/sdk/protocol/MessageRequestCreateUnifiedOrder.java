package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfo;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.pay.SDKConfig;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.HmacSHA1Encryption;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.URLBase64;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MessageRequestCreateUnifiedOrder {
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context a;
    private String b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private String h;

    public MessageRequestCreateUnifiedOrder(Context context, String str, String str2, MiBuyInfo miBuyInfo) {
        this.a = context;
        this.b = str;
        this.c = str2;
        if (TextUtils.isEmpty(miBuyInfo.getProductCode())) {
            this.d = String.valueOf(miBuyInfo.getAmount() * 100);
            this.e = "-1";
            this.f = "1";
        } else {
            this.e = miBuyInfo.getProductCode();
            this.f = miBuyInfo.getCount() + "";
            this.d = "-1";
        }
        this.g = miBuyInfo.getCpOrderId();
        this.h = miBuyInfo.getCpUserInfo();
    }

    private String b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1033, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://staging.mis.g.mi.com/order-manager/order/v3/createUnifiedOrder" : "https://mis.g.mi.com/order-manager/order/v3/createUnifiedOrder";
    }

    public String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1031, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : a(null);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public String a(String str) {
        String strA;
        String strA2;
        QHttpResponse qHttpResponseA;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1032, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        ServiceToken serviceTokenA = ServiceToken.a(MiCommplatform.appInfo.getAppId());
        if (serviceTokenA == null) {
            return "";
        }
        HashMap map = new HashMap();
        map.put(ChannelPreference.b, Client.d);
        map.put("imsi", Client.h);
        map.put(OneTrackParams.CommonParams.UA, Client.g);
        map.put("clientType", "android");
        try {
            map.put("carrierInfo", Client.k);
        } catch (Exception unused) {
        }
        map.put("channelId", Client.i(this.a));
        map.put("sdkVersion", BuildConfig.m);
        map.put("nonceStr", UUID.randomUUID().toString());
        map.put("timeStamp", System.currentTimeMillis() + "");
        map.put("publishChannel", SDKConfig.a);
        map.put("devAppId", this.b);
        map.put("productCode", this.e);
        map.put("quantity", this.f);
        map.put("feeValue", this.d);
        map.put("cpOrderId", this.g);
        map.put("cpUserInfo", this.h);
        map.put("currentChannel", Client.i(this.a));
        map.put("imeiMD5", Client.f);
        map.put("firstChannel", ChannelPreference.a(this.a, ChannelPreference.a));
        map.put("oaid", Client.getOAID());
        map.put("paymentList", TextUtils.isEmpty(str) ? HyUtils.a(new String[]{"WXWAP", "ALIPAY"}) : HyUtils.a(new String[]{str}));
        map.put("openId", MiCommplatform.appInfo.getAccount().getUid());
        try {
            byte[] bArrA = AESEncryption.a("38464B6C45486561724D415964687A61");
            JSONObject jSONObject = new JSONObject(map);
            Logger.e("milink request :(" + jSONObject.toString());
            strA = URLBase64.a(AESEncryption.a(jSONObject.toString(), bArrA));
        } catch (Exception unused2) {
            strA = "";
        }
        HashMap map2 = new HashMap();
        map2.put("session", MiCommplatform.appInfo.getAccount().getSessionId());
        map2.put("uid", serviceTokenA.d());
        map2.put("p", strA);
        try {
            strA2 = HmacSHA1Encryption.a(HyUtils.a(map2) + "&uri=/order-manager/order/v3/createUnifiedOrder", this.c + "&key");
        } catch (Exception unused3) {
            strA2 = "";
        }
        map2.put("sign", strA2);
        StringBuilder sb = new StringBuilder();
        for (Map.Entry entry : map2.entrySet()) {
            sb.append(((String) entry.getKey()) + "=" + ((String) entry.getValue()) + com.alipay.sdk.m.s.a.n);
        }
        sb.substring(0, sb.length() - 2);
        try {
            qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(b(), QHttpRequest.RequestMethod.POST, sb.toString().getBytes(), null, false), false);
        } catch (Exception unused4) {
        }
        if (qHttpResponseA == null) {
            return "";
        }
        String str2 = new String(URLBase64.a(new String(qHttpResponseA.a())), "UTF-8");
        Logger.e("result", str2);
        JSONObject jSONObject2 = new JSONObject(str2);
        String strOptString = jSONObject2.optString("sign");
        String strOptString2 = jSONObject2.optString("data");
        String strOptString3 = jSONObject2.optString("errorMsg");
        String strOptString4 = jSONObject2.optString("errcode");
        HashMap map3 = new HashMap();
        map3.put("errcode", strOptString4);
        map3.put("errorMsg", strOptString3);
        map3.put("data", strOptString2);
        Logger.d("data", strOptString2);
        if (HmacSHA1Encryption.a(HyUtils.a(map3) + "&uri=/order-manager/order/v3/createUnifiedOrder", this.c + "&key").equals(strOptString)) {
            switch (strOptString4.hashCode()) {
                case 49586:
                    if (strOptString4.equals("200")) {
                        return new String(AESEncryption.c(URLBase64.a(strOptString2), AESEncryption.a("38464B6C45486561724D415964687A61")), "UTF-8");
                    }
                    break;
                case 1596827:
                    if (strOptString4.equals("4010")) {
                        return str2;
                    }
                    break;
                case 1596828:
                    if (strOptString4.equals("4011")) {
                        return str2;
                    }
                    break;
                case 1626618:
                    if (strOptString4.equals("5010")) {
                        return "5010";
                    }
                    break;
            }
        }
        return "";
    }
}
