package com.xiaomi.gamecenter.sdk.pay;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.MiErrorCode;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.protocol.ProDefine;
import com.xiaomi.gamecenter.sdk.protocol.ServiceToken;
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
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import com.xiaomi.gamecenter.sdk.utils.URLBase64;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class QueryOrderStatusTask implements Runnable {
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context a;
    private String b;
    private QueryOrderCallback c;
    private Handler d = new Handler(Looper.getMainLooper());

    public QueryOrderStatusTask(Context context, String str, QueryOrderCallback queryOrderCallback) {
        this.a = context;
        this.c = queryOrderCallback;
        this.b = str;
    }

    private String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1005, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (DebugUtils.b()) {
            return "http://staging.mis.g.mi.com";
        }
        return "http://mis.g.mi.com" + ProDefine.B;
    }

    private void a(final int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1007, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        this.d.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.pay.QueryOrderStatusTask.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1009, new Class[0], Void.TYPE).isSupported || QueryOrderStatusTask.this.c == null) {
                    return;
                }
                QueryOrderStatusTask.this.c.onError(i);
            }
        });
    }

    private void a(final String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1008, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.d.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.pay.QueryOrderStatusTask.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1010, new Class[0], Void.TYPE).isSupported || QueryOrderStatusTask.this.c == null) {
                    return;
                }
                QueryOrderStatusTask.this.c.queryResult(str);
            }
        });
    }

    @Override // java.lang.Runnable
    public void run() {
        String fuid;
        String uid;
        String sessionId;
        String strA;
        int i;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1006, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        ServiceToken serviceTokenA = ServiceToken.a(MiCommplatform.appInfo.getAppId());
        if (serviceTokenA != null) {
            fuid = serviceTokenA.d();
            uid = String.valueOf(serviceTokenA.h());
            sessionId = serviceTokenA.b();
        } else {
            MiAccountInfo account = MiCommplatform.getInstance().getMiAppInfo().getAccount();
            if (account == null) {
                if (MiCommplatform.getApplicationContext() != null) {
                    Toast.makeText(MiCommplatform.getApplicationContext(), "登录状态异常，请重新登录", 0).show();
                }
                a(MiErrorCode.MI_QUERY_ORDER_ERROR);
                return;
            }
            fuid = ReporterUtils.getFuid();
            uid = account.getUid();
            sessionId = account.getSessionId();
            if (TextUtils.isEmpty(fuid)) {
                if (MiCommplatform.getApplicationContext() != null) {
                    Toast.makeText(MiCommplatform.getApplicationContext(), "游戏服务版本过低", 0).show();
                }
                a(MiErrorCode.MI_QUERY_ORDER_ERROR);
                return;
            }
        }
        HashMap map = new HashMap();
        map.put(ChannelPreference.b, Client.d);
        map.put("imsi", Client.h);
        map.put(OneTrackParams.CommonParams.UA, Client.g);
        map.put("clientType", "android");
        try {
            map.put("carrierInfo", Client.k);
            map.put("openId", uid);
            map.put("uid", fuid);
            map.put("session", sessionId);
        } catch (Exception unused) {
        }
        map.put("channelId", Client.i(this.a));
        map.put("sdkVersion", BuildConfig.m);
        map.put("nonceStr", UUID.randomUUID().toString());
        StringBuilder sb = new StringBuilder();
        sb.append(System.currentTimeMillis());
        String strA2 = "";
        sb.append("");
        map.put("timeStamp", sb.toString());
        map.put("publishChannel", SDKConfig.a);
        map.put("devAppId", MiCommplatform.appInfo.getAppId());
        map.put("cpOrderId", this.b);
        map.put("currentChannel", Client.i(this.a));
        map.put("imeiMD5", Client.f);
        map.put("firstChannel", ChannelPreference.a(this.a, ChannelPreference.a));
        map.put("oaid", Client.getOAID());
        try {
            byte[] bArrA = AESEncryption.a("38464B6C45486561724D415964687A61");
            JSONObject jSONObject = new JSONObject(map);
            Logger.e("milink request :(" + jSONObject.toString());
            strA = URLBase64.a(AESEncryption.a(jSONObject.toString(), bArrA));
        } catch (Exception unused2) {
            strA = "";
        }
        HashMap map2 = new HashMap();
        map2.put("session", sessionId);
        map2.put("uid", fuid);
        map2.put("p", strA);
        try {
            strA2 = HmacSHA1Encryption.a(HyUtils.a(map2) + "&uri=" + ProDefine.B, MiCommplatform.appInfo.getAppKey() + "&key");
        } catch (Exception unused3) {
        }
        map2.put("sign", strA2);
        StringBuilder sb2 = new StringBuilder();
        for (Map.Entry entry : map2.entrySet()) {
            sb2.append((String) entry.getKey());
            sb2.append("=");
            sb2.append((String) entry.getValue());
            sb2.append(com.alipay.sdk.m.s.a.n);
        }
        sb2.substring(0, sb2.length() - 2);
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(a(), QHttpRequest.RequestMethod.POST, sb2.toString().getBytes(), null, false), false);
            if (qHttpResponseA == null) {
                a(MiErrorCode.MI_QUERY_ORDER_ERROR);
                return;
            }
            try {
                String str = new String(URLBase64.a(new String(qHttpResponseA.a())), "UTF-8");
                Logger.e("result", str);
                JSONObject jSONObject2 = new JSONObject(str);
                String strOptString = jSONObject2.optString("sign");
                String strOptString2 = jSONObject2.optString("data");
                String strOptString3 = jSONObject2.optString("errorMsg");
                String strOptString4 = jSONObject2.optString("errcode");
                HashMap map3 = new HashMap();
                map3.put("errcode", strOptString4);
                map3.put("errorMsg", strOptString3);
                map3.put("data", strOptString2);
                Logger.d("data", strOptString2);
                if (!HmacSHA1Encryption.a(HyUtils.a(map3) + "&uri=" + ProDefine.B, MiCommplatform.appInfo.getAppKey() + "&key").equals(strOptString)) {
                    i = MiErrorCode.MI_QUERY_ORDER_ERROR;
                    try {
                        a(MiErrorCode.MI_QUERY_ORDER_ERROR);
                    } catch (Exception unused4) {
                        a(i);
                    }
                } else if ("200".equals(strOptString4)) {
                    a(new JSONObject(new String(AESEncryption.c(URLBase64.a(strOptString2), AESEncryption.a("38464B6C45486561724D415964687A61")), "UTF-8")).optString("status"));
                } else {
                    a(Integer.parseInt(strOptString4));
                }
            } catch (Exception unused5) {
                i = MiErrorCode.MI_QUERY_ORDER_ERROR;
            }
        } catch (Exception unused6) {
            a(MiErrorCode.MI_QUERY_ORDER_ERROR);
        }
    }
}
