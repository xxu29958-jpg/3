package com.qk.plugin.qkfx;

import android.app.Activity;
import android.os.Handler;
import android.util.Log;
import com.quicksdk.User;
import com.quicksdk.entity.GameRoleInfo;
import com.quicksdk.entity.UserInfo;
import com.quicksdk.net.ApiResult;
import com.quicksdk.net.Connect;
import com.quicksdk.plugin.IPlugin;
import com.quicksdk.utility.AppConfig;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class SetGameRolePlugin implements IPlugin {
    Handler handelHandler;
    private AlertDialog dialog = null;
    private GameRoleInfo roleInfo = null;
    private Activity activity = null;
    private UserInfo userInfo = null;
    private Connect connect = Connect.getInstance();

    public void callPlugin(Object... objects) {
        Log.d(Manager.TAG, "call SetGameRolePlugin");
        this.userInfo = User.getInstance().getUserInfo();
        try {
            if (AppConfig.getInstance().getConfigValue("trueNameCheck").contains("happilygame")) {
                if (this.userInfo != null && this.userInfo.isStopCreateRole() && this.dialog == null) {
                    this.activity = (Activity) objects[0];
                    this.roleInfo = (GameRoleInfo) objects[1];
                    new Thread(new Runnable() { // from class: com.qk.plugin.qkfx.SetGameRolePlugin.1
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                HashMap<String, Object> paramsMap = new HashMap<>();
                                paramsMap.put("uid", SetGameRolePlugin.this.userInfo.getUID());
                                paramsMap.put("gameRoleID", SetGameRolePlugin.this.roleInfo.getGameRoleID());
                                ApiResult<JSONObject> result = SetGameRolePlugin.this.connect.extramsNetApi(SetGameRolePlugin.this.activity, "/v2/sys/checkInfo", paramsMap);
                                Log.d(Manager.TAG, "checkInfo: " + ((JSONObject) result.getData()).toString() + "  getStopCreateTime: " + SetGameRolePlugin.this.userInfo.getStopCreateTime());
                                JSONObject sysInfo = ((JSONObject) result.getData()).getJSONObject("sysInfo");
                                JSONObject sysRole = ((JSONObject) result.getData()).getJSONObject("roleInfo");
                                if (sysInfo != null && sysRole != null) {
                                    long crtime = Integer.parseInt(sysRole.getString("createTime"));
                                    long stopCreateTime = Integer.parseInt(sysInfo.getString("createTime"));
                                    if (crtime > stopCreateTime) {
                                        SetGameRolePlugin.this.activity.runOnUiThread(new Runnable() { // from class: com.qk.plugin.qkfx.SetGameRolePlugin.1.1
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                SetGameRolePlugin.this.dialog = new AlertDialog(SetGameRolePlugin.this.activity);
                                                SetGameRolePlugin.this.dialog.show();
                                            }
                                        });
                                    }
                                }
                            } catch (Exception e) {
                                e.printStackTrace();
                                Log.d(Manager.TAG, "request erro ");
                            }
                        }
                    }).start();
                } else if (this.userInfo == null) {
                    Log.d(Manager.TAG, "userInfo = null ");
                } else {
                    Log.d(Manager.TAG, "userInfo.isStopCreateRole()  " + this.userInfo.isStopCreateRole());
                }
            } else if (this.userInfo != null && this.userInfo.isStopCreateRole() && this.dialog == null) {
                this.activity = (Activity) objects[0];
                this.roleInfo = (GameRoleInfo) objects[1];
                if (this.activity != null && this.roleInfo != null && this.roleInfo.getGameRoleID() != null && this.roleInfo.getRoleCreateTime() != null && !this.roleInfo.getRoleCreateTime().equals("")) {
                    long crtime = Integer.parseInt(this.roleInfo.getRoleCreateTime());
                    long stopCreateTime = Integer.parseInt(this.userInfo.getStopCreateTime());
                    Log.d(Manager.TAG, "禁止时间   stopCreateTime： " + stopCreateTime + "  创角时间： " + crtime);
                    if (crtime > stopCreateTime) {
                        this.activity.runOnUiThread(new Runnable() { // from class: com.qk.plugin.qkfx.SetGameRolePlugin.2
                            @Override // java.lang.Runnable
                            public void run() {
                                SetGameRolePlugin.this.dialog = new AlertDialog(SetGameRolePlugin.this.activity);
                                SetGameRolePlugin.this.dialog.show();
                            }
                        });
                    }
                } else {
                    Log.d(Manager.TAG, "无法获取到roleInfo中的数据");
                }
            } else {
                Log.e(Manager.TAG, "erro ");
            }
        } catch (Exception e) {
            Log.d(Manager.TAG, "解析createTime失败");
            e.printStackTrace();
        }
    }
}
