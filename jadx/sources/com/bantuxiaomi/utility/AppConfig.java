package com.bantuxiaomi.utility;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class AppConfig {
    private static final String c = "AppConfig";
    private static AppConfig d = null;
    private Context e;
    private boolean f = false;
    private boolean g = false;
    private int h = 0;
    private int i = 0;
    private String j = SDefine.p;
    private String k = SDefine.p;
    private String l = "";
    private String m = "";
    private String n = com.bantuxiaomi.a.a.a;
    private String o = "0.0.1";
    private String p = "";
    private int q = 0;
    private String r = "1";
    private String s = "";
    private String t = "游戏还未正式开服，请关注游戏官网了解开服详情";
    private Boolean u = false;
    public HashMap<String, String> a = new HashMap<>();
    public HashMap<String, List<String>> b = new HashMap<>();

    public static AppConfig getInstance() {
        if (d == null) {
            d = new AppConfig();
        }
        return d;
    }

    public void init(Context ctx) {
        this.e = ctx;
        c.a(ctx);
        String strTrim = getConfigValue("product_code").trim();
        if (!TextUtils.isEmpty(strTrim)) {
            this.l = strTrim;
        }
        String strTrim2 = getConfigValue("product_key").trim();
        if (!TextUtils.isEmpty(strTrim2)) {
            this.m = strTrim2;
        }
        try {
            this.r = k.a(String.valueOf(String.valueOf(System.currentTimeMillis())) + String.valueOf((int) (Math.random() * 100000.0d)));
        } catch (Exception e) {
            e.printStackTrace();
        }
        try {
            this.q = this.e.getPackageManager().getPackageInfo(this.e.getPackageName(), 0).versionCode;
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        try {
            String configValue = getConfigValue("channel_type");
            if (!TextUtils.isEmpty(configValue)) {
                this.i = Integer.parseInt(configValue.trim());
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        this.j = getConfigValue("check_version").trim();
        this.k = getConfigValue("uid_prefix").trim();
        this.k = this.k.equalsIgnoreCase(SDefine.p) ? "" : this.k;
        String configValue2 = getConfigValue(String.valueOf(k.a()) + "_server_ip_config");
        if (!TextUtils.isEmpty(configValue2)) {
            this.s = configValue2.trim();
        }
    }

    private void a() {
        String configProductCode = getConfigValue("product_code").trim();
        if (!TextUtils.isEmpty(configProductCode)) {
            this.l = configProductCode;
        }
        String configProductKey = getConfigValue("product_key").trim();
        if (!TextUtils.isEmpty(configProductKey)) {
            this.m = configProductKey;
        }
        try {
            this.r = k.a(String.valueOf(String.valueOf(System.currentTimeMillis())) + String.valueOf((int) (Math.random() * 100000.0d)));
        } catch (Exception e) {
            e.printStackTrace();
        }
        try {
            this.q = this.e.getPackageManager().getPackageInfo(this.e.getPackageName(), 0).versionCode;
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        try {
            String xmlChannelType = getConfigValue("channel_type");
            if (!TextUtils.isEmpty(xmlChannelType)) {
                this.i = Integer.parseInt(xmlChannelType.trim());
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        this.j = getConfigValue("check_version").trim();
        this.k = getConfigValue("uid_prefix").trim();
        this.k = this.k.equalsIgnoreCase(SDefine.p) ? "" : this.k;
        String xmlServerIp = getConfigValue(String.valueOf(k.a()) + "_server_ip_config");
        if (!TextUtils.isEmpty(xmlServerIp)) {
            this.s = xmlServerIp.trim();
        }
    }

    public void setIsLandScape(boolean isLandScape) {
        this.f = isLandScape;
    }

    public boolean isLandScape() {
        return this.f;
    }

    public void setDebugMode(boolean debugMode) {
        this.g = debugMode;
    }

    public boolean getDebugMode() {
        return this.g;
    }

    public int getNetType() {
        return this.h;
    }

    public void setNetType(int netType) {
        this.h = netType;
    }

    public String getProductCode() {
        if (TextUtils.isEmpty(this.l)) {
            Log.e(c, "getProductCode return empty error");
        }
        return this.l;
    }

    public void setProductCode(String productCode) {
        this.l = productCode;
    }

    public String getProductKey() {
        if (TextUtils.isEmpty(this.m)) {
            Log.e(c, "getProductKey return empty error");
        }
        return this.m;
    }

    public void setProductKey(String productKey) {
        this.m = productKey;
    }

    public String getSdkVersion() {
        return this.n;
    }

    public void setSdkVersion(String sdkVersion) {
        this.n = sdkVersion;
    }

    public String getSdkSubVersion() {
        return this.o;
    }

    public void setSdkSubVersion(String sdkSubVersion) {
        this.o = sdkSubVersion;
    }

    public String getChannelSdkVersion() {
        return this.p;
    }

    public void setChannelSdkVersion(String channelSdkVersion) {
        this.p = channelSdkVersion;
    }

    public String getSessionID() {
        return this.r;
    }

    public int getProductVersionCode() {
        return this.q;
    }

    public int getChannelType() {
        return this.i;
    }

    public int getCheckChannelType() {
        if (getInstance().getConfigValue("noSendCPChannelCode").equals("1")) {
            return 0;
        }
        return this.i;
    }

    public Boolean isCheckVersion() {
        return Boolean.valueOf("1".equals(this.j));
    }

    public String getUidPrefix() {
        return this.k;
    }

    public String getServerIPConfigURL() {
        return this.s;
    }

    public String getColseServerMsg() {
        return this.t;
    }

    public void setCloseServerMsg(String colseServerMsg) {
        this.t = colseServerMsg;
    }

    public Boolean getIsCloseServer() {
        return this.u;
    }

    public void setIsCloseServer(Boolean isCloseServer) {
        this.u = isCloseServer;
    }

    public String getConfigValue(String configKey) {
        if (this.a.get(configKey) != null) {
            return this.a.get(configKey);
        }
        h.a(c, String.valueOf(configKey) + "参数不存在");
        return "";
    }

    @Deprecated
    public void setShowExistDialog(boolean dialogShow) {
    }

    @Deprecated
    public boolean isShowExistDialog() {
        return false;
    }

    public List<String> getAPIServers() {
        List<String> list = new ArrayList<>();
        String serverConfigName = String.valueOf(k.b()) + "_server_config";
        if (this.b.containsKey(serverConfigName) && this.b.get(serverConfigName) != null) {
            return this.b.get(serverConfigName);
        }
        return list;
    }

    public void addConfigValue(String key, String value) {
        if (this.a.containsKey(key)) {
            this.a.remove(key);
        }
        this.a.put(key, value);
    }

    public void addConfigArrays(String key, List<String> arrays) {
        if (this.b.containsKey(key)) {
            this.b.remove(key);
        }
        this.b.put(key, arrays);
    }

    public String getOaid() {
        return "".equals(d.getConfigValue("channel_oaid")) ? d.getConfigValue("plugin_oaid") : d.getConfigValue("channel_oaid");
    }

    public String getOaidwithSDK(Context c2) {
        return SDefine.p;
    }

    public String getAndroidIDwithSDK(Context c2) {
        return SDefine.p;
    }

    public int getResId(String name, String defType) {
        return this.e.getResources().getIdentifier(name, defType, this.e.getPackageName());
    }
}
