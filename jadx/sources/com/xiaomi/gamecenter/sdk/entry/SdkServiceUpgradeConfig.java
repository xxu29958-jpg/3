package com.xiaomi.gamecenter.sdk.entry;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.j;
import java.util.Calendar;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class SdkServiceUpgradeConfig {
    private static SdkServiceUpgradeBean bean;
    public static ChangeQuickRedirect changeQuickRedirect;
    private static SdkServiceUpgradeConfig instance;

    private SdkServiceUpgradeBean getConfigFromLocal() throws Throwable {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 667, new Class[0], SdkServiceUpgradeBean.class);
        if (patchProxyResultProxy.isSupported) {
            return (SdkServiceUpgradeBean) patchProxyResultProxy.result;
        }
        String strA = j.c().a("SdkServiceUpgradeConfig");
        try {
            if (TextUtils.isEmpty(strA)) {
                return null;
            }
            SdkServiceUpgradeBean sdkServiceUpgradeBean = new SdkServiceUpgradeBean(new JSONObject(strA));
            bean = sdkServiceUpgradeBean;
            return sdkServiceUpgradeBean;
        } catch (JSONException e) {
            Logger.e(e.toString());
            return null;
        }
    }

    public static SdkServiceUpgradeConfig getInstance() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 663, new Class[0], SdkServiceUpgradeConfig.class);
        if (patchProxyResultProxy.isSupported) {
            return (SdkServiceUpgradeConfig) patchProxyResultProxy.result;
        }
        if (instance == null) {
            synchronized (SdkServiceUpgradeConfig.class) {
                if (instance == null) {
                    instance = new SdkServiceUpgradeConfig();
                }
            }
        }
        return instance;
    }

    private void saveConfigToLocal(JSONObject jSONObject) throws Throwable {
        if (PatchProxy.proxy(new Object[]{jSONObject}, this, changeQuickRedirect, false, 666, new Class[]{JSONObject.class}, Void.TYPE).isSupported) {
            return;
        }
        j.c().b("SdkServiceUpgradeConfig", jSONObject.toString());
        j.c().b();
    }

    public SdkServiceUpgradeBean getConfig() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 665, new Class[0], SdkServiceUpgradeBean.class);
        if (patchProxyResultProxy.isSupported) {
            return (SdkServiceUpgradeBean) patchProxyResultProxy.result;
        }
        SdkServiceUpgradeBean sdkServiceUpgradeBean = bean;
        return sdkServiceUpgradeBean != null ? sdkServiceUpgradeBean : getConfigFromLocal();
    }

    public boolean isDialogUnExhaust(String str, int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, 668, new Class[]{String.class, Integer.TYPE}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        int i2 = Calendar.getInstance().get(6);
        String[] strArrSplit = j.c().a(str + "_exit_maintenance_", i2 + "_0").split("_");
        int i3 = Integer.parseInt(strArrSplit[0]);
        int i4 = Integer.parseInt(strArrSplit[1]);
        if (i2 != i3) {
            i4 = 0;
        }
        return i4 >= 0 && i4 < i;
    }

    public void parseConfig(JSONObject jSONObject) throws Throwable {
        JSONObject jSONObjectOptJSONObject;
        if (PatchProxy.proxy(new Object[]{jSONObject}, this, changeQuickRedirect, false, 664, new Class[]{JSONObject.class}, Void.TYPE).isSupported || (jSONObjectOptJSONObject = jSONObject.optJSONObject("sdkServiceUpgradeConfigRsp")) == null) {
            return;
        }
        bean = new SdkServiceUpgradeBean(jSONObjectOptJSONObject);
        saveConfigToLocal(jSONObjectOptJSONObject);
    }

    public void saveShowDialog(String str, int i) throws Throwable {
        if (PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, 669, new Class[]{String.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        int i2 = Calendar.getInstance().get(6);
        int i3 = Integer.parseInt(j.c().a(str + "_exit_maintenance_", i2 + "_0").split("_")[1]) + 1;
        if (i3 > i) {
            return;
        }
        j.c().b(str + "_exit_maintenance_", i2 + "_" + i3);
        j.c().b();
    }
}
