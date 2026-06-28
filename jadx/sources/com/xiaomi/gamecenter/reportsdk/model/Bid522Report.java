package com.xiaomi.gamecenter.reportsdk.model;

import android.content.Context;
import android.text.TextUtils;
import com.alipay.sdk.m.s.a;
import com.google.gson.Gson;
import com.google.gson.annotations.SerializedName;
import com.google.gson.reflect.TypeToken;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import java.net.URLEncoder;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class Bid522Report extends BaseReport {
    public String appid;

    @SerializedName(ChannelPreference.b)
    public String bidImei;
    public String channelId;
    public String cpChannel;
    public String md5imei;
    public String mid;

    public Bid522Report(Context context) {
        super(context);
        setAc(OneTrackParams.OneTrackAc.BID522);
        this.bidImei = this.imei;
        this.imei = null;
        this.index = null;
        setType(null);
        this.ext = new EXT();
        this.ext.packageName = context.getPackageName();
    }

    public String getAppid() {
        return this.appid;
    }

    public String getBidImei() {
        return this.bidImei;
    }

    public String getChannelId() {
        return this.channelId;
    }

    public String getCpChannel() {
        return this.cpChannel;
    }

    public String getMd5imei() {
        return this.md5imei;
    }

    public String getMid() {
        return this.mid;
    }

    public void setAppid(String str) {
        this.appid = str;
    }

    public void setBidImei(String str) {
        this.bidImei = str;
    }

    public void setChannelId(String str) {
        this.channelId = str;
    }

    public void setCpChannel(String str) {
        this.cpChannel = str;
    }

    public void setMd5imei(String str) {
        this.md5imei = str;
    }

    public void setMid(String str) {
        this.mid = str;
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
        Map map = (Map) new Gson().fromJson(json, new TypeToken<Map<String, String>>() { // from class: com.xiaomi.gamecenter.reportsdk.model.Bid522Report.1
        }.getType());
        StringBuilder sb = new StringBuilder();
        for (Map.Entry entry : map.entrySet()) {
            if (sb.length() > 0) {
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
