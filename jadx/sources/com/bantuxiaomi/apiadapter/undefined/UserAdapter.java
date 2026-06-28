package com.bantuxiaomi.apiadapter.undefined;

import android.app.Activity;
import android.content.DialogInterface;
import android.text.TextUtils;
import android.util.Log;
import android.widget.Toast;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.apiadapter.IUserAdapter;
import com.bantuxiaomi.apiadapter.channel.check.AlertDialog;
import com.bantuxiaomi.apiadapter.channel.check.ab;
import com.bantuxiaomi.apiadapter.channel.check.g;
import com.bantuxiaomi.apiadapter.channel.check.j;
import com.bantuxiaomi.apiadapter.channel.check.p;
import com.bantuxiaomi.apiadapter.channel.check.q;
import com.bantuxiaomi.apiadapter.channel.check.z;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.utility.AppConfig;
import java.security.MessageDigest;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class UserAdapter implements IUserAdapter {
    private q c;
    private j d;
    private UserInfo a = null;
    private final String b = "quicksdk apiadapter.undefined";
    private boolean e = true;

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public void login(final Activity activity) {
        Log.d("quicksdk apiadapter.undefined", "login");
        g.o().h();
        this.d = new j(activity);
        if (this.e) {
            this.e = false;
            List<String> problems = g.o().m();
            String isShowDialogStr = AppConfig.getInstance().getConfigValue("show_alert_dialog");
            boolean isShow = "false".equals(isShowDialogStr) ? false : true;
            if (!problems.isEmpty() && isShow) {
                ab warnAlertDialogLayout = new ab(activity);
                warnAlertDialogLayout.a(problems);
                new AlertDialog(warnAlertDialogLayout) { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.1
                    @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                    public final void onDismiss() {
                        UserAdapter.this.showLoginAlertDialog(activity);
                    }
                }.show();
                return;
            }
            showLoginAlertDialog(activity);
            return;
        }
        showLoginAlertDialog(activity);
    }

    public void switchAccount(final Activity activity) {
        this.c = new q.a(activity).a("QuickSDK登录").a("成功", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialog, int which) {
                dialog.dismiss();
                z.b();
                UserAdapter.this.a = new UserInfo();
                UserAdapter.this.a.setUserName(UserAdapter.this.c.a());
                UserAdapter.this.a.setUID(UserAdapter.this.getUid(UserAdapter.this.a.getUserName()));
                UserAdapter.this.a.setToken("000000001");
                Connect.getInstance().login(activity, UserAdapter.this.a, Platform.getInstance().getSwitchAccountNotifier());
            }
        }).b("失败", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialog, int which) {
                if (Platform.getInstance().getSwitchAccountNotifier() != null) {
                    Platform.getInstance().getSwitchAccountNotifier().onFailed("登录失败信息，正在测试登陆失败", "登陆失败的trace");
                }
            }
        }).a(new DialogInterface.OnCancelListener() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.4
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface arg0) {
                if (Platform.getInstance().getSwitchAccountNotifier() != null) {
                    Platform.getInstance().getSwitchAccountNotifier().onCancel();
                }
            }
        }).a();
        this.c.show();
    }

    public void showLoginAlertDialog(final Activity activity) {
        if (this.d.c()) {
            new AlertDialog(new p(activity)) { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.5
                @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                public final void onDismiss() {
                    UserAdapter.this.showLoginDialog(activity);
                }
            }.show();
            this.d.b();
        } else {
            showLoginDialog(activity);
        }
    }

    public void showLoginDialog(final Activity activity) {
        this.c = new q.a(activity).a("QuickSDK登录").a("成功", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialog, int which) {
                String username = UserAdapter.this.c.a();
                if (TextUtils.isEmpty(username)) {
                    Activity activity2 = activity;
                    final Activity activity3 = activity;
                    activity2.runOnUiThread(new Runnable() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.6.1
                        @Override // java.lang.Runnable
                        public final void run() {
                            Toast.makeText(activity3, "账号不能为空，请输入", 1).show();
                        }
                    });
                    return;
                }
                dialog.dismiss();
                z.b();
                UserAdapter.this.a = new UserInfo();
                UserAdapter.this.a.setUserName(username);
                UserAdapter.this.a.setUID(UserAdapter.this.getUid(UserAdapter.this.a.getUserName()));
                UserAdapter.this.a.setToken("000000001");
                Connect.getInstance().login(activity, UserAdapter.this.a, Platform.getInstance().getLoginNotifier());
            }
        }).b("失败", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.7
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialog, int which) {
                if (Platform.getInstance().getLoginNotifier() != null) {
                    Platform.getInstance().getLoginNotifier().onFailed("登录失败信息，正在测试登陆失败", "登陆失败的trace");
                }
            }
        }).a(new DialogInterface.OnCancelListener() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.8
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface arg0) {
                if (Platform.getInstance().getLoginNotifier() != null) {
                    Platform.getInstance().getLoginNotifier().onCancel();
                }
            }
        }).a();
        this.c.show();
    }

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public void logout(Activity activity) {
        Log.d("quicksdk apiadapter.undefined", "logout");
        g.o().j();
        this.a = null;
        z.a();
        if (Platform.getInstance().getLogoutNotifier() != null) {
            Platform.getInstance().getLogoutNotifier().onSuccess();
        }
    }

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public void setGameRoleInfo(Activity activity, final GameRoleInfo roleInfo, final boolean createRole) {
        Log.d("quicksdk apiadapter.undefined", "setGameRoleInfo");
        activity.runOnUiThread(new Runnable() { // from class: com.bantuxiaomi.apiadapter.undefined.UserAdapter.9
            @Override // java.lang.Runnable
            public final void run() {
                g.o().a(roleInfo, createRole);
            }
        });
    }

    private static class a {
        private static UserAdapter a = new UserAdapter();

        private a() {
        }
    }

    public static UserAdapter getInstance() {
        return a.a;
    }

    @Override // com.bantuxiaomi.apiadapter.IUserAdapter
    public UserInfo getUserInfo(Activity activity) {
        return this.a;
    }

    public String getUid(String originUid) {
        String uid = String.valueOf(get32Md5(originUid)) + "@_()";
        Log.d("quicksdk apiadapter.undefined", "uid is " + uid);
        return uid;
    }

    public String get32Md5(String content) {
        char[] hexDigits = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
        try {
            byte[] btInput = content.getBytes();
            MessageDigest mdInst = MessageDigest.getInstance("MD5");
            mdInst.update(btInput);
            byte[] md = mdInst.digest();
            int j = md.length;
            char[] str = new char[j * 2];
            int k = 0;
            for (byte byte0 : md) {
                int k2 = k + 1;
                str[k] = hexDigits[(byte0 >>> 4) & 15];
                k = k2 + 1;
                str[k2] = hexDigits[byte0 & 15];
            }
            return new String(str);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
