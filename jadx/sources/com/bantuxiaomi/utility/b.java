package com.bantuxiaomi.utility;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.ex.ExUtils;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.onetrack.b.l;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;
import org.json.JSONObject;

/* JADX INFO: compiled from: ApiRequestUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class b {
    private static final String a = "BaseLib ARU";

    private static String b(HashMap<String, String> params) {
        List<String> keys = new ArrayList<>(params.keySet());
        Collections.sort(keys);
        String prestr = "";
        for (int i = 0; i < keys.size(); i++) {
            String key = keys.get(i);
            String value = params.get(key);
            if (i == keys.size() - 1) {
                prestr = String.valueOf(prestr) + key + "=" + value;
            } else {
                prestr = String.valueOf(prestr) + key + "=" + value + com.alipay.sdk.m.s.a.n;
            }
        }
        return prestr;
    }

    public static String a(Context ctx, HashMap<String, Object> mapParams) {
        if (ctx == null) {
            Log.e(a, "ga context is null, return");
            return "";
        }
        JSONObject jsonObj = new JSONObject();
        try {
            jsonObj.put("channel_code", AppConfig.getInstance().getChannelType());
            jsonObj.put(l.m, 1);
            jsonObj.put(com.bantuxiaomi.a.a.g, 1);
            jsonObj.put("device_os", 1);
            jsonObj.put("device_os_v", 1);
            jsonObj.put("device_name", 1);
            jsonObj.put(ChannelPreference.b, 1);
            jsonObj.put(OneTrackParams.XMSdkParams.MID, 1);
            jsonObj.put("gameName", k.b(ctx));
            jsonObj.put("sdk_v", AppConfig.getInstance().getSdkVersion());
            jsonObj.put("sdk_sub_v", AppConfig.getInstance().getSdkSubVersion());
            jsonObj.put("channel_sdk_v", AppConfig.getInstance().getChannelSdkVersion());
            jsonObj.put("product_v", AppConfig.getInstance().getProductVersionCode());
            jsonObj.put("session_id", AppConfig.getInstance().getSessionID());
            jsonObj.put("debug", AppConfig.getInstance().getDebugMode() ? 1 : 0);
            jsonObj.put("screen_height", 1);
            jsonObj.put("screen_width", 1);
            jsonObj.put("dpi", 1);
            jsonObj.put("net_type", 1);
            jsonObj.put("time", System.currentTimeMillis());
            jsonObj.put("package_name", ctx.getPackageName());
            jsonObj.put("sign_md5", k.a(ctx));
            if (!jsonObj.has("oaid")) {
                jsonObj.put("oaid", 1);
            }
            for (String key : mapParams.keySet()) {
                jsonObj.put(key, mapParams.get(key));
            }
        } catch (Exception ex) {
            Log.e(a, "ga Exception");
            ExUtils.printThrowableInfo(ex);
        }
        String jsonStr = jsonObj.toString();
        String result = "";
        try {
            SecretKeySpec secretKeySpec = new SecretKeySpec(AppConfig.getInstance().getProductKey().getBytes(), "DES");
            Cipher cipher = Cipher.getInstance(e.a);
            cipher.init(1, secretKeySpec);
            result = d.a(cipher.doFinal(jsonStr.getBytes()));
            if (result == null || TextUtils.isEmpty(result)) {
                Log.e(a, "ga error, productKey = " + AppConfig.getInstance().getProductKey());
                return result;
            }
            return result;
        } catch (Exception ex2) {
            Log.e(a, "ga des Exception = " + ex2.getMessage());
            ExUtils.printThrowableInfo(ex2);
            return result;
        }
    }

    public static String a(HashMap<String, String> mapSign) {
        String signRet = k.a(String.valueOf(b(mapSign)) + com.alipay.sdk.m.s.a.n + AppConfig.getInstance().getProductKey());
        if (TextUtils.isEmpty(signRet)) {
            Log.e(a, "gs error sRet = " + signRet + ", productKey = " + AppConfig.getInstance().getProductKey());
        }
        return signRet;
    }
}
