package com.bantuxiaomi.net;

import android.annotation.TargetApi;
import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.support.annotation.Nullable;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.Extend;
import com.bantuxiaomi.User;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.LevelNode;
import com.bantuxiaomi.entity.OrderInfo;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.utility.AppConfig;
import com.bantuxiaomi.utility.d;
import com.bantuxiaomi.utility.f;
import com.bantuxiaomi.utility.k;
import com.game.apkverify.Check;
import com.loopj.android.http.RequestParams;
import com.quickjoy.lib.jkhttp.HttpClient;
import com.quickjoy.lib.jkhttp.Parameter;
import com.quickjoy.lib.jkhttp.Request;
import com.quickjoy.lib.jkhttp.Response;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.onetrack.b.l;
import com.xiaomi.onetrack.c.j;
import cz.msebera.android.httpclient.client.config.CookieSpecs;
import cz.msebera.android.httpclient.client.methods.HttpPost;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: ApiRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static final String d = k.b(new StringBuilder(String.valueOf(System.currentTimeMillis())).toString());
    protected HttpClient a;
    private int b = 0;
    private List<String> c = new ArrayList();

    public a() {
        this.a = null;
        this.a = new HttpClient.Builder().connectTimeout(5000).readTimeout(5000).build();
    }

    private Response a(String apiUrl, b[] params) throws Exception {
        Response res = null;
        Exception ex = null;
        boolean successRes = false;
        if (this.c.size() == 0) {
            a();
        }
        int currentServerIndex = this.b;
        while (true) {
            if (currentServerIndex != this.b && currentServerIndex % this.c.size() == this.b) {
                break;
            }
            String requestUrl = String.valueOf(this.c.get(currentServerIndex % this.c.size())) + apiUrl;
            try {
                Parameter.Builder paramBuild = new Parameter.Builder();
                for (int i = 0; i < 3; i++) {
                    paramBuild.addParameter(params[i].a, params[i].b);
                }
                Request request = new Request.Builder().url(requestUrl).parameter(paramBuild.build()).post().build();
                res = this.a.newCall(request).excute();
                if (res.isSuccessful()) {
                    try {
                        new ApiResult(res);
                        successRes = true;
                    } catch (Exception e) {
                    }
                }
            } catch (Exception e2) {
                ex = e2;
            }
            if (!successRes) {
                currentServerIndex++;
            } else {
                this.b = currentServerIndex;
                break;
            }
        }
        if (successRes) {
            return res;
        }
        throw new Exception(ex);
    }

    private Response b(String eventCode) throws Exception {
        String productCode = AppConfig.getInstance().getProductCode();
        String postUrl = String.valueOf(AppConfig.getInstance().getConfigValue("dataPut")) + "/msg/p?product_code=" + productCode + "&device_id=1&channel_code=" + AppConfig.getInstance().getChannelType() + "&eventCode=" + URLEncoder.encode(eventCode) + "&eventParams=";
        Log.d(com.bantuxiaomi.a.a.k, "httpPostForMsg: " + postUrl);
        Request request = new Request.Builder().url(postUrl).post().build();
        return this.a.newCall(request).excute();
    }

    public static void a(Context context, String eventName, String eventParams, @Nullable String deviceID) throws Exception {
        if (AppConfig.getInstance().getConfigValue("parent_channelcode").equals("134")) {
            if (deviceID == null) {
                deviceID = "";
            }
            Extend.getInstance().callFunctionWithParams((Activity) context, 219, eventName, eventParams, deviceID);
            return;
        }
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL("https://event.quickapi.net/put").openConnection();
        String productCode = AppConfig.getInstance().getProductCode();
        String str = (deviceID == null || deviceID.isEmpty()) ? "1" : deviceID;
        String uid = User.getInstance().getUserInfo() != null ? User.getInstance().getUserInfo().getUID() : "";
        try {
            httpURLConnection.setRequestMethod(HttpPost.METHOD_NAME);
            httpURLConnection.setRequestProperty("Content-Type", RequestParams.APPLICATION_JSON);
            httpURLConnection.setConnectTimeout(MiHttpUtils.a);
            httpURLConnection.setReadTimeout(MiHttpUtils.a);
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setDoInput(true);
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(l.m, "qk_android");
            jSONObject.put("deviceId", str);
            jSONObject.put("channelCode", new StringBuilder(String.valueOf(AppConfig.getInstance().getChannelType())).toString());
            jSONObject.put("sessionId", d);
            jSONObject.put("productCode", productCode);
            jSONObject.put("uid", uid);
            jSONObject.put(j.b, eventName);
            jSONObject.put("eventParams", eventParams);
            String string = jSONObject.toString();
            Throwable th = null;
            try {
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(httpURLConnection.getOutputStream());
                try {
                    bufferedOutputStream.write(string.getBytes("UTF-8"));
                    bufferedOutputStream.flush();
                    bufferedOutputStream.close();
                    httpURLConnection.getResponseCode();
                } catch (Throwable th2) {
                    try {
                        bufferedOutputStream.close();
                        throw th2;
                    } catch (Throwable th3) {
                        th = th2;
                        th = th3;
                        if (th == null) {
                            throw th;
                        }
                        if (th != th) {
                            th.addSuppressed(th);
                        }
                    }
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } finally {
            httpURLConnection.disconnect();
        }
    }

    private Response a(Context context, String action, HashMap<String, String> map, boolean isGateWay) throws Exception {
        String productCode = AppConfig.getInstance().getProductCode();
        f.a(context);
        map.put("productCode", productCode);
        map.put("action", action);
        map.put("channelCode", new StringBuilder().append(AppConfig.getInstance().getChannelType()).toString());
        map.put("time", new StringBuilder().append(System.currentTimeMillis()).toString());
        map.put("sdkVersion", AppConfig.getInstance().getSdkVersion());
        map.put("channelVersion", AppConfig.getInstance().getChannelSdkVersion());
        map.put("gameVersion", "1");
        map.put("deviceId", "1");
        map.put("sign", k.a(map));
        if (isGateWay) {
            Request request = new Request.Builder().url(k.a(String.valueOf(AppConfig.getInstance().getConfigValue("dataPut")) + "/api/gateway", map)).get().build();
            return this.a.newCall(request).excute();
        }
        Request request2 = new Request.Builder().url(k.a(String.valueOf(AppConfig.getInstance().getConfigValue("dataPut")) + "/api/getData", map)).get().build();
        return this.a.newCall(request2).excute();
    }

    private static Response c() throws Exception {
        return null;
    }

    private static String b(Context context, String action, HashMap<String, String> map) {
        String DataAPI = String.valueOf(AppConfig.getInstance().getConfigValue("dataPut")) + "/api/gateway";
        String productCode = AppConfig.getInstance().getProductCode();
        f.a(context);
        map.put("productCode", productCode);
        map.put("action", action);
        map.put("channelCode", new StringBuilder().append(AppConfig.getInstance().getChannelType()).toString());
        map.put("time", new StringBuilder().append(System.currentTimeMillis()).toString());
        map.put("sdkVersion", AppConfig.getInstance().getSdkVersion());
        map.put("channelVersion", AppConfig.getInstance().getChannelSdkVersion());
        map.put("gameVersion", "1");
        map.put("deviceId", "1");
        map.put("sign", k.a(map));
        return k.a(DataAPI, map);
    }

    public final void a() {
        this.c.clear();
        this.c.addAll(AppConfig.getInstance().getAPIServers());
        String serverApiConfig = AppConfig.getInstance().getServerIPConfigURL();
        if (!TextUtils.isEmpty(serverApiConfig) && serverApiConfig.startsWith("http")) {
            String serverIPConfigUrl = String.valueOf(serverApiConfig) + "/" + AppConfig.getInstance().getProductCode() + "-" + String.valueOf(AppConfig.getInstance().getChannelType()) + ".html";
            try {
                Request request = new Request.Builder().url(serverIPConfigUrl).get().build();
                JSONArray jsArrServer = this.a.newCall(request).excute().asJsonArray();
                for (int i = jsArrServer.length() - 1; i >= 0; i--) {
                    this.c.add(0, jsArrServer.getString(i));
                }
            } catch (Exception e) {
                ExUtils.printThrowableInfo(e);
            }
        }
    }

    private ApiResult<JSONObject> c(Context ctx) throws Exception {
        HashMap<String, Object> map = new HashMap<>();
        map.put("os_language", 1);
        map.put("ismobiledevice", 1);
        map.put(ChannelPreference.b, 1);
        map.put("imsi", 1);
        map.put("wifimac", 1);
        map.put("country_code", 1);
        map.put("bluetooth_mac", "");
        map.put("gameName", k.d(ctx));
        map.put("push_token", "");
        map.put("is_jailbroken", 1);
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v1/api/init", params);
        return new ApiResult<>(res);
    }

    private static ApiResult<JSONObject> d(Context ctx) throws Exception {
        f deviceInfo = f.a(ctx);
        HashMap<String, String> map = new HashMap<>();
        map.put("os_language", deviceInfo.e());
        map.put("country_code", deviceInfo.f());
        map.put("ismobiledevice", new StringBuilder().append(deviceInfo.m()).toString());
        map.put("dmiid", d.a(deviceInfo.g().getBytes()));
        map.put("imiid", d.a(deviceInfo.h().getBytes()));
        map.put("wmcid", d.a(deviceInfo.i().getBytes()));
        map.put("bt_mac", "");
        map.put("push_token", "");
        map.put("is_jailbroken", new StringBuilder().append(deviceInfo.q()).toString());
        map.put("channel_code", new StringBuilder().append(AppConfig.getInstance().getChannelType()).toString());
        map.put(l.m, "1");
        map.put(com.bantuxiaomi.a.a.g, deviceInfo.a());
        map.put("device_os", deviceInfo.c());
        map.put("device_os_v", deviceInfo.d());
        map.put("device_name", deviceInfo.b());
        map.put("qkmid", SDefine.p);
        map.put("gameName", k.b(ctx));
        map.put("sdk_v", AppConfig.getInstance().getSdkVersion());
        map.put("sdk_sub_v", AppConfig.getInstance().getSdkSubVersion());
        map.put("channel_sdk_v", AppConfig.getInstance().getChannelSdkVersion());
        map.put("product_v", new StringBuilder().append(AppConfig.getInstance().getProductVersionCode()).toString());
        map.put("session_id", AppConfig.getInstance().getSessionID());
        map.put("debug", new StringBuilder().append(AppConfig.getInstance().getDebugMode() ? 1 : 0).toString());
        map.put("screen_height", new StringBuilder().append(deviceInfo.o()).toString());
        map.put("screen_width", new StringBuilder().append(deviceInfo.n()).toString());
        map.put("dpi", new StringBuilder().append(deviceInfo.p()).toString());
        map.put("net_type", new StringBuilder().append(AppConfig.getInstance().getNetType()).toString());
        map.put("time", new StringBuilder().append(System.currentTimeMillis()).toString());
        map.put("package_name", ctx.getPackageName());
        map.put("sign_md5", k.a(ctx));
        map.put("oaid", AppConfig.getInstance().getOaid());
        return new ApiResult<>((Response) null);
    }

    public final Response b() throws Exception {
        String cdnString = AppConfig.getInstance().getConfigValue("trueNameCheck");
        if (cdnString.equals("")) {
            cdnString = "http://configcdn.quicksdk.net";
        }
        String realNameConfig = String.valueOf(cdnString) + "/" + AppConfig.getInstance().getProductCode() + "/" + String.valueOf(AppConfig.getInstance().getChannelType()) + ".html";
        Log.d(com.bantuxiaomi.a.a.k, "realNameConfig: " + realNameConfig);
        Request request = new Request.Builder().url(realNameConfig).get().build();
        return this.a.newCall(request).excute();
    }

    public final ApiResult<JSONObject> b(Context ctx, String uid, String userName, String token) throws Exception {
        HashMap<String, Object> map = new HashMap<>();
        map.put("uid", uid);
        map.put("user_name", userName);
        map.put("token", token);
        map.put("oaid", AppConfig.getInstance().getOaidwithSDK(ctx));
        map.put("androidid", AppConfig.getInstance().getAndroidIDwithSDK(ctx));
        String check_time = String.valueOf(System.currentTimeMillis());
        map.put("check_time", check_time);
        if (new File(String.valueOf(ctx.getApplicationInfo().nativeLibraryDir) + File.separator + "libqkcheck.so").exists()) {
            try {
                String certificates = Check.getAPKCharacteristic(ctx, String.valueOf(uid) + check_time);
                int lenth = 32 - certificates.length();
                String myString = "";
                for (int i = 0; i < lenth; i++) {
                    myString = String.valueOf(myString) + SDefine.p;
                }
                map.put("certificates", String.valueOf(myString) + certificates);
                String[] signInfo = Check.getSignInfo(ctx);
                map.put("signSubject", signInfo[0]);
                map.put("signIssuer", signInfo[1]);
                map.put("signMd5", signInfo[2]);
                map.put("sign_sha1", signInfo[3]);
            } catch (Exception e) {
                Log.e(com.bantuxiaomi.a.a.k, e.toString());
            }
        } else {
            map.put("certificates", com.bantuxiaomi.a.a.i);
            map.put("signSubject", "");
            map.put("signIssuer", "");
            map.put("signMd5", "");
            map.put("sign_sha1", "");
        }
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        StringBuilder sbAppend = new StringBuilder("od :  ").append(AppConfig.getInstance().getOaidwithSDK(ctx)).append(" id:").append(AppConfig.getInstance().getAndroidIDwithSDK(ctx)).append("  ei:");
        String strA = k.a(ctx, "im");
        if (strA.isEmpty()) {
            if (!(ctx.checkSelfPermission("android.permission.READ_PHONE_STATE") == 0) || Build.VERSION.SDK_INT >= 29) {
                strA = SDefine.p;
            } else {
                strA = ((TelephonyManager) ctx.getSystemService("phone")).getImei();
                k.a(ctx, "IM", strA);
            }
        }
        Log.d(com.bantuxiaomi.a.a.k, sbAppend.append(strA).toString());
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/users/checkLogin", params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> a(Context ctx, String uid, String userName, GameRoleInfo roleInfo) throws Exception {
        HashMap<String, String> map = new HashMap<>();
        map.put("uid", uid);
        map.put("username", userName);
        map.put("serverID", roleInfo.getServerID());
        map.put("serverName", roleInfo.getServerName());
        map.put("gameRoleName", roleInfo.getGameRoleName());
        map.put("gameRoleID", roleInfo.getGameRoleID());
        map.put("gameRoleBalance", roleInfo.getGameBalance());
        map.put("vipLevel", roleInfo.getVipLevel());
        map.put("gameRoleLevel", roleInfo.getGameRoleLevel());
        map.put("partyName", roleInfo.getPartyName());
        map.put("partyId", roleInfo.getPartyId());
        map.put("roleCreateTime", roleInfo.getRoleCreateTime());
        map.put("gameRoleGender", roleInfo.getGameRoleGender());
        map.put("gameRolePower", roleInfo.getGameRolePower());
        map.put("partyRoleId", roleInfo.getPartyRoleId());
        map.put("partyRoleName", roleInfo.getPartyRoleName());
        map.put("professionId", roleInfo.getProfessionId());
        map.put("profession", roleInfo.getProfession());
        if (AppConfig.getInstance().getConfigValue("stopDataCount").equals("1")) {
            HashMap<String, Object> mapR = new HashMap<>();
            for (String key : map.keySet()) {
                mapR.put(key, map.get(key));
            }
            String json_data = com.bantuxiaomi.utility.b.a(ctx, mapR);
            String productCode = AppConfig.getInstance().getProductCode();
            HashMap<String, String> mapSign = new HashMap<>();
            mapSign.put("product_code", productCode);
            mapSign.put("json_data", json_data);
            String sign = com.bantuxiaomi.utility.b.a(mapSign);
            b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
            Response res = a("/v1/users/updateGameRoleInfo", params);
            return new ApiResult<>(res);
        }
        Response res2 = a(ctx, SDefine.km, map, true);
        return new ApiResult<>(res2);
    }

    public final ApiResult<JSONObject> a(Context ctx, UserInfo userInfo, String action) throws Exception {
        HashMap<String, String> map = new HashMap<>();
        map.put("uid", userInfo.getUID());
        map.put("realStatus", userInfo.getRealName());
        map.put("age", userInfo.getAge());
        if (action.equals("checkRealnamePay")) {
            Response res = a(ctx, "checkRealnamePay", map, false);
            return new ApiResult<>(res);
        }
        Response res2 = a(ctx, action, map, true);
        return new ApiResult<>(res2);
    }

    public final ApiResult<JSONObject> a(Context ctx, HashMap<String, String> map, String action) throws Exception {
        Response res = a(ctx, action, map, true);
        return new ApiResult<>(res);
    }

    @Deprecated
    public final ApiResult<JSONObject> a(Context ctx, String uid, String userName, String token, GameRoleInfo roleInfo) throws Exception {
        HashMap<String, Object> map = new HashMap<>();
        map.put("uid", uid);
        map.put("user_name", userName);
        map.put("token", token);
        map.put("server_id", roleInfo.getServerID());
        map.put("server_name", roleInfo.getServerName());
        map.put("game_role_name", roleInfo.getGameRoleName());
        map.put("game_role_id", roleInfo.getGameRoleID());
        map.put("game_role_balance", roleInfo.getGameBalance());
        map.put("vip_level", roleInfo.getVipLevel());
        map.put("game_role_level", roleInfo.getGameRoleLevel());
        map.put("party_name", roleInfo.getPartyName());
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v1/users/updateGameRoleInfo", params);
        return new ApiResult<>(res);
    }

    private static ApiResult<JSONObject> a(String uid, String username, GameRoleInfo roleInfo, String sceneName, LevelNode type, String desc) throws Exception {
        HashMap<String, String> map = new HashMap<>();
        map.put("uid", uid);
        map.put("username", username);
        map.put("serverID", roleInfo.getServerID());
        map.put("serverName", roleInfo.getServerName());
        map.put("gameRoleName", roleInfo.getGameRoleName());
        map.put("gameRoleID", roleInfo.getGameRoleID());
        map.put("vipLevel", roleInfo.getVipLevel());
        map.put("gameRoleLevel", roleInfo.getGameRoleLevel());
        map.put("gameRoleBalance", roleInfo.getGameBalance());
        map.put("sceneName", sceneName);
        map.put("type", type.toString());
        map.put("desc", desc);
        return new ApiResult<>((Response) null);
    }

    private static ApiResult<JSONObject> a(String uid, String userName, GameRoleInfo roleInfo, String message) throws Exception {
        HashMap<String, String> map = new HashMap<>();
        map.put("uid", uid);
        map.put("username", userName);
        map.put("serverID", roleInfo.getServerID());
        map.put("serverName", roleInfo.getServerName());
        map.put("gameRoleName", roleInfo.getGameRoleName());
        map.put("gameRoleID", roleInfo.getGameRoleID());
        map.put("gameRoleBalance", roleInfo.getGameBalance());
        map.put("vipLevel", roleInfo.getVipLevel());
        map.put("gameRoleLevel", roleInfo.getGameRoleLevel());
        map.put("partyName", roleInfo.getPartyName());
        map.put("message", d.a(message.getBytes()));
        return new ApiResult<>((Response) null);
    }

    public final ApiResult<JSONObject> a(Context ctx, String uid, String userName, String token, OrderInfo orderInfo, GameRoleInfo roleInfo, String payParams) throws Exception {
        HashMap<String, Object> map = new HashMap<>();
        map.put("uid", uid);
        map.put("user_name", userName);
        map.put("token", token);
        map.put("goods_id", orderInfo.getGoodsID());
        map.put("goods_name", orderInfo.getGoodsName());
        map.put("goods_desc", orderInfo.getGoodsDesc());
        map.put("cp_order_id", orderInfo.getCpOrderID());
        map.put("price", Double.valueOf(orderInfo.getPrice()));
        map.put(com.xiaomi.onetrack.h.b.a.h, Integer.valueOf(orderInfo.getCount()));
        if (!AppConfig.getInstance().getConfigValue("trade_percent").isEmpty()) {
            map.put("amount", Double.valueOf(orderInfo.getAmount() * Double.valueOf(AppConfig.getInstance().getConfigValue("trade_percent")).doubleValue()));
        } else {
            map.put("amount", Double.valueOf(orderInfo.getAmount()));
        }
        map.put("callback_url", orderInfo.getCallbackUrl());
        map.put("extras_params", orderInfo.getExtrasParams());
        map.put("external_params", orderInfo.getExternalParams());
        JSONObject objRoleInfo = new JSONObject();
        objRoleInfo.put("server_id", roleInfo.getServerID());
        objRoleInfo.put("server_name", roleInfo.getServerName());
        objRoleInfo.put("game_role_name", roleInfo.getGameRoleName());
        objRoleInfo.put("game_role_id", roleInfo.getGameRoleID());
        objRoleInfo.put("game_role_balance", roleInfo.getGameBalance());
        objRoleInfo.put("vip_level", roleInfo.getVipLevel());
        objRoleInfo.put("game_role_level", roleInfo.getGameRoleLevel());
        objRoleInfo.put("party_name", roleInfo.getPartyName());
        map.put("game_role_info", d.a(objRoleInfo.toString().getBytes()));
        map.put("pay_params", payParams);
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v1/order/orderpay", params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> a(Context ctx, String openId, String openKey, String payToken, String appId, String ts, String pf, String pfKey, String zoneId, String usertype) throws Exception {
        HashMap<String, Object> map = new HashMap<>();
        map.put("openid", openId);
        map.put("openkey", openKey);
        map.put("pay_token", payToken);
        map.put("appid", appId);
        map.put("ts", ts);
        map.put("pf", pf);
        map.put("pfkey", pfKey);
        map.put("zoneid", zoneId);
        map.put("usertype", usertype);
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/order/ysdkCoins", params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> a(Context ctx, String orderId, String openId, String openKey, String pf, String pfKey, String zoneId, String usertype) throws Exception {
        HashMap<String, Object> map = new HashMap<>();
        map.put(OneTrackParams.XMSdkParams.ORDERID, orderId);
        map.put("openid", openId);
        map.put("openkey", openKey);
        map.put("pf", pf);
        map.put("pfkey", pfKey);
        map.put("zoneid", zoneId);
        map.put("usertype", usertype);
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/order/ysdkPays", params);
        return new ApiResult<>(res);
    }

    @Deprecated
    private ApiResult<JSONObject> a(Context ctx, String uid, String userName, String roleName, String eType, String eTrace, String eNum, String crashNode, String isCrash) throws Exception {
        HashMap<String, Object> map = new HashMap<>();
        map.put("uid", uid);
        map.put("user_name", userName);
        map.put("roleName", roleName);
        map.put("eType", eType);
        map.put("eTrace", eTrace);
        map.put("eNum", eNum);
        map.put("crashMem", f.a(ctx).l());
        map.put("crashNode", crashNode);
        map.put("totalMem", f.a(ctx).k());
        map.put("cpuName", f.a(ctx).j());
        map.put("isCrash", isCrash);
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/users/postCrashData", params);
        return new ApiResult<>(res);
    }

    private static ApiResult<JSONObject> b(Context ctx, String uid, String userName, String roleId, String roleName, String eType, String eTrace, String crashNode, String isCrash) throws Exception {
        HashMap<String, String> map = new HashMap<>();
        map.put("uid", uid);
        map.put("username", userName);
        map.put("gameRoleName", roleName);
        map.put("gameRoleID", roleId);
        map.put("cpuName", f.a(ctx).j());
        map.put("netType", new StringBuilder().append(AppConfig.getInstance().getNetType()).toString());
        map.put("deviceName", f.a(ctx).b());
        map.put("deviceOsVersion", f.a(ctx).d());
        map.put("screenHeight", new StringBuilder().append(f.a(ctx).o()).toString());
        map.put("screenWidth", new StringBuilder().append(f.a(ctx).n()).toString());
        map.put("batteryLevel", new StringBuilder().append(k.c(ctx)).toString());
        map.put("sdMem", k.c());
        map.put("sdAvailableMem", k.d());
        map.put("totalMem", f.a(ctx).k());
        map.put("crashMem", f.a(ctx).l());
        map.put("crashNode", crashNode);
        map.put("eType", eType);
        map.put("eTrace", d.a(eTrace.getBytes()));
        map.put("isCrash", isCrash);
        return new ApiResult<>((Response) null);
    }

    private static ApiResult<JSONObject> d() throws Exception {
        UserInfo userInfo = User.getInstance().getUserInfo();
        HashMap<String, String> map = new HashMap<>();
        if (userInfo != null) {
            map.put("uid", userInfo.getUID());
            map.put("username", userInfo.getUserName());
        } else {
            map.put("uid", CookieSpecs.DEFAULT);
            map.put("username", CookieSpecs.DEFAULT);
        }
        return new ApiResult<>((Response) null);
    }

    public final ApiResult<JSONObject> a(Context ctx) throws Exception {
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, Object> map = new HashMap<>();
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/users/checkVersion", params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> a(Context ctx, String userId, String gameRoleId) throws Exception {
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, Object> map = new HashMap<>();
        map.put("uid", userId);
        map.put("game_role_id", gameRoleId);
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/users/getRoleData", params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> b(Context ctx) throws Exception {
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, Object> map = new HashMap<>();
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/users/getdeviceuser", params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> c(Context ctx, String uid, String platformUid, String platform) throws Exception {
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, Object> map = new HashMap<>();
        map.put("uid", uid);
        map.put("platform_uid", platformUid);
        map.put("platform_channel", platform);
        String json_data = com.bantuxiaomi.utility.b.a(ctx, map);
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a("/v2/users/bindPlatformUser", params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> a(Context ctx, String url, HashMap<String, Object> paramsMap) throws Exception {
        String json_data = com.bantuxiaomi.utility.b.a(ctx, paramsMap);
        String productCode = AppConfig.getInstance().getProductCode();
        HashMap<String, String> mapSign = new HashMap<>();
        mapSign.put("product_code", productCode);
        mapSign.put("json_data", json_data);
        String sign = com.bantuxiaomi.utility.b.a(mapSign);
        b[] params = {new b("sign", sign), new b("product_code", productCode), new b("json_data", json_data)};
        Response res = a(url, params);
        return new ApiResult<>(res);
    }

    public final ApiResult<JSONObject> a(String code) throws Exception {
        String str = String.valueOf(AppConfig.getInstance().getConfigValue("dataPut")) + "/msg/p?product_code=" + AppConfig.getInstance().getProductCode() + "&device_id=1&channel_code=" + AppConfig.getInstance().getChannelType() + "&eventCode=" + URLEncoder.encode(code) + "&eventParams=";
        Log.d(com.bantuxiaomi.a.a.k, "httpPostForMsg: " + str);
        Response res = this.a.newCall(new Request.Builder().url(str).post().build()).excute();
        return new ApiResult<>(res);
    }

    @TargetApi(19)
    private static void a(String eventName, String eventParams, @Nullable String deviceID) throws Exception {
        HttpURLConnection connection = (HttpURLConnection) new URL("https://event.quickapi.net/put").openConnection();
        String productCode = AppConfig.getInstance().getProductCode();
        String uid = "";
        if (deviceID == null || deviceID.isEmpty()) {
            deviceID = "1";
        }
        if (User.getInstance().getUserInfo() != null) {
            uid = User.getInstance().getUserInfo().getUID();
        }
        try {
            connection.setRequestMethod(HttpPost.METHOD_NAME);
            connection.setRequestProperty("Content-Type", RequestParams.APPLICATION_JSON);
            connection.setConnectTimeout(MiHttpUtils.a);
            connection.setReadTimeout(MiHttpUtils.a);
            connection.setDoOutput(true);
            connection.setDoInput(true);
            JSONObject jsonBody = new JSONObject();
            jsonBody.put(l.m, "qk_android");
            jsonBody.put("deviceId", deviceID);
            jsonBody.put("channelCode", new StringBuilder(String.valueOf(AppConfig.getInstance().getChannelType())).toString());
            jsonBody.put("sessionId", d);
            jsonBody.put("productCode", productCode);
            jsonBody.put("uid", uid);
            jsonBody.put(j.b, eventName);
            jsonBody.put("eventParams", eventParams);
            String jsonInputString = jsonBody.toString();
            Throwable th = null;
            try {
                OutputStream os = new BufferedOutputStream(connection.getOutputStream());
                try {
                    os.write(jsonInputString.getBytes("UTF-8"));
                    os.flush();
                    os.close();
                    connection.getResponseCode();
                } catch (Throwable th2) {
                    try {
                        os.close();
                        throw th2;
                    } catch (Throwable th3) {
                        th = th2;
                        th = th3;
                        if (th == null) {
                            throw th;
                        }
                        if (th != th) {
                            th.addSuppressed(th);
                        }
                    }
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } finally {
            connection.disconnect();
        }
    }
}
