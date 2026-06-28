package com.xiaomi.gamecenter.sdk.hy.dj.protocol;

import android.content.Context;
import android.text.TextUtils;
import com.alipay.sdk.m.p.e;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.hy.dj.config.URLConfig;
import com.xiaomi.gamecenter.sdk.hy.dj.http.RequestListener;
import com.xiaomi.gamecenter.sdk.hy.dj.http.RestClient;
import com.xiaomi.gamecenter.sdk.hy.dj.model.AppInfo;
import com.xiaomi.gamecenter.sdk.hy.dj.purchase.FeePurchase;
import com.xiaomi.gamecenter.sdk.hy.dj.purchase.OrderPurchase;
import com.xiaomi.gamecenter.sdk.hy.dj.purchase.Purchase;
import com.xiaomi.gamecenter.sdk.hy.dj.purchase.RepeatPurchase;
import com.xiaomi.gamecenter.sdk.hy.dj.purchase.UnrepeatPurchase;
import com.xiaomi.gamecenter.sdk.hy.dj.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.hy.dj.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.hy.dj.utils.URLBase64;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.protocol.ServiceToken;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.utils.HmacSHA1Encryption;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class PayProtocol {
    public static ChangeQuickRedirect changeQuickRedirect;
    private Purchase a;
    private Context b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private a j;
    private String k;
    private boolean l = false;

    public PayProtocol(Context context, AppInfo appInfo, Purchase purchase) {
        this.b = context;
        this.a = purchase;
        this.c = appInfo.a();
        this.d = appInfo.b();
        this.k = Arrays.toString(appInfo.e());
        if (purchase instanceof UnrepeatPurchase) {
            String strA = ((UnrepeatPurchase) purchase).a();
            this.e = strA;
            if (TextUtils.isEmpty(strA)) {
                throw new IllegalArgumentException("计费代码不能为空");
            }
            this.f = "1";
        }
        if (purchase instanceof RepeatPurchase) {
            RepeatPurchase repeatPurchase = (RepeatPurchase) purchase;
            this.e = repeatPurchase.a();
            this.f = repeatPurchase.b();
            if (TextUtils.isEmpty(this.e)) {
                throw new IllegalArgumentException("计费代码不能为空");
            }
            if (TextUtils.isEmpty(this.f)) {
                this.f = "1";
            }
        }
        if (purchase instanceof FeePurchase) {
            FeePurchase feePurchase = (FeePurchase) purchase;
            this.g = feePurchase.a();
            this.i = feePurchase.b();
            if (TextUtils.isEmpty(this.g)) {
                throw new IllegalArgumentException("金额不能为空");
            }
            this.e = "-1";
        } else {
            this.g = "-1";
        }
        if (purchase instanceof OrderPurchase) {
            OrderPurchase orderPurchase = (OrderPurchase) purchase;
            this.g = orderPurchase.b();
            this.i = orderPurchase.c();
            this.h = orderPurchase.a();
        }
    }

    public void a() {
        String strA;
        String strA2 = "";
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 780, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Map<String, Object> mapB = RestClient.b(this.b);
        mapB.put("devAppId", this.c);
        mapB.put("openId", MiCommplatform.appInfo.getAccount().getUid());
        mapB.put("orderId", this.h);
        try {
            byte[] bArrA = AESEncryption.a("38464B6C45486561724D415964687A61");
            String string = new JSONObject(mapB).toString();
            Logger.d(Logger.DEF_TAG, "查询订单信息入参 = " + string);
            strA = URLBase64.a(AESEncryption.a(string, bArrA));
        } catch (Exception unused) {
            strA = "";
        }
        HashMap map = new HashMap();
        ServiceToken serviceTokenA = ServiceToken.a(MiCommplatform.appInfo.getAppId());
        if (serviceTokenA != null) {
            map.put("session", serviceTokenA.b());
            map.put("uid", serviceTokenA.d());
        }
        map.put("p", strA);
        try {
            String str = HyUtils.a(map) + "&uri=/order-manager/order/v3/queryReceiptStatus";
            Logger.d("signString", str);
            Logger.d(com.alipay.sdk.m.s.a.r, this.d);
            strA2 = HmacSHA1Encryption.a(str, this.d + "&key");
        } catch (Exception unused2) {
        }
        map.put("sign", strA2);
        RestClient.a(URLConfig.b(), map, new RequestListener() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.protocol.PayProtocol.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.hy.dj.http.RequestListener
            public void a(String str2) {
                if (PatchProxy.proxy(new Object[]{str2}, this, changeQuickRedirect, false, 783, new Class[]{String.class}, Void.TYPE).isSupported || PayProtocol.this.l) {
                    return;
                }
                try {
                    String str3 = new String(URLBase64.a(str2), "UTF-8");
                    Logger.d("queryOrder", str3);
                    JSONObject jSONObject = new JSONObject(str3);
                    String strOptString = jSONObject.optString("sign");
                    String strOptString2 = jSONObject.optString("data");
                    String strOptString3 = jSONObject.optString("errorMsg");
                    String strOptString4 = jSONObject.optString("errcode");
                    HashMap map2 = new HashMap();
                    map2.put("errcode", strOptString4);
                    map2.put("errorMsg", strOptString3);
                    map2.put("data", strOptString2);
                    Logger.e("data", strOptString2);
                    if (!HmacSHA1Encryption.a(HyUtils.a(map2) + "&uri=/order-manager/order/v3/queryReceiptStatus", PayProtocol.this.d + "&key").equals(strOptString) || !strOptString4.equals("200")) {
                        PayProtocol.this.j.a(ResultCode.f);
                        return;
                    }
                    String str4 = new String(AESEncryption.c(URLBase64.a(strOptString2), AESEncryption.a("38464B6C45486561724D415964687A61")), "UTF-8");
                    Logger.e("queryOrder onSuccess", str4);
                    PayProtocol.this.j.a(new JSONObject(str4).optString("status"));
                } catch (Exception unused3) {
                    PayProtocol.this.j.a(ResultCode.f);
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.hy.dj.http.RequestListener
            public void b(String str2) {
                if (PatchProxy.proxy(new Object[]{str2}, this, changeQuickRedirect, false, 784, new Class[]{String.class}, Void.TYPE).isSupported || PayProtocol.this.l) {
                    return;
                }
                ReporterUtils.getInstance().report(ResultCode.b);
                PayProtocol.this.j.a();
            }
        });
    }

    public void a(a aVar) {
        this.j = aVar;
    }

    public void a(final String str) {
        String strA;
        String strA2 = "";
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 779, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        Map<String, Object> mapB = RestClient.b(this.b);
        mapB.put("devAppId", this.c);
        mapB.put("openId", MiCommplatform.appInfo.getAccount().getUid());
        mapB.put("payment", str);
        mapB.put("orderId", this.h);
        mapB.put("amount", this.g);
        mapB.put("displayName", this.i);
        mapB.put("tradeType", "WXMWEB");
        try {
            byte[] bArrA = AESEncryption.a("38464B6C45486561724D415964687A61");
            String string = new JSONObject(mapB).toString();
            Logger.d(Logger.DEF_TAG, "交易订单信息入参 = " + string);
            strA = URLBase64.a(AESEncryption.a(string, bArrA));
        } catch (Exception unused) {
            strA = "";
        }
        HashMap map = new HashMap();
        ServiceToken serviceTokenA = ServiceToken.a(MiCommplatform.appInfo.getAppId());
        if (serviceTokenA != null) {
            map.put("session", MiCommplatform.appInfo.getAccount().getSessionId());
            map.put("uid", serviceTokenA.d());
        }
        map.put("p", strA);
        try {
            String str2 = HyUtils.a(map) + "&uri=/order-manager/order/v3/getTransactionData";
            Logger.d("signString", str2);
            Logger.d(com.alipay.sdk.m.s.a.r, this.d);
            strA2 = HmacSHA1Encryption.a(str2, this.d + "&key");
        } catch (Exception unused2) {
        }
        map.put("sign", strA2);
        RestClient.a(URLConfig.a(), map, new RequestListener() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.protocol.PayProtocol.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.hy.dj.http.RequestListener
            public void a(String str3) {
                if (PatchProxy.proxy(new Object[]{str3}, this, changeQuickRedirect, false, 781, new Class[]{String.class}, Void.TYPE).isSupported || PayProtocol.this.l) {
                    return;
                }
                try {
                    String str4 = new String(URLBase64.a(str3), "UTF-8");
                    Logger.d("getPayInfo", str4);
                    JSONObject jSONObject = new JSONObject(str4);
                    String strOptString = jSONObject.optString("sign");
                    String strOptString2 = jSONObject.optString("data");
                    String strOptString3 = jSONObject.optString("errorMsg");
                    String strOptString4 = jSONObject.optString("errcode");
                    HashMap map2 = new HashMap();
                    map2.put("errcode", strOptString4);
                    map2.put("errorMsg", strOptString3);
                    map2.put("data", strOptString2);
                    Logger.d("data", strOptString2);
                    if (!HmacSHA1Encryption.a(HyUtils.a(map2) + "&uri=/order-manager/order/v3/getTransactionData", PayProtocol.this.d + "&key").equals(strOptString) || (!strOptString4.equals("200") && !strOptString4.equals("4012"))) {
                        if (!strOptString4.equals("4013")) {
                            ReporterUtils.getInstance().report(ResultCode.e);
                            PayProtocol.this.j.a(ResultCode.e);
                            return;
                        } else {
                            ReporterUtils.getInstance().report(ResultCode.K);
                            if (PayProtocol.this.j != null) {
                                PayProtocol.this.j.a(SDefine.gb, strOptString3, "");
                                return;
                            }
                            return;
                        }
                    }
                    String str5 = new String(AESEncryption.c(URLBase64.a(strOptString2), AESEncryption.a("38464B6C45486561724D415964687A61")), "UTF-8");
                    if (strOptString4.equals("4012")) {
                        ReporterUtils.getInstance().report(ResultCode.J);
                        if (PayProtocol.this.j != null) {
                            PayProtocol.this.j.a(SDefine.ga, strOptString3, str5);
                            return;
                        }
                        return;
                    }
                    Logger.d("getPayInfo onSuccess", str5);
                    JSONObject jSONObject2 = new JSONObject(str5);
                    String strOptString5 = jSONObject2.optString("schemeUrl");
                    String strOptString6 = jSONObject2.optString("codeUrl");
                    String strOptString7 = jSONObject2.optString("mwebUrl");
                    String strOptString8 = jSONObject2.optString("referer");
                    if ("PAYECO".equals(str)) {
                        JSONObject jSONObject3 = new JSONObject();
                        try {
                            jSONObject3.put("Amount", jSONObject2.optString("Amount"));
                            jSONObject3.put("MerchOrderId", jSONObject2.optString("MerchOrderId"));
                            jSONObject3.put("MerchantId", jSONObject2.optString("MerchantId"));
                            jSONObject3.put("Sign", jSONObject2.optString("Sign"));
                            jSONObject3.put("OrderId", jSONObject2.optString("OrderId"));
                            jSONObject3.put("TradeTime", jSONObject2.optString("TradeTime"));
                            jSONObject3.put(e.g, jSONObject2.optString(e.g));
                            PayProtocol.this.j.a(str, jSONObject3.toString(), (String) null);
                            return;
                        } catch (JSONException unused3) {
                        }
                    }
                    Logger.d("mwebUrl", strOptString7);
                    Logger.d("referer", strOptString8);
                    if (!TextUtils.isEmpty(strOptString5)) {
                        PayProtocol.this.j.a(str, strOptString5, (String) null);
                    } else if (TextUtils.isEmpty(strOptString7)) {
                        PayProtocol.this.j.a(str, strOptString6, (String) null);
                    } else {
                        PayProtocol.this.j.a(str, strOptString7, strOptString8);
                    }
                } catch (Exception unused4) {
                    ReporterUtils.getInstance().report(ResultCode.e);
                    PayProtocol.this.j.a(ResultCode.e);
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.hy.dj.http.RequestListener
            public void b(String str3) {
                if (PatchProxy.proxy(new Object[]{str3}, this, changeQuickRedirect, false, 782, new Class[]{String.class}, Void.TYPE).isSupported || PayProtocol.this.l) {
                    return;
                }
                ReporterUtils.getInstance().report(ResultCode.b);
                PayProtocol.this.j.a();
            }
        });
    }

    public void b() {
        this.l = true;
    }
}
