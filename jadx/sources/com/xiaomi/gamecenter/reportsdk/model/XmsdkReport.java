package com.xiaomi.gamecenter.reportsdk.model;

import android.content.Context;
import android.text.TextUtils;
import cn.thinkingdata.core.router.TRouterMap;
import com.alipay.sdk.m.s.a;
import com.google.gson.Gson;
import com.google.gson.annotations.SerializedName;
import com.google.gson.reflect.TypeToken;
import com.xiaomi.gamecenter.reportsdk.utils.MD5;
import com.xiaomi.gamecenter.reportsdk.utils.TelUtils;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import java.net.URLEncoder;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class XmsdkReport extends BaseReport {
    public String CID;
    public String appid;
    public String cpChannel;
    public String md5imei;
    public String num;
    public String p1;
    public String p2;
    public String step;
    public String uid;

    @SerializedName("time")
    public String wasteTime;

    public XmsdkReport(Context context) {
        super(context);
        setAc(OneTrackParams.OneTrackAc.XMSDK);
        String md5 = MD5.getMD5((this.imei + "_" + this.appid).getBytes());
        int random = TelUtils.getRandom(20);
        int random2 = TelUtils.getRandom(md5.length() - random);
        String strSubstring = md5.substring(random, random + random2);
        String str = random + TRouterMap.DOT + random2;
        setP1(strSubstring);
        setP2(str);
        this.ext = new EXT();
        this.ext.localtime = System.currentTimeMillis() + "";
        this.ext.packageName = context.getPackageName();
    }

    public String getAppid() {
        return this.appid;
    }

    public String getCID() {
        return this.CID;
    }

    public String getCpChannel() {
        return this.cpChannel;
    }

    public String getMd5imei() {
        return this.md5imei;
    }

    public String getNum() {
        return this.num;
    }

    public String getP1() {
        return this.p1;
    }

    public String getP2() {
        return this.p2;
    }

    public String getStep() {
        return this.step;
    }

    public String getUid() {
        return this.uid;
    }

    public String getWasteTime() {
        return this.wasteTime;
    }

    public void setAppid(String str) {
        this.appid = str;
    }

    public void setCID(String str) {
        this.CID = str;
    }

    public void setCpChannel(String str) {
        this.cpChannel = str;
    }

    public void setMd5imei(String str) {
        this.md5imei = str;
    }

    public void setNum(String str) {
        this.num = str;
    }

    public void setP1(String str) {
        this.p1 = str;
    }

    public void setP2(String str) {
        this.p2 = str;
    }

    public void setStep(String str) {
        this.step = str;
    }

    public void setUid(String str) {
        this.uid = str;
    }

    public void setWasteTime(String str) {
        this.wasteTime = str;
    }

    @Override // com.xiaomi.gamecenter.reportsdk.model.BaseReport
    public String toString() {
        Throwable th;
        JSONObject jSONObject;
        String json = toJson();
        try {
            jSONObject = new JSONObject(json);
            try {
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("ext");
                if (jSONObjectOptJSONObject != null) {
                    jSONObject.put("ext", jSONObjectOptJSONObject.toString());
                } else {
                    jSONObject.put("ext", "");
                }
                json = jSONObject.toString();
            } catch (Throwable th2) {
                th = th2;
                if (jSONObject != null) {
                    jSONObject.remove("ext");
                }
                th.printStackTrace();
            }
        } catch (Throwable th3) {
            th = th3;
            jSONObject = null;
        }
        Map map = (Map) new Gson().fromJson(json, new TypeToken<Map<String, String>>() { // from class: com.xiaomi.gamecenter.reportsdk.model.XmsdkReport.1
        }.getType());
        StringBuilder sb = new StringBuilder();
        for (Map.Entry entry : map.entrySet()) {
            if (sb.length() > 0 && !TextUtils.isEmpty((CharSequence) entry.getValue())) {
                sb.append(a.n);
            }
            if (!TextUtils.isEmpty((CharSequence) entry.getValue())) {
                sb.append((String) entry.getKey());
                sb.append("=");
                try {
                    sb.append(URLEncoder.encode((String) entry.getValue(), "UTF-8"));
                } catch (Throwable th4) {
                    sb.append("");
                    th4.printStackTrace();
                }
            }
        }
        return sb.toString();
    }
}
