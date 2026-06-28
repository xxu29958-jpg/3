package com.xinyue.sdk.quick;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.util.Log;
import com.bantuxiaomi.Extend;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.Sdk;
import com.bantuxiaomi.User;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.notifier.ExitNotifier;
import com.bantuxiaomi.notifier.InitNotifier;
import com.bantuxiaomi.notifier.LoginNotifier;
import com.bantuxiaomi.notifier.LogoutNotifier;
import com.bantuxiaomi.notifier.SwitchAccountNotifier;
import com.xinyue.sdk.quick.XinyueUser;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class XinyueUser {
    public static final String TAG = "[Xinyue]";
    public static Activity mActivity;
    public static XinyueUserConfig mConfig;
    public static SharedPreferences mSharedPreferences;
    public static XinyueUserCallback mUserCallback;
    private static String uid;
    private static String uidToken;
    private static long uuid;
    private static String uuidToken;

    /* JADX INFO: renamed from: com.xinyue.sdk.quick.XinyueUser$2, reason: invalid class name */
    public class AnonymousClass2 implements LoginNotifier {
        static /* synthetic */ void lambda$onSuccess$0(XinyueResponse xinyueResponse) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put(com.xiaomi.onetrack.g.a.d, xinyueResponse.code);
                jSONObject.put("message", xinyueResponse.message);
                JSONObject jSONObject2 = new JSONObject();
                if (xinyueResponse.code == 0) {
                    String unused = XinyueUser.uidToken = xinyueResponse.data.get("token").toString();
                    jSONObject2.put("token", XinyueUser.uidToken);
                    String unused2 = XinyueUser.uid = xinyueResponse.data.get("uid").toString();
                    jSONObject2.put("uid", XinyueUser.uid);
                }
            } catch (JSONException e) {
                Log.e(XinyueUser.TAG, a.a("心悦通行证登录异常 : ").append(e.getMessage()).toString());
            }
            XinyueUser.mUserCallback.LoginCallback(xinyueResponse.code, xinyueResponse.jsonString);
        }

        @Override // com.bantuxiaomi.notifier.LoginNotifier
        public void onCancel() {
            XinyueUser.mUserCallback.LoginCallback(1, XinyueUser.messageToJson(1, "用户取消登录", ""));
        }

        @Override // com.bantuxiaomi.notifier.LoginNotifier
        public void onFailed(String str, String str2) {
            XinyueUser.mUserCallback.LoginCallback(2, XinyueUser.messageToJson(2, "登录失败 : " + str, ""));
        }

        @Override // com.bantuxiaomi.notifier.LoginNotifier
        public void onSuccess(UserInfo userInfo) {
            String string;
            JSONObject jSONObject = new JSONObject();
            Log.d(XinyueUser.TAG, a.a("quick 登录成功 ").append(userInfo.toString()).toString());
            try {
                jSONObject.put("uid", userInfo.getUID());
                jSONObject.put("token", userInfo.getToken());
                jSONObject.put("channelToken", userInfo.getChannelToken());
                jSONObject.put("channelCode", Extend.getInstance().getChannelType());
                string = jSONObject.toString();
            } catch (JSONException e) {
                e.printStackTrace();
                string = "";
            }
            XinyueSDK.sdkLogin(string.toString(), new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyueUser$2$$ExternalSyntheticLambda1
                @Override // com.xinyue.sdk.quick.XinyueHttpListener
                public final void OnResponse(XinyueResponse xinyueResponse) {
                    XinyueUser.mActivity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyueUser$2$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            XinyueUser.AnonymousClass2.lambda$onSuccess$0(xinyueResponse);
                        }
                    });
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.xinyue.sdk.quick.XinyueUser$4, reason: invalid class name */
    public class AnonymousClass4 implements SwitchAccountNotifier {
        static /* synthetic */ void lambda$onSuccess$0(XinyueResponse xinyueResponse) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put(com.xiaomi.onetrack.g.a.d, xinyueResponse.code);
                jSONObject.put("message", xinyueResponse.message);
                JSONObject jSONObject2 = new JSONObject();
                if (xinyueResponse.code == 0) {
                    String unused = XinyueUser.uidToken = xinyueResponse.data.get("token").toString();
                    jSONObject2.put("token", XinyueUser.uidToken);
                    String unused2 = XinyueUser.uid = xinyueResponse.data.get("uid").toString();
                    jSONObject2.put("uid", XinyueUser.uid);
                }
            } catch (JSONException e) {
                Log.e(XinyueUser.TAG, a.a("心悦通行证登录异常").append(e.getMessage()).toString());
            }
            if (XinyueUser.uid == null || XinyueUser.uid.isEmpty()) {
                XinyueUser.mUserCallback.LoginCallback(-1, xinyueResponse.jsonString);
                Log.e(XinyueUser.TAG, "心悦通行证登录异常 : uid  为空。 ");
                return;
            }
            GameRoleInfo gameRoleInfo = new GameRoleInfo();
            gameRoleInfo.setServerID("1");
            gameRoleInfo.setServerName("Justice");
            gameRoleInfo.setGameRoleName("ksnServer");
            gameRoleInfo.setGameRoleID(XinyueUser.uid);
            gameRoleInfo.setGameUserLevel("12");
            gameRoleInfo.setVipLevel("9");
            gameRoleInfo.setGameBalance("1028473");
            gameRoleInfo.setGameUserLevel("12");
            gameRoleInfo.setPartyName("无敌联盟");
            gameRoleInfo.setRoleCreateTime("1473141432");
            gameRoleInfo.setPartyId("1100");
            gameRoleInfo.setGameRoleGender("男");
            gameRoleInfo.setGameRolePower("38");
            gameRoleInfo.setPartyRoleId("11");
            gameRoleInfo.setPartyRoleName("帮主");
            gameRoleInfo.setProfessionId("38");
            gameRoleInfo.setProfession("法师");
            gameRoleInfo.setFriendlist("无");
            User.getInstance().setGameRoleInfo(XinyueUser.mActivity, gameRoleInfo, false);
            XinyueUser.mUserCallback.LoginCallback(xinyueResponse.code, xinyueResponse.jsonString);
        }

        @Override // com.bantuxiaomi.notifier.LoginNotifier
        public void onCancel() {
        }

        @Override // com.bantuxiaomi.notifier.LoginNotifier
        public void onFailed(String str, String str2) {
        }

        @Override // com.bantuxiaomi.notifier.LoginNotifier
        public void onSuccess(UserInfo userInfo) {
            String string;
            XinyueUser.mUserCallback.LogoutCallback(0, "{}");
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("uid", userInfo.getUID());
                jSONObject.put("token", userInfo.getToken());
                jSONObject.put("channelToken", userInfo.getChannelToken());
                jSONObject.put("channelCode", Extend.getInstance().getChannelType());
                string = jSONObject.toString();
            } catch (JSONException e) {
                e.printStackTrace();
                string = "";
            }
            XinyueSDK.sdkLogin(string.toString(), new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyueUser$4$$ExternalSyntheticLambda0
                @Override // com.xinyue.sdk.quick.XinyueHttpListener
                public final void OnResponse(XinyueResponse xinyueResponse) {
                    XinyueUser.mActivity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyueUser$4$$ExternalSyntheticLambda1
                        @Override // java.lang.Runnable
                        public final void run() {
                            XinyueUser.AnonymousClass4.lambda$onSuccess$0(xinyueResponse);
                        }
                    });
                }
            });
        }
    }

    public static void Exit() {
        Activity activity = mActivity;
        if (activity == null) {
            Log.e(TAG, "Login: [心悦 Quick 登录渠道]跳转 Activity 为空");
        } else {
            activity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyueUser$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    Sdk.getInstance().exit(XinyueUser.mActivity);
                }
            });
        }
    }

    public static String GetVersion() {
        return "2.11.9";
    }

    public static void Init(Activity activity, XinyueUserConfig xinyueUserConfig, XinyueUserCallback xinyueUserCallback) {
        Log.d(TAG, "----------------------------------------------------------------------------------");
        Log.d(TAG, ",--.   ,--. ,--.                                      ,---.   ,------.   ,--. ,--. ");
        Log.d(TAG, " \\  `.'  /  `--' ,--,--,  ,--. ,--. ,--.,--.  ,---.  '   .-'  |  .-.  \\  |  .'   / ");
        Log.d(TAG, "  .'    \\   ,--. |      \\  \\  '  /  |  ||  | | .-. : `.  `-.  |  |  \\  : |  .   '  ");
        Log.d(TAG, " /  .'.  \\  |  | |  ||  |   \\   '   '  ''  ' \\   --. .-'    | |  '--'  / |  |\\   \\ ");
        Log.d(TAG, "'--'   '--' `--' `--''--' .-'  /     `----'   `----' `-----'  `-------'  `--' '--' ");
        Log.d(TAG, "                          `---'                                                    ");
        Log.d(TAG, "----------------------------------------------------------------------------------");
        Log.e(TAG, "当前版本 : [" + GetVersion() + "]");
        if (activity == null) {
            Log.e(TAG, "初始化失败! activity 参数为空");
            return;
        }
        mActivity = activity;
        if (xinyueUserConfig == null) {
            Log.e(TAG, "初始化失败! config 参数为空");
            return;
        }
        mConfig = xinyueUserConfig;
        if (xinyueUserCallback == null) {
            Log.e(TAG, "初始化失败! callback 参数为空");
            return;
        }
        mUserCallback = xinyueUserCallback;
        mSharedPreferences = activity.getSharedPreferences("XINYUE_PRIVATE_SP", 0);
        mConfig.setDeviceXinyue(getUUID());
        XinyueSDK.sdkInit(mConfig, new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyueUser$$ExternalSyntheticLambda4
            @Override // com.xinyue.sdk.quick.XinyueHttpListener
            public final void OnResponse(XinyueResponse xinyueResponse) {
                XinyueUser.lambda$Init$1(xinyueResponse);
            }
        });
        XinyuePaySQLTools.getInstance(mActivity);
        XinyuePaySQLTools.getInstance(mActivity).getReadDBLink();
        XinyuePaySQLTools.getInstance(mActivity).getWriteDBLink();
        Log.d(TAG, "初始化方法结束。");
    }

    public static void Login() {
        Log.d(TAG, "开始登录！");
        if (mActivity == null) {
            Log.e(TAG, "Login: [心悦 Quick 登录渠道]跳转 Activity 为空");
            return;
        }
        try {
            Log.d(TAG, "Quick 调用登录。");
            mActivity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyueUser$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    User.getInstance().login(XinyueUser.mActivity);
                }
            });
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
        Log.d(TAG, "登录方法结束");
    }

    public static void Logout() {
        Log.d(TAG, "退出登录！");
        Activity activity = mActivity;
        if (activity == null) {
            Log.e(TAG, "Login: [心悦 Quick 登录渠道]跳转 Activity 为空");
        } else {
            activity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyueUser$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    User.getInstance().logout(XinyueUser.mActivity);
                }
            });
            Log.d(TAG, "退出登录方法结束。");
        }
    }

    public static Activity getContext() {
        return mActivity;
    }

    private static String getUUID() {
        String string = mSharedPreferences.getString("uuid", "");
        if (!string.isEmpty()) {
            return string;
        }
        String string2 = UUID.randomUUID().toString();
        saveUUID(string2);
        return string2;
    }

    public static String getUidToken() {
        return uidToken;
    }

    public static long getUuid() {
        return uuid;
    }

    public static String getUuidToken() {
        return uuidToken;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void initQuick() {
        Log.d(TAG, "初始化 Quick SDK。");
        Log.d(TAG, "Quick 设置初始化回调");
        Platform.getInstance().setInitNotifier(new InitNotifier() { // from class: com.xinyue.sdk.quick.XinyueUser.1
            @Override // com.bantuxiaomi.notifier.InitNotifier
            public void onFailed(String str, String str2) {
                Log.e(XinyueUser.TAG, "[心悦 Quick 登录渠道]初始化失败！: " + str + " trace = " + str2);
                XinyueUser.mUserCallback.InitCallback(1, str);
            }

            @Override // com.bantuxiaomi.notifier.InitNotifier
            public void onSuccess() {
                Log.d(XinyueUser.TAG, "[心悦 Quick 登录渠道]初始化成功！");
                XinyueUser.mUserCallback.InitCallback(0, "「心悦quick」渠道初始化成功");
            }
        });
        Log.d(TAG, "Quick 设置登录回调");
        Platform.getInstance().setLoginNotifier(new AnonymousClass2());
        Log.d(TAG, "Quick 设置退出登录回调");
        Platform.getInstance().setLogoutNotifier(new LogoutNotifier() { // from class: com.xinyue.sdk.quick.XinyueUser.3
            @Override // com.bantuxiaomi.notifier.LogoutNotifier
            public void onFailed(String str, String str2) {
            }

            @Override // com.bantuxiaomi.notifier.LogoutNotifier
            public void onSuccess() {
                XinyueUser.mUserCallback.LogoutCallback(0, "{}");
            }
        });
        Log.d(TAG, "Quick 设置切换账号回调");
        Platform.getInstance().setSwitchAccountNotifier(new AnonymousClass4());
        Log.d(TAG, "Quick 设置退出回调");
        Platform.getInstance().setExitNotifier(new ExitNotifier() { // from class: com.xinyue.sdk.quick.XinyueUser.5
            @Override // com.bantuxiaomi.notifier.ExitNotifier
            public void onFailed(String str, String str2) {
            }

            @Override // com.bantuxiaomi.notifier.ExitNotifier
            public void onSuccess() {
                XinyueUser.mUserCallback.ExitCallback(0, "{}");
            }
        });
        Log.d(TAG, "Quick 调用初始化方法。");
        Sdk sdk = Sdk.getInstance();
        Activity activity = mActivity;
        XinyueUserConfig xinyueUserConfig = mConfig;
        sdk.init(activity, xinyueUserConfig.QuickCode, xinyueUserConfig.QuickKey);
    }

    public static boolean isShowExitDialog() {
        return Platform.getInstance().isShowExitDialog();
    }

    static /* synthetic */ void lambda$Init$1(XinyueResponse xinyueResponse) {
        Log.d(TAG, a.a("Init: ").append(xinyueResponse.code).toString());
        Log.d(TAG, "Init: " + xinyueResponse.message);
        int i = xinyueResponse.code;
        if (i == 0) {
            mActivity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyueUser$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    XinyueUser.initQuick();
                }
            });
        } else {
            mUserCallback.InitCallback(i, xinyueResponse.message);
        }
    }

    public static String messageToJson(int i, String str, Object obj) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(com.xiaomi.onetrack.g.a.d, i);
            jSONObject.put("message", str);
            jSONObject.put("data", obj);
        } catch (JSONException e) {
            Log.e("[XinyueSDK]", a.a("MessageToJson: ").append(e.getMessage()).toString());
        }
        return jSONObject.toString();
    }

    public static void onActivityResult(Activity activity, int i, int i2, Intent intent) {
        Log.d(TAG, "onActivityResult: ");
        try {
            Sdk.getInstance().onActivityResult(activity, i, i2, intent);
        } catch (Exception unused) {
        }
    }

    public static void onCreate(Activity activity) {
        Log.d(TAG, "onCreate: ");
        try {
            Sdk.getInstance().onCreate(activity);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    public static void onDestroy(Activity activity) {
        Log.d(TAG, "onDestroy: ");
        try {
            Sdk.getInstance().onDestroy(activity);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    public static void onNewIntent(Intent intent) {
        Log.d(TAG, "onNewIntent: ");
        try {
            Sdk.getInstance().onNewIntent(intent);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    public static void onPause(Activity activity) {
        Log.d(TAG, "onPause: ");
        try {
            Sdk.getInstance().onPause(activity);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    public static void onRestart(Activity activity) {
        Log.d(TAG, "onRestart: ");
        try {
            Sdk.getInstance().onRestart(activity);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    public static void onResume(Activity activity) {
        Log.d(TAG, "onResume: ");
        try {
            Sdk.getInstance().onResume(activity);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    public static void onStart(Activity activity) {
        Log.d(TAG, "onStart: ");
        try {
            Sdk.getInstance().onStart(activity);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    public static void onStop(Activity activity) {
        Log.d(TAG, "onStop: ");
        try {
            Sdk.getInstance().onStop(activity);
        } catch (Exception e) {
            Log.e(TAG, e.getMessage());
        }
    }

    private static void saveUUID(String str) {
        SharedPreferences.Editor editorEdit = mSharedPreferences.edit();
        editorEdit.putString("uuid", str);
        editorEdit.apply();
    }

    public static void setGameRoleInfo(String str) {
        GameRoleInfo gameRoleInfo = new GameRoleInfo();
        gameRoleInfo.setServerID("1");
        gameRoleInfo.setServerName("Justice");
        gameRoleInfo.setGameRoleName("ksnServer");
        gameRoleInfo.setGameRoleID(str);
        gameRoleInfo.setGameUserLevel("12");
        gameRoleInfo.setVipLevel("9");
        gameRoleInfo.setGameBalance("1028473");
        gameRoleInfo.setGameUserLevel("12");
        gameRoleInfo.setPartyName("无敌联盟");
        gameRoleInfo.setRoleCreateTime("1473141432");
        gameRoleInfo.setPartyId("1100");
        gameRoleInfo.setGameRoleGender("男");
        gameRoleInfo.setGameRolePower("38");
        gameRoleInfo.setPartyRoleId("11");
        gameRoleInfo.setPartyRoleName("帮主");
        gameRoleInfo.setProfessionId("38");
        gameRoleInfo.setProfession("法师");
        gameRoleInfo.setFriendlist("无");
        User.getInstance().setGameRoleInfo(mActivity, gameRoleInfo, false);
    }

    public static void setIsLandScape(boolean z) {
        Platform.getInstance().setIsLandScape(z);
    }

    public static void setUidToken(String str) {
        uidToken = str;
    }

    public static void setUuid(long j) {
        uuid = j;
    }

    public static void setUuidToken(String str) {
        uuidToken = str;
    }
}
