package com.bantuxiaomi.apiadapter.xiaomi;

import android.app.Activity;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.apiadapter.IUserAdapter;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.ex.ExNode;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.notifier.LoginNotifier;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.OnLoginProcessListener;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.report.SDefine;

/* JADX INFO: loaded from: classes.dex */
public class UserAdapter implements IUserAdapter {
    private static UserInfo userInfo;
    MiAccountInfo miAccountInfo;
    private final String tag = ActivityAdapter.tag;

    public void silenceLogin(Activity activity) {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void getVerifiedInfo(Activity activity, final UserInfo userInfo2) {
        Connect.getInstance().login(activity, userInfo2, new LoginNotifier() { // from class: com.bantuxiaomi.apiadapter.xiaomi.UserAdapter.1
            @Override // com.bantuxiaomi.notifier.LoginNotifier
            public void onSuccess(UserInfo userInfo3) {
                Log.d(ActivityAdapter.tag, "arg0.getUID()=======" + userInfo3.getUID());
                Log.d(ActivityAdapter.tag, "arg0.getUserName()=======" + userInfo3.getUserName());
                Log.d(ActivityAdapter.tag, "arg0.getToken()=======" + userInfo3.getToken());
                Log.d(ActivityAdapter.tag, "arg0.getChannelToken()=======" + userInfo3.getChannelToken());
                Log.d(ActivityAdapter.tag, "arg0.getRealName()=======" + userInfo3.getRealName());
                Log.d(ActivityAdapter.tag, "arg0.getAge()=======" + userInfo3.getAge());
                Log.d(ActivityAdapter.tag, "arg0.getExtra()=======" + userInfo3.getExtra());
                int i = 0;
                boolean z = !TextUtils.isEmpty(userInfo3.getRealName()) && userInfo3.getRealName().equals("1");
                if (!TextUtils.isEmpty(userInfo3.getAge()) && userInfo3.getAge().equals("18")) {
                    i = 18;
                }
                userInfo2.setAge(i < 18 ? SDefine.p : "18");
                userInfo2.setRealName(userInfo3.getRealName());
                ExtendAdapter.getInstance().setAdultChannel(z);
                ExtendAdapter.getInstance().setAgeChannel(i);
                if (Platform.getInstance().getLoginNotifier() != null) {
                    Platform.getInstance().getLoginNotifier().onSuccess(userInfo3);
                }
            }

            @Override // com.bantuxiaomi.notifier.LoginNotifier
            public void onFailed(String str, String str2) {
                if (Platform.getInstance().getLoginNotifier() != null) {
                    Platform.getInstance().getLoginNotifier().onFailed(str, str2);
                }
            }

            @Override // com.bantuxiaomi.notifier.LoginNotifier
            public void onCancel() {
                if (Platform.getInstance().getLoginNotifier() != null) {
                    Platform.getInstance().getLoginNotifier().onCancel();
                }
            }
        });
    }

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public void login(final Activity activity) {
        Log.d(ActivityAdapter.tag, "login");
        try {
            MiCommplatform.getInstance().miLogin(activity, new OnLoginProcessListener() { // from class: com.bantuxiaomi.apiadapter.xiaomi.UserAdapter.2
                @Override // com.xiaomi.gamecenter.sdk.OnLoginProcessListener
                public void finishLoginProcess(int i, MiAccountInfo miAccountInfo) {
                    Log.d("login finishLoginProcess code = ", String.valueOf(i));
                    if (i == -18006) {
                        Log.d(ActivityAdapter.tag, "login error, failed");
                        if (Platform.getInstance().getLoginNotifier() != null) {
                            Platform.getInstance().getLoginNotifier().onFailed("登录失败:MI_XIAOMI_PAYMENT_ERROR_ACTION_EXECUTED", "未知");
                            return;
                        }
                        return;
                    }
                    if (i == -102) {
                        Log.d(ActivityAdapter.tag, "login failed");
                        if (Platform.getInstance().getLoginNotifier() != null) {
                            Platform.getInstance().getLoginNotifier().onFailed("登录失败:MI_XIAOMI_PAYMENT_ERROR_LOGIN_FAIL", "");
                            return;
                        }
                        return;
                    }
                    if (i == -12) {
                        Log.d(ActivityAdapter.tag, "login cancel");
                        if (Platform.getInstance().getLoginNotifier() != null) {
                            Platform.getInstance().getLoginNotifier().onCancel();
                            return;
                        }
                        return;
                    }
                    if (i == 0) {
                        Log.d(ActivityAdapter.tag, "login success");
                        UserAdapter.this.miAccountInfo = miAccountInfo;
                        UserAdapter.userInfo = new UserInfo();
                        UserAdapter.userInfo.setUID(String.valueOf(miAccountInfo.getUid()));
                        UserAdapter.userInfo.setUserName(miAccountInfo.getNikename());
                        UserAdapter.userInfo.setToken(miAccountInfo.getSessionId());
                        UserAdapter.this.getVerifiedInfo(activity, UserAdapter.userInfo);
                        return;
                    }
                    Log.d(ActivityAdapter.tag, "login failed, unknow error");
                    if (Platform.getInstance().getLoginNotifier() != null) {
                        Platform.getInstance().getLoginNotifier().onFailed("登录失败:未知", "未知");
                    }
                }
            });
        } catch (Exception e) {
            Log.e(ActivityAdapter.tag, "login Exception");
            ExUtils.printThrowableInfo(e);
            ExCollector.reportError(e, ExNode.LOGIN);
            if (Platform.getInstance().getLoginNotifier() != null) {
                Platform.getInstance().getLoginNotifier().onFailed(e.getMessage(), e.getStackTrace().toString());
            }
        }
    }

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public void logout(Activity activity) {
        Log.d(ActivityAdapter.tag, "logout");
        try {
            userInfo = null;
            if (Platform.getInstance().getLogoutNotifier() != null) {
                Platform.getInstance().getLogoutNotifier().onSuccess();
            }
        } catch (Exception e) {
            Log.e(ActivityAdapter.tag, "logout Exception");
            ExUtils.printThrowableInfo(e);
            ExCollector.reportError(e, ExNode.LOGOUT);
        }
    }

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public UserInfo getUserInfo(Activity activity) {
        return userInfo;
    }

    public static UserAdapter getInstance() {
        return AdapterHolder.adapter;
    }

    private static class AdapterHolder {
        private static UserAdapter adapter = new UserAdapter();

        private AdapterHolder() {
        }
    }

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public void setGameRoleInfo(Activity activity, GameRoleInfo gameRoleInfo, boolean z) {
        Log.d(ActivityAdapter.tag, "setGameRoleInfo");
    }
}
