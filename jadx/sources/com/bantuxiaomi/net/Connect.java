package com.bantuxiaomi.net;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.Log;
import cn.thinkingdata.core.router.TRouterMap;
import com.bantuxiaomi.Sdk;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.LevelNode;
import com.bantuxiaomi.entity.OrderInfo;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.ex.ExNode;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.notifier.LoginNotifier;
import com.bantuxiaomi.notifier.PayNotifier;
import com.bantuxiaomi.notifier.h;
import com.bantuxiaomi.utility.AppConfig;
import com.bantuxiaomi.utility.d;
import com.bantuxiaomi.utility.f;
import com.bantuxiaomi.utility.g;
import com.bantuxiaomi.utility.j;
import com.bantuxiaomi.utility.k;
import com.quickjoy.lib.jkhttp.Response;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyActionType;
import com.xiaomi.onetrack.b.l;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class Connect {
    private static String a;
    private static Connect b = null;
    private static Activity c;
    private a d = new a();
    private boolean e = false;
    private final int f = 3;
    private final int g = 4;
    private final int h = 5;
    private final int i = 6;
    private final int j = 7;
    private final int k = 8;
    private final int l = 9;
    private final int m = 10;
    private final int n = 11;
    private final int o = 12;
    private final int p = 13;

    @SuppressLint({"HandlerLeak"})
    private Handler q = new Handler() { // from class: com.bantuxiaomi.net.Connect.1
        @Override // android.os.Handler
        public final void handleMessage(Message msg) {
            switch (msg.what) {
                case 3:
                    try {
                        HashMap<String, Object> map = (HashMap) msg.obj;
                        com.bantuxiaomi.a.a.m = (String) map.get("channelType");
                        com.bantuxiaomi.a.a.n = (String) map.get("messageTips");
                        LoginNotifier notifier = (LoginNotifier) map.get("notifier");
                        UserInfo userInfo = (UserInfo) map.get("userInfo");
                        notifier.onSuccess(userInfo);
                    } catch (Exception ex) {
                        ExUtils.printThrowableInfo(ex);
                        ExCollector.reportError(ex, ExNode.LOGIN);
                        return;
                    }
                    break;
                case 4:
                    try {
                        HashMap<String, Object> map2 = (HashMap) msg.obj;
                        LoginNotifier notifier2 = (LoginNotifier) map2.get("notifier");
                        String error = (String) map2.get("error");
                        String trace = (String) map2.get("trace");
                        notifier2.onFailed(error, trace);
                    } catch (Exception ex2) {
                        ExUtils.printThrowableInfo(ex2);
                        ExCollector.reportError(ex2, ExNode.LOGIN);
                        return;
                    }
                    break;
                case 5:
                    try {
                        HashMap<String, Object> map3 = (HashMap) msg.obj;
                        PayNotifier notifier3 = (PayNotifier) map3.get("notifier");
                        String sdkOrderID = (String) map3.get("sdkOrderID");
                        String cpOrderID = (String) map3.get("cpOrderID");
                        String extrasParams = (String) map3.get("extrasParams");
                        notifier3.onSuccess(sdkOrderID, cpOrderID, extrasParams);
                    } catch (Exception ex3) {
                        ExUtils.printThrowableInfo(ex3);
                        ExCollector.reportError(ex3, ExNode.PAY);
                        return;
                    }
                    break;
                case 6:
                    try {
                        HashMap<String, Object> map4 = (HashMap) msg.obj;
                        PayNotifier notifier4 = (PayNotifier) map4.get("notifier");
                        String cpOrderID2 = (String) map4.get("cpOrderID");
                        String error2 = (String) map4.get("error");
                        String trace2 = (String) map4.get("trace");
                        notifier4.onFailed(cpOrderID2, error2, trace2);
                    } catch (Exception ex4) {
                        ExUtils.printThrowableInfo(ex4);
                        ExCollector.reportError(ex4, ExNode.PAY);
                        return;
                    }
                    break;
                case 7:
                    try {
                        ((h) ((HashMap) msg.obj).get("notifier")).a();
                    } catch (Exception e) {
                        ExUtils.printThrowableInfo(e);
                        return;
                    }
                    break;
                case 8:
                    try {
                        ((h) ((HashMap) msg.obj).get("notifier")).b();
                    } catch (Exception e2) {
                        ExUtils.printThrowableInfo(e2);
                        return;
                    }
                    break;
                case 9:
                    try {
                        g.c().a(Sdk.getInstance().getActivity());
                    } catch (Exception e3) {
                        ExUtils.printThrowableInfo(e3);
                        return;
                    }
                    break;
                case 10:
                    try {
                        g.c().b();
                    } catch (Exception e4) {
                        ExUtils.printThrowableInfo(e4);
                        return;
                    }
                    break;
                case 12:
                    try {
                        Connect.this.e = true;
                    } catch (Exception e5) {
                        ExUtils.printThrowableInfo(e5);
                        return;
                    }
                    break;
                case 13:
                    try {
                        Connect.this.e = false;
                    } catch (Exception e6) {
                        ExUtils.printThrowableInfo(e6);
                        return;
                    }
                    break;
            }
        }
    };

    private Connect() {
        String className = getClass().getCanonicalName();
        a = "BaseLib " + className.substring(className.lastIndexOf(TRouterMap.DOT) + 1, className.length());
    }

    public static Connect getInstance() {
        if (b == null) {
            b = new Connect();
        }
        return b;
    }

    public final void a() {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.10
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    Connect.this.d.a();
                } catch (Exception e) {
                    ExUtils.printThrowableInfo(e);
                }
            }
        };
        j.a().a(task);
    }

    private void a(final Context ctx) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.11
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    Context context = ctx;
                    f fVarA = f.a(context);
                    HashMap map = new HashMap();
                    map.put("os_language", fVarA.e());
                    map.put("country_code", fVarA.f());
                    map.put("ismobiledevice", new StringBuilder().append(fVarA.m()).toString());
                    map.put("dmiid", d.a(fVarA.g().getBytes()));
                    map.put("imiid", d.a(fVarA.h().getBytes()));
                    map.put("wmcid", d.a(fVarA.i().getBytes()));
                    map.put("bt_mac", "");
                    map.put("push_token", "");
                    map.put("is_jailbroken", new StringBuilder().append(fVarA.q()).toString());
                    map.put("channel_code", new StringBuilder().append(AppConfig.getInstance().getChannelType()).toString());
                    map.put(l.m, "1");
                    map.put(com.bantuxiaomi.a.a.g, fVarA.a());
                    map.put("device_os", fVarA.c());
                    map.put("device_os_v", fVarA.d());
                    map.put("device_name", fVarA.b());
                    map.put("qkmid", SDefine.p);
                    map.put("gameName", k.b(context));
                    map.put("sdk_v", AppConfig.getInstance().getSdkVersion());
                    map.put("sdk_sub_v", AppConfig.getInstance().getSdkSubVersion());
                    map.put("channel_sdk_v", AppConfig.getInstance().getChannelSdkVersion());
                    map.put("product_v", new StringBuilder().append(AppConfig.getInstance().getProductVersionCode()).toString());
                    map.put("session_id", AppConfig.getInstance().getSessionID());
                    map.put("debug", new StringBuilder().append(AppConfig.getInstance().getDebugMode() ? 1 : 0).toString());
                    map.put("screen_height", new StringBuilder().append(fVarA.o()).toString());
                    map.put("screen_width", new StringBuilder().append(fVarA.n()).toString());
                    map.put("dpi", new StringBuilder().append(fVarA.p()).toString());
                    map.put("net_type", new StringBuilder().append(AppConfig.getInstance().getNetType()).toString());
                    map.put("time", new StringBuilder().append(System.currentTimeMillis()).toString());
                    map.put("package_name", context.getPackageName());
                    map.put("sign_md5", k.a(context));
                    map.put("oaid", AppConfig.getInstance().getOaid());
                    ApiResult<JSONObject> result = new ApiResult<>((Response) null);
                    if (!result.getResult()) {
                        String error = "未知错误";
                        String code = "-1";
                        if (result.getError() != null) {
                            error = result.getError().optString("message");
                            code = result.getError().optString("id");
                        }
                        Log.e(Connect.a, "run failed, code = " + code + ", error = " + error);
                    }
                } catch (Exception ex) {
                    Log.e(Connect.a, "run Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        j.a().a(task);
    }

    private void e() {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.12
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    Response res = Connect.this.d.b();
                    if (AppConfig.getInstance().getConfigValue("trueNameCheck").contains("jzyx")) {
                        AppConfig.getInstance().addConfigValue("timestamp", String.valueOf(System.currentTimeMillis() / 1000));
                        AppConfig.getInstance().addConfigValue("logReport", "1");
                        AppConfig.getInstance().addConfigValue("status", "1");
                        AppConfig.getInstance().addConfigValue("checkLoginTime", "1");
                        AppConfig.getInstance().addConfigValue("checkPayTime", "1");
                        AppConfig.getInstance().addConfigValue("loginLimit", "5400");
                        AppConfig.getInstance().addConfigValue("checkLoginArea", "1");
                        AppConfig.getInstance().addConfigValue(VerifyActionType.c, "1");
                        AppConfig.getInstance().addConfigValue("loginTips", "根据国家新闻出版总署规定，为保护未成年人身心健康，防止沉迷游戏。当前时刻您的账号已不能继续游戏，请您下线休息，我们将于明日8时至22时继续为您游戏服务。");
                        AppConfig.getInstance().addConfigValue("payTips", "根据国家新闻出版总署规定，为保护未成年人身心健康，防止沉迷游戏。8周岁以上未满16周岁的未成年人单次付费不得超过50元人民币，月度累计付费不得超过200元人民币，16周岁的未成年人，单次付费不得超过100元人民币，月度付费不得超过400元人民币。我们将按此规定限制您的付费行为。");
                    } else {
                        String timestamp = res.getHeaders().getHeaderValue("timestamp");
                        Log.d("Plugin", "timestamp in  mom:" + timestamp);
                        if (timestamp.isEmpty() || timestamp == null || "".equals(timestamp)) {
                            timestamp = String.valueOf(System.currentTimeMillis() / 1000);
                        }
                        AppConfig.getInstance().addConfigValue("timestamp", timestamp);
                        if (res.getResponseCode() == 200) {
                            JSONObject response = new JSONObject(res.asString());
                            AppConfig.getInstance().addConfigValue("logReport", response.getString("logReport"));
                            JSONObject realname = response.getJSONObject("realname");
                            AppConfig.getInstance().addConfigValue("status", realname.getString("status"));
                            AppConfig.getInstance().addConfigValue("checkLoginTime", realname.getString("checkLoginTime"));
                            AppConfig.getInstance().addConfigValue("checkPayTime", realname.getString("checkPayTime"));
                            AppConfig.getInstance().addConfigValue("loginLimit", realname.getString("loginLimit"));
                            AppConfig.getInstance().addConfigValue("checkLoginArea", realname.getString("checkLoginArea"));
                            AppConfig.getInstance().addConfigValue(VerifyActionType.c, realname.getString(VerifyActionType.c));
                            AppConfig.getInstance().addConfigValue("loginTips", realname.getString("loginTips"));
                            AppConfig.getInstance().addConfigValue("payTips", realname.getString("payTips"));
                        } else {
                            Log.d("quicksdk", "getRealNameConfig response code:  " + res.getResponseCode());
                            AppConfig.getInstance().addConfigValue("logReport", SDefine.p);
                            AppConfig.getInstance().addConfigValue("status", SDefine.p);
                        }
                    }
                } catch (Exception ex) {
                    Log.e(Connect.a, "getRealNameConfig Exception = " + ex.getMessage());
                    AppConfig.getInstance().addConfigValue("logReport", SDefine.p);
                    AppConfig.getInstance().addConfigValue("status", SDefine.p);
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        j.a().a(task);
    }

    public Response getRealNameConfigForPlugin() {
        try {
            Response res = this.d.b();
            return res;
        } catch (Exception e) {
            e.printStackTrace();
            Log.d(com.bantuxiaomi.a.a.k, "realNameConfig ex: " + e.toString());
            return null;
        }
    }

    public void login(final Context ctx, final UserInfo userInfo, final LoginNotifier notifier) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.13
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.b(ctx, userInfo.getUID(), userInfo.getUserName(), userInfo.getToken());
                    if (notifier != null) {
                        if (result.getResult()) {
                            try {
                                JSONObject json = result.getData();
                                userInfo.setUID(json.optString("uid"));
                                userInfo.setUserName(json.optString("user_name"));
                                userInfo.setToken(json.optString("user_token"));
                                userInfo.setChannelToken(json.optString("token"));
                                userInfo.setPlatformUsername(json.optString("platform_username"));
                                userInfo.setPlatformUid(json.optString("platform_uid"));
                                userInfo.setPlatformPassword(json.optString("platform_password"));
                                userInfo.setPlatformStatus(json.optString("platform_status"));
                                userInfo.setStopCreateRole(json.optBoolean("stopCreateRole"));
                                userInfo.setStopCreateTime(json.optString("stopCreateTime"));
                                if (json.has("age")) {
                                    Log.d(Connect.a, "age from baseLib = " + json.optString("age"));
                                    userInfo.setAge(json.optString("age"));
                                }
                                if (json.has("trade_percent")) {
                                    Log.d(Connect.a, "trade_percent from baseLib = " + json.optString("trade_percent"));
                                    AppConfig.getInstance().addConfigValue("trade_percent", json.optString("trade_percent"));
                                }
                                userInfo.setRealName(json.optString("realName"));
                                userInfo.setExtra(json.optString(OneTrackParams.CommonParams.EXTRA));
                                userInfo.setIsAdult(json.optString("isAdult"));
                                String isQGPay = json.optString("quickonly");
                                if (!TextUtils.isEmpty(isQGPay) && "1".equals(isQGPay)) {
                                    userInfo.setIsQGPay(true);
                                } else {
                                    userInfo.setIsQGPay(false);
                                }
                                HashMap<String, Object> map = new HashMap<>();
                                map.put("notifier", notifier);
                                map.put("userInfo", userInfo);
                                map.put("channelType", json.optString("channelType"));
                                map.put("messageTips", json.optString("messageTips"));
                                Message msg = Connect.this.q.obtainMessage();
                                msg.what = 3;
                                msg.obj = map;
                                Connect.this.q.sendMessage(msg);
                            } catch (Exception ex) {
                                Log.e(Connect.a, "login failed analyse json Exception = " + ex.getMessage());
                                ExUtils.printThrowableInfo(ex);
                            }
                        } else {
                            String error = "未知错误";
                            String code = "-1";
                            if (result.getError() != null) {
                                error = result.getError().optString("message");
                                code = result.getError().optString("id");
                            }
                            HashMap<String, Object> map2 = new HashMap<>();
                            map2.put("notifier", notifier);
                            map2.put("error", error);
                            map2.put("trace", "code=" + code);
                            Message msg2 = Connect.this.q.obtainMessage();
                            msg2.what = 4;
                            msg2.obj = map2;
                            Connect.this.q.sendMessage(msg2);
                            Log.e(Connect.a, "login failed, code = " + code + ", error = " + error);
                        }
                    }
                } catch (Exception ex2) {
                    Log.e(Connect.a, "login request failed, Exception = " + ex2.getMessage());
                    ExUtils.printThrowableInfo(ex2);
                    if (notifier != null) {
                        HashMap<String, Object> map3 = new HashMap<>();
                        Message msg3 = Connect.this.q.obtainMessage();
                        if (!userInfo.getUID().equals("") && !AppConfig.getInstance().getConfigValue("checkkey").equals("")) {
                            map3.put("notifier", notifier);
                            String token = String.valueOf(AppConfig.getInstance().getProductCode()) + "|||" + AppConfig.getInstance().getChannelType() + "|||" + f.a(ctx).a() + "|||" + userInfo.getUID() + "|||" + k.b(String.valueOf(userInfo.getUID()) + AppConfig.getInstance().getConfigValue("checkkey")) + "|||" + userInfo.getUserName() + "|||" + userInfo.getToken();
                            userInfo.setToken(token);
                            Log.d(Connect.a, "login request failed try to success: " + userInfo.getToken());
                            map3.put("userInfo", userInfo);
                            map3.put("channelType", new StringBuilder().append(AppConfig.getInstance().getChannelType()).toString());
                            map3.put("messageTips", "baseLib connect time out");
                            msg3.what = 3;
                        } else {
                            map3.put("notifier", notifier);
                            map3.put("error", ex2.getMessage());
                            map3.put("trace", ex2.getStackTrace().toString());
                            msg3.what = 4;
                        }
                        msg3.obj = map3;
                        Connect.this.q.sendMessage(msg3);
                    }
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        this.q.sendEmptyMessage(9);
        j.a().a(task);
    }

    public final void a(final Context ctx, final UserInfo userInfo, final GameRoleInfo roleInfo) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.14
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.a(ctx, userInfo.getUID(), userInfo.getUserName(), roleInfo);
                    if (result.getResult()) {
                        Log.d(Connect.a, "success: updateRole");
                    } else {
                        String error = "未知错误";
                        String code = "-1";
                        if (result.getError() != null) {
                            error = result.getError().optString("message");
                            code = result.getError().optString("id");
                        }
                        Log.e(Connect.a, "updateRole failed, code = " + code + ", error = " + error);
                    }
                } catch (Exception ex) {
                    Log.e(Connect.a, "updateRole Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        j.a().a(task);
    }

    public ApiResult<JSONObject> checkReal(Context ctx, UserInfo userInfo, String action) throws Exception {
        return this.d.a(ctx, userInfo, action);
    }

    @Deprecated
    private void a(final Context ctx, final String uid, final String userName, final String token, final GameRoleInfo roleInfo) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.15
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.a(ctx, uid, userName, token, roleInfo);
                    if (!result.getResult()) {
                        String error = "未知错误";
                        String code = "-1";
                        if (result.getError() != null) {
                            error = result.getError().optString("message");
                            code = result.getError().optString("id");
                        }
                        Log.e(Connect.a, "updateGameRoleInfo failed, code = " + code + ", error = " + error);
                    }
                } catch (Exception ex) {
                    Log.e(Connect.a, "updateGameRoleInfo Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        j.a().a(task);
    }

    public final void a(final Context ctx, final String uid, final String username, final GameRoleInfo roleInfo, final String sceneName, final LevelNode type, final String desc) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.16
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    String str = uid;
                    String str2 = username;
                    GameRoleInfo gameRoleInfo = roleInfo;
                    String str3 = sceneName;
                    LevelNode levelNode = type;
                    String str4 = desc;
                    HashMap map = new HashMap();
                    map.put("uid", str);
                    map.put("username", str2);
                    map.put("serverID", gameRoleInfo.getServerID());
                    map.put("serverName", gameRoleInfo.getServerName());
                    map.put("gameRoleName", gameRoleInfo.getGameRoleName());
                    map.put("gameRoleID", gameRoleInfo.getGameRoleID());
                    map.put("vipLevel", gameRoleInfo.getVipLevel());
                    map.put("gameRoleLevel", gameRoleInfo.getGameRoleLevel());
                    map.put("gameRoleBalance", gameRoleInfo.getGameBalance());
                    map.put("sceneName", str3);
                    map.put("type", levelNode.toString());
                    map.put("desc", str4);
                    ApiResult<JSONObject> result = new ApiResult<>((Response) null);
                    if (result.getResult()) {
                        Log.d(Connect.a, "success: gamescenario");
                    } else {
                        String error = "未知错误";
                        String code = "-1";
                        if (result.getError() != null) {
                            error = result.getError().optString("message");
                            code = result.getError().optString("id");
                        }
                        Log.e(Connect.a, "gamescenario failed, code = " + code + ", error = " + error);
                    }
                } catch (Exception ex) {
                    Log.e(Connect.a, "gamescenario Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        j.a().a(task);
    }

    public final void a(final Context ctx, final String uid, final String userName, final GameRoleInfo roleInfo, final String message) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.17
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    String str = uid;
                    String str2 = userName;
                    GameRoleInfo gameRoleInfo = roleInfo;
                    String str3 = message;
                    HashMap map = new HashMap();
                    map.put("uid", str);
                    map.put("username", str2);
                    map.put("serverID", gameRoleInfo.getServerID());
                    map.put("serverName", gameRoleInfo.getServerName());
                    map.put("gameRoleName", gameRoleInfo.getGameRoleName());
                    map.put("gameRoleID", gameRoleInfo.getGameRoleID());
                    map.put("gameRoleBalance", gameRoleInfo.getGameBalance());
                    map.put("vipLevel", gameRoleInfo.getVipLevel());
                    map.put("gameRoleLevel", gameRoleInfo.getGameRoleLevel());
                    map.put("partyName", gameRoleInfo.getPartyName());
                    map.put("message", d.a(str3.getBytes()));
                    ApiResult<JSONObject> result = new ApiResult<>((Response) null);
                    if (result.getResult()) {
                        Log.d(Connect.a, "success: chatfilter");
                    } else {
                        String error = "未知错误";
                        String code = "-1";
                        if (result.getError() != null) {
                            error = result.getError().optString("message");
                            code = result.getError().optString("id");
                        }
                        Log.e(Connect.a, "chatfilter failed, code = " + code + ", error = " + error);
                    }
                } catch (Exception ex) {
                    Log.e(Connect.a, "chatfilter Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        j.a().a(task);
    }

    public final void b() {
        Log.d(a, "ol: stop");
        this.q.sendEmptyMessage(12);
    }

    public final void c() {
        Log.d(a, "ol: reset");
        this.q.sendEmptyMessage(13);
    }

    public final void a(final Context ctx, final String uid, final String platform_uid, final String userName, final String token, final OrderInfo orderInfo, final GameRoleInfo roleInfo, final String payParams, final PayNotifier notifier) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.2
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.a(ctx, uid, userName, token, orderInfo, roleInfo, payParams);
                    if (notifier != null) {
                        if (result.getResult()) {
                            try {
                                JSONObject json = result.getData();
                                Object sdkOrderID = json.optString(OneTrackParams.XMSdkParams.ORDERID);
                                String channelOrderID = json.optString("channel_order_id");
                                String channelParams = json.optString("channel_params");
                                if (!TextUtils.isEmpty(channelParams)) {
                                    channelOrderID = String.valueOf(channelOrderID) + com.alipay.sdk.m.s.a.n + channelParams;
                                }
                                HashMap<String, Object> map = new HashMap<>();
                                map.put("notifier", notifier);
                                map.put("sdkOrderID", sdkOrderID);
                                map.put("cpOrderID", orderInfo.getCpOrderID());
                                map.put("extrasParams", channelOrderID);
                                Message msg = Connect.this.q.obtainMessage();
                                try {
                                    msg.what = 5;
                                    msg.obj = map;
                                } catch (Exception e) {
                                    msg.what = 5;
                                    msg.obj = map;
                                }
                                Connect.this.q.sendMessage(msg);
                            } catch (Exception ex) {
                                Log.e(Connect.a, "p failed analyse json Exception = " + ex.getMessage());
                                ExUtils.printThrowableInfo(ex);
                                ExCollector.reportError(ex, ExNode.PAY);
                            }
                        } else {
                            String error = "未知错误";
                            String code = "-1";
                            if (result.getError() != null) {
                                error = result.getError().optString("message");
                                code = result.getError().optString("id");
                            }
                            HashMap<String, Object> map2 = new HashMap<>();
                            map2.put("notifier", notifier);
                            map2.put("cpOrderID", orderInfo.getCpOrderID());
                            map2.put("error", error);
                            map2.put("trace", code);
                            Message msg2 = Connect.this.q.obtainMessage();
                            msg2.what = 6;
                            msg2.obj = map2;
                            Connect.this.q.sendMessage(msg2);
                            Log.e(Connect.a, "p failed, code = " + code + ", error = " + error);
                        }
                    }
                } catch (Exception ex2) {
                    Log.e(Connect.a, "p Exception = " + ex2.getMessage());
                    ExUtils.printThrowableInfo(ex2);
                    ExCollector.reportError(ex2, ExNode.PAY);
                    if (notifier != null) {
                        HashMap<String, Object> map3 = new HashMap<>();
                        map3.put("notifier", notifier);
                        map3.put("cpOrderID", orderInfo.getCpOrderID());
                        map3.put("error", ex2.getMessage());
                        map3.put("trace", ex2.getStackTrace().toString());
                        Message msg3 = Connect.this.q.obtainMessage();
                        msg3.what = 6;
                        msg3.obj = map3;
                        Connect.this.q.sendMessage(msg3);
                    }
                } finally {
                    Connect.this.q.sendEmptyMessage(10);
                }
            }
        };
        this.q.sendEmptyMessage(9);
        j.a().a(task);
    }

    public ApiResult<JSONObject> checkCoins(Context ctx, String openId, String openKey, String payToken, String appId, String ts, String pf, String pfKey, String zoneId, String usertype) throws Exception {
        return this.d.a(ctx, openId, openKey, payToken, appId, ts, pf, pfKey, zoneId, usertype);
    }

    public ApiResult<JSONObject> tencentPay(Context ctx, String orderId, String openId, String openKey, String pf, String pfKey, String zoneId, String usertype) throws Exception {
        return this.d.a(ctx, orderId, openId, openKey, pf, pfKey, zoneId, usertype);
    }

    public final void a(final Context ctx, final String uid, final String userName, final String roleId, final String roleName, final String eType, final String eTrace, final String crashNode, final String isCrash, final h notifier) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.3
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    Context context = ctx;
                    String str = uid;
                    String str2 = userName;
                    String str3 = roleId;
                    String str4 = roleName;
                    String str5 = eType;
                    String str6 = eTrace;
                    String str7 = crashNode;
                    String str8 = isCrash;
                    HashMap map = new HashMap();
                    map.put("uid", str);
                    map.put("username", str2);
                    map.put("gameRoleName", str4);
                    map.put("gameRoleID", str3);
                    map.put("cpuName", f.a(context).j());
                    map.put("netType", new StringBuilder().append(AppConfig.getInstance().getNetType()).toString());
                    map.put("deviceName", f.a(context).b());
                    map.put("deviceOsVersion", f.a(context).d());
                    map.put("screenHeight", new StringBuilder().append(f.a(context).o()).toString());
                    map.put("screenWidth", new StringBuilder().append(f.a(context).n()).toString());
                    map.put("batteryLevel", new StringBuilder().append(k.c(context)).toString());
                    map.put("sdMem", k.c());
                    map.put("sdAvailableMem", k.d());
                    map.put("totalMem", f.a(context).k());
                    map.put("crashMem", f.a(context).l());
                    map.put("crashNode", str7);
                    map.put("eType", str5);
                    map.put("eTrace", d.a(str6.getBytes()));
                    map.put("isCrash", str8);
                    ApiResult<JSONObject> result = new ApiResult<>((Response) null);
                    if (notifier != null) {
                        HashMap<String, Object> map2 = new HashMap<>();
                        map2.put("notifier", notifier);
                        Message msg = Connect.this.q.obtainMessage();
                        if (!result.getResult()) {
                            Log.d(Connect.a, "crash failed getError:" + result.getError().toString());
                            msg.what = 8;
                        } else {
                            msg.what = 7;
                        }
                        msg.obj = map2;
                        Connect.this.q.sendMessage(msg);
                    }
                } catch (Exception e) {
                    ExUtils.printThrowableInfo(e);
                    if (notifier != null) {
                        HashMap<String, Object> map3 = new HashMap<>();
                        map3.put("notifier", notifier);
                        Message msg2 = Connect.this.q.obtainMessage();
                        msg2.what = 8;
                        msg2.obj = map3;
                        Connect.this.q.sendMessage(msg2);
                    }
                }
            }
        };
        j.a().a(task);
    }

    public final void a(final Context ctx, final Handler updateHandler) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.4
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.a(ctx);
                    if (result.getResult()) {
                        Bundle bundle = new Bundle();
                        try {
                            JSONObject json = result.getData();
                            String versionCode = json.optString("versionCode");
                            String versionName = json.optString("versionName");
                            String versionUrl = json.optString("versionUrl");
                            String updateTime = json.optString("updateTime");
                            String isMust = json.optString("isMust");
                            if (versionCode.equals("")) {
                                versionCode = "1";
                            }
                            bundle.putString("versionCode", versionCode);
                            bundle.putString("versionName", versionName);
                            bundle.putString("versionUrl", versionUrl);
                            bundle.putString("updateTime", updateTime);
                            bundle.putString("isMust", isMust);
                            if (updateHandler != null) {
                                Message msg = updateHandler.obtainMessage();
                                msg.what = 1;
                                msg.setData(bundle);
                                updateHandler.sendMessage(msg);
                                return;
                            }
                            return;
                        } catch (Exception ex) {
                            Log.e(Connect.a, "cv failed analyse json Exception = " + ex.getMessage());
                            ExUtils.printThrowableInfo(ex);
                            return;
                        }
                    }
                    String error = "未知错误";
                    String code = "-1";
                    if (result.getError() != null) {
                        error = result.getError().optString("message");
                        code = result.getError().optString("id");
                    }
                    Log.e(Connect.a, "cv failed, code = " + code + ", error = " + error);
                } catch (Exception ex2) {
                    Log.e(Connect.a, "cv Exception = " + ex2.getMessage());
                    Message msg2 = updateHandler.obtainMessage();
                    msg2.what = 7;
                    updateHandler.sendMessage(msg2);
                    ExUtils.printThrowableInfo(ex2);
                }
            }
        };
        j.a().a(task);
    }

    public void getGameRoleData(final Context ctx, final String userId, final String gameRoleId, final Handler handler) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.5
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.a(ctx, userId, gameRoleId);
                    if (result.getResult()) {
                        Bundle bundle = new Bundle();
                        try {
                            JSONObject json = result.getData();
                            String createTime = json.getString("created_at");
                            bundle.putString("createTime", createTime);
                            boolean isTrue = json.getBoolean("isTrue");
                            bundle.putBoolean("isTrue", isTrue);
                            Message msg = handler.obtainMessage();
                            msg.setData(bundle);
                            msg.what = 1;
                            handler.sendMessage(msg);
                            return;
                        } catch (Exception ex) {
                            Log.e(Connect.a, "ggri failed analyse json Exception = " + ex.getMessage());
                            ExUtils.printThrowableInfo(ex);
                            Message msg2 = handler.obtainMessage();
                            msg2.what = 0;
                            handler.sendMessage(msg2);
                            return;
                        }
                    }
                    String error = "未知错误";
                    String code = "-1";
                    if (result.getError() != null) {
                        error = result.getError().optString("message");
                        code = result.getError().optString("id");
                    }
                    Message msg3 = handler.obtainMessage();
                    msg3.what = 0;
                    handler.sendMessage(msg3);
                    Log.e(Connect.a, "ggri failed, code = " + code + ", error = " + error);
                } catch (Exception ex2) {
                    Log.e(Connect.a, "ggri Exception = " + ex2.getMessage());
                    ExUtils.printThrowableInfo(ex2);
                    Message msg4 = handler.obtainMessage();
                    msg4.what = 0;
                    handler.sendMessage(msg4);
                }
            }
        };
        j.a().a(task);
    }

    public void getDeviceUsers(final Context ctx, final Handler handler) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.6
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.b(ctx);
                    if (result.getResult()) {
                        Bundle bundle = new Bundle();
                        try {
                            String userData = result.getData().toString();
                            bundle.putString("users", userData);
                            Log.d(Connect.a, "gdu ret = " + userData);
                            Message msg = handler.obtainMessage();
                            msg.setData(bundle);
                            msg.what = 1;
                            handler.sendMessage(msg);
                            return;
                        } catch (Exception ex) {
                            Log.e(Connect.a, "gdu failed analyse json Exception = " + ex.getMessage());
                            ExUtils.printThrowableInfo(ex);
                            Message msg2 = handler.obtainMessage();
                            msg2.what = 0;
                            handler.sendMessage(msg2);
                            return;
                        }
                    }
                    String error = "未知错误";
                    String code = "-1";
                    if (result.getError() != null) {
                        error = result.getError().optString("message");
                        code = result.getError().optString("id");
                    }
                    Message msg3 = handler.obtainMessage();
                    msg3.what = 0;
                    handler.sendMessage(msg3);
                    Log.e(Connect.a, "gdu failed, code = " + code + ", error = " + error);
                } catch (Exception ex2) {
                    Log.e(Connect.a, "gdu Exception = " + ex2.getMessage());
                    ExUtils.printThrowableInfo(ex2);
                    Message msg4 = handler.obtainMessage();
                    msg4.what = 0;
                    handler.sendMessage(msg4);
                }
            }
        };
        j.a().a(task);
    }

    public void bindPlatformUser(final Context ctx, final String uid, final String platformUid, final String platform) {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.7
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    Connect.this.d.c(ctx, uid, platformUid, platform);
                } catch (Exception ex) {
                    Log.e(Connect.a, "bp Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                }
            }
        };
        j.a().a(task);
    }

    public ApiResult<JSONObject> extramsNetApi(Context ctx, String url, HashMap<String, Object> paramsMap) throws Exception {
        return this.d.a(ctx, url, paramsMap);
    }

    public ApiResult<JSONObject> extramsDataPut(Context ctx, HashMap<String, String> paramsMap, String action) throws Exception {
        return this.d.a(ctx, paramsMap, action);
    }

    public final void a(final Context ctx, final String eventCode, final String eventParams) throws Exception {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.8
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ApiResult<JSONObject> result = Connect.this.d.a(eventCode);
                    if (result.getResult()) {
                        Log.d(Connect.a, "success: " + eventCode);
                        return;
                    }
                    String error = "未知错误";
                    String code = "-1";
                    if (result.getError() != null) {
                        error = result.getError().optString("message");
                        code = result.getError().optString("id");
                    }
                    Log.e(Connect.a, "uploadNodeMsg fail:  erroCode&msg: " + code + com.alipay.sdk.m.s.a.n + error + "   eventCode:" + eventCode);
                } catch (Exception ex) {
                    Log.e(Connect.a, "uploadNodeMsg Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                    ExCollector.reportError(ex, ExNode.UNCERTAIN);
                }
            }
        };
        String isOpenUpload = AppConfig.getInstance().getConfigValue("stopDataCount");
        String isOpenUploadNet = AppConfig.getInstance().getConfigValue("logReport");
        Log.d(com.bantuxiaomi.a.a.k, "isOpenUploadNet: " + isOpenUploadNet);
        if (isOpenUploadNet.equals("1") || isOpenUploadNet.equals("")) {
            if (isOpenUpload.equals(SDefine.p)) {
                j.a().a(task);
                return;
            } else {
                Log.e(com.bantuxiaomi.a.a.k, "closed uploadNode xml");
                return;
            }
        }
        Log.e(com.bantuxiaomi.a.a.k, "closed uploadNode net");
    }

    public final void a(final Context ctx, final String eventCode, final String eventParams, @Nullable final String deviceID) throws Exception {
        Runnable task = new Runnable() { // from class: com.bantuxiaomi.net.Connect.9
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    Log.d(Connect.a, "httpPostMsg :" + eventCode + "   eventParams:" + eventParams);
                    a.a(ctx, eventCode, eventParams, deviceID);
                } catch (Exception ex) {
                    Log.e(Connect.a, "httpPostMsg Exception = " + ex.getMessage());
                    ExUtils.printThrowableInfo(ex);
                    ExCollector.reportError(ex, ExNode.UNCERTAIN);
                }
            }
        };
        j.a().a(task);
    }
}
