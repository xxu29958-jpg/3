package com.xinyue.sdk.quick;

import android.os.Build;
import com.xiaomi.onetrack.c.y;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class XinyueUserConfig {
    public static final int beta = 1;
    public static final int dev = 0;
    public static final int gold = 2;
    public static final int os = 4;
    public static final int osBeta = 3;
    public String PackageName;
    public String QuickCode;
    public String QuickKey;
    public String XinyueAppId;
    private String deviceXinyue;
    private String deviceId = "";
    public boolean ShowLog = false;
    public int env = 2;

    public String getDeviceBrand() {
        return Build.BRAND;
    }

    public String getDeviceId() {
        return this.deviceId;
    }

    public String getDeviceIdXinyue() {
        return this.deviceXinyue;
    }

    public String getLocal() {
        return Locale.getDefault().toString();
    }

    public String getManufacturer() {
        return Build.MANUFACTURER;
    }

    public String getModel() {
        return Build.MODEL;
    }

    public String getPackageName() {
        return XinyueUser.mActivity.getPackageName();
    }

    public String getSystemName() {
        return Build.VERSION.RELEASE;
    }

    public String getSystemVersion() {
        return a.a("").append(Build.VERSION.SDK_INT).toString();
    }

    public String getUrl() {
        int i = this.env;
        return i != 0 ? i != 1 ? i != 3 ? i != 4 ? "https://gold.xyplay.cn" : "https://os.gold.xyplay.cn" : "https://os.beta.xyplay.cn" : "https://beta.xyplay.cn" : "http://dev.xyplay.cn";
    }

    public void setDeviceId(String str) {
        this.deviceId = str;
    }

    public void setDeviceXinyue(String str) {
        this.deviceXinyue = str;
    }

    public String toJsonString() {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(y.b, this.XinyueAppId);
            jSONObject.put("showLog", this.ShowLog);
            jSONObject.put("env", this.env);
            return jSONObject.toString();
        } catch (JSONException unused) {
            return "";
        }
    }
}
