package com.xiaomi.gamecenter.reportsdk.model;

import android.content.Context;
import android.text.TextUtils;
import com.alipay.sdk.m.s.a;
import com.google.gson.Gson;
import com.google.gson.annotations.SerializedName;
import com.google.gson.reflect.TypeToken;
import com.xiaomi.gamecenter.reportsdk.DeviceInfoProvider;
import com.xiaomi.gamecenter.reportsdk.ReportManager;
import com.xiaomi.gamecenter.reportsdk.ReportType;
import com.xiaomi.gamecenter.reportsdk.utils.TelUtils;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import java.net.URLEncoder;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class BaseReport {
    public String ac;
    public String carrier;
    public String client;
    public EXT ext;

    @SerializedName("3gmac")
    public String gmac;

    @SerializedName("IMEI")
    public String imei;
    public String index;
    public String jarver;
    public String noaid;
    public ReportType type = ReportType.STATISTICS;
    public String ua;
    public String udid;
    public String uuid;
    public String ver;

    public BaseReport(Context context) {
        DeviceInfoProvider deviceInfoProvider = ReportManager.getInstance().getDeviceInfoProvider();
        if (deviceInfoProvider != null) {
            this.ver = deviceInfoProvider.getDeviceInfo("ver");
            this.imei = deviceInfoProvider.getDeviceInfo(ChannelPreference.b);
            this.carrier = deviceInfoProvider.getDeviceInfo(OneTrackParams.CommonParams.CARRIER);
            this.gmac = deviceInfoProvider.getDeviceInfo("gmac");
            this.ua = deviceInfoProvider.getDeviceInfo(OneTrackParams.CommonParams.UA);
        }
        this.index = TelUtils.getRandomIndex();
        this.jarver = TelUtils.versionCode + "";
    }

    public String getAc() {
        return this.ac;
    }

    public String getClient() {
        return this.client;
    }

    public EXT getExt() {
        return this.ext;
    }

    public String getOaid() {
        return this.noaid;
    }

    public ReportType getType() {
        return this.type;
    }

    public String getUdid() {
        return this.udid;
    }

    public String getUuid() {
        return this.uuid;
    }

    public void send() {
        ReportManager.getInstance().sendReport(this);
    }

    public void setAc(String str) {
        this.ac = str;
    }

    public void setClient(String str) {
        this.client = str;
    }

    public void setExt(EXT ext) {
        this.ext = ext;
    }

    public void setOaid(String str) {
        this.noaid = str;
    }

    public void setType(ReportType reportType) {
        this.type = reportType;
    }

    public void setUdid(String str) {
        this.udid = str;
    }

    public void setUuid(String str) {
        this.uuid = str;
    }

    public String toJson() {
        return new Gson().toJson(this);
    }

    public String toString() {
        Map map = (Map) new Gson().fromJson(toJson(), new TypeToken<Map<String, String>>() { // from class: com.xiaomi.gamecenter.reportsdk.model.BaseReport.1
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
                } catch (Throwable th) {
                    sb.append("");
                    th.printStackTrace();
                }
            }
        }
        return sb.toString();
    }
}
