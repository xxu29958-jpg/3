package com.bantuxiaomi;

import android.app.Activity;
import android.util.Log;
import com.bantuxiaomi.apiadapter.IAdapterFactory;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.utility.AppConfig;
import com.bantuxiaomi.utility.a;
import com.bantuxiaomi.utility.f;
import com.bantuxiaomi.utility.k;

/* JADX INFO: loaded from: classes.dex */
public class Extend {
    private static Extend a = null;
    private IAdapterFactory b;

    private Extend() {
        this.b = null;
        this.b = a.a();
    }

    public static Extend getInstance() {
        if (a == null) {
            a = new Extend();
        }
        return a;
    }

    public int getChannelType() {
        return AppConfig.getInstance().getCheckChannelType();
    }

    public int getParentChannelType() {
        return AppConfig.getInstance().getConfigValue("parent_channelcode").equals("") ? AppConfig.getInstance().getChannelType() : Integer.valueOf(AppConfig.getInstance().getConfigValue("parent_channelcode")).intValue();
    }

    public String getExtrasConfig(String key) {
        return AppConfig.getInstance().getConfigValue(key);
    }

    public String getDeviceID(Activity activity) {
        try {
            return f.a(activity).a();
        } catch (Exception e) {
            Log.e("quick", "getDeviceID erro" + e.toString());
            return "";
        }
    }

    public String getOAID(Activity activity) {
        try {
            return AppConfig.getInstance().getOaid();
        } catch (Exception e) {
            Log.e("quick", "getOaid erro" + e.toString());
            return "";
        }
    }

    public boolean isFunctionSupported(int funcType) {
        if (funcType == 105) {
            return true;
        }
        return this.b.adtExtend().isFunctionSupported(funcType);
    }

    public void uploadNode(Activity activity, String eventCode, String eventParams) {
        k.a(activity, eventCode, eventParams, null);
    }

    public void uploadNode(Activity activity, String eventCode, String eventParams, String deviceID) {
        k.a(activity, eventCode, eventParams, deviceID);
    }

    public void callPlugin(Activity activity, int funcType, Object... infos) {
        Log.d("BaseLib1", "callPlugin  funcType : " + funcType);
        PluginManager.a().a(PluginNode.AT_CALL_EXTEND_FUNCTION, activity, Integer.valueOf(funcType), infos);
    }

    public void callPlugin(Activity activity, int funcType, BaseCallBack callBack, Object... infos) {
        Log.d("BaseLib2", "callPlugin  funcType : " + funcType);
        PluginManager.a().a(PluginNode.AT_CALL_EXTEND_FUNCTION, callBack, activity, Integer.valueOf(funcType), infos);
    }

    public void callPluginAD(Activity activity, int funcType, BaseCallBack callBack, Object... infos) {
        Log.d("BaseLib3", "callPlugin  funcType : " + funcType);
        PluginManager.a().a(PluginNode.AT_CALL_EXTEND_FUNCTION, callBack, activity, Integer.valueOf(funcType), infos);
    }

    public void callAD(Activity activity, int funcType, String adParams, BaseCallBack callBack, Object... infos) {
        Log.d("BaseLib3", "callPlugin  funcType : " + funcType);
        PluginManager.a().a(activity, PluginNode.CALL_AD, funcType, adParams, callBack, infos);
    }

    public String callFunction(Activity activity, int funcType) {
        PluginManager.a().a(PluginNode.AT_CALL_EXTEND_FUNCTION, activity, Integer.valueOf(funcType));
        return this.b.adtExtend().callFunction(activity, funcType);
    }

    public void callFunctionWithParams(Activity activity, int funcType, Object... infos) {
        PluginManager.a().a(PluginNode.AT_CALL_EXTEND_FUNCTION, activity, Integer.valueOf(funcType), infos);
        this.b.adtExtend().callFunctionWithParams(activity, funcType, infos);
    }

    public void callFunctionWithParamsCallBack(Activity activity, int funcType, BaseCallBack callBack, Object... infos) {
        PluginManager.a().a(PluginNode.AT_CALL_EXTEND_FUNCTION, activity, Integer.valueOf(funcType), infos);
        if (funcType == 105) {
            PluginManager.a().a(PluginNode.AT_CALL_EXTEND_FUNCTION, activity, 10087, new Object[]{User.getInstance().getUserInfo()});
        }
        this.b.adtExtend().callFunctionWithParamsCallBack(activity, funcType, callBack, infos);
    }
}
