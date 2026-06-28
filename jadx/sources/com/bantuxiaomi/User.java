package com.bantuxiaomi;

import android.app.Activity;
import android.content.Context;
import android.util.Log;
import android.widget.Toast;
import com.bantuxiaomi.apiadapter.IAdapterFactory;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.LevelNode;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.ex.ExNode;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.utility.AppConfig;
import com.bantuxiaomi.utility.a;
import com.bantuxiaomi.utility.i;

/* JADX INFO: loaded from: classes.dex */
public class User {
    private static final String d = "BaseLib.User";
    private static User e = null;
    private IAdapterFactory f;
    private UserInfo g = null;
    private boolean h = true;
    public boolean a = true;
    public boolean b = true;
    public boolean c = true;
    private boolean i = true;
    private boolean j = true;

    private User() {
        this.f = null;
        this.f = a.a();
    }

    public static User getInstance() {
        if (e == null) {
            e = new User();
        }
        return e;
    }

    public void login(Activity activity) {
        try {
            doLogin(activity);
        } catch (Exception e2) {
            Log.e(d, "=>User.login erro, msg = " + e2.toString());
            doLogin(activity);
        }
    }

    public void doLogin(final Activity activity) {
        try {
            Connect.getInstance().c();
            PluginManager.a().a(PluginNode.BEFORE_LOGIN, activity);
            if (!AppConfig.getInstance().getIsCloseServer().booleanValue()) {
                if (this.h) {
                    this.h = false;
                }
                this.f.adtUser().login(activity);
            } else {
                Log.e(d, "=>doLogin server colsed, msg = " + AppConfig.getInstance().getColseServerMsg());
                activity.runOnUiThread(new Runnable() { // from class: com.bantuxiaomi.User.1
                    @Override // java.lang.Runnable
                    public void run() {
                        Toast.makeText(activity, AppConfig.getInstance().getColseServerMsg(), 1).show();
                    }
                });
            }
        } catch (Exception ex) {
            Log.e(d, "=>doLogin Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
            ExCollector.reportError(ex, ExNode.LOGIN);
        }
    }

    public void setGameRoleInfo(Activity activity, GameRoleInfo roleInfo, boolean createRole) {
        try {
            i.a(roleInfo);
            Log.d(d, "setGameRoleInfo: " + createRole);
            UserInfo userInfo = getInstance().getUserInfo();
            if (userInfo != null) {
                Connect.getInstance().a(activity, userInfo, roleInfo);
            } else {
                Log.e(d, "用户未登陆，无法更新RoleInfo");
            }
            if (roleInfo != null && roleInfo.getGameRoleName() != null) {
                ExCollector.c = roleInfo.getGameRoleName();
                ExCollector.b = roleInfo.getGameRoleID();
            }
            if (createRole && this.j) {
                Sdk.getInstance().getActivity();
                this.j = false;
            }
            this.f.adtUser().setGameRoleInfo(activity, roleInfo, createRole);
            PluginManager.a().a(PluginNode.SET_GAME_ROLE, Sdk.getInstance().getActivity(), roleInfo, Boolean.valueOf(createRole));
        } catch (Exception ex) {
            Log.e(d, "=>setGameRoleInfo Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
            ExCollector.reportError(ex, ExNode.LOGIN);
        }
    }

    public void gamescenario(Context ctx, String uid, String username, GameRoleInfo roleInfo, String sceneName, LevelNode type, String desc) {
        try {
            Connect.getInstance().a(ctx, uid, username, roleInfo, sceneName, type, desc);
        } catch (Exception ex) {
            Log.e(d, "=>gamescenario Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
            ExCollector.reportError(ex, ExNode.GAMESCENARIO);
        }
    }

    public void chatfilter(Context ctx, String uid, String userName, GameRoleInfo roleInfo, String message) {
        try {
            Connect.getInstance().a(ctx, uid, userName, roleInfo, message);
        } catch (Exception ex) {
            Log.e(d, "=>message Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
            ExCollector.reportError(ex, ExNode.CHATFILTER);
        }
    }

    @Deprecated
    public UserInfo getUserInfo(Activity activity) {
        return this.g;
    }

    public UserInfo getUserInfo() {
        return this.g;
    }

    public void setUserInfo(UserInfo userInfo) {
        this.g = userInfo;
    }

    public boolean isLogin(Activity activity) {
        return getInstance().getUserInfo() != null;
    }

    public void logout(Activity activity) {
        try {
            PluginManager.a().a(PluginNode.BEFORE_LOGOUT, activity);
            if (this.i) {
                Sdk.getInstance().getActivity();
                this.i = false;
            }
            Payment.getInstance().a = false;
            this.f.adtUser().logout(activity);
        } catch (Exception ex) {
            Log.e(d, "=>doLogout Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
            ExCollector.reportError(ex, ExNode.LOGOUT);
        }
    }
}
