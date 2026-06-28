package cn.thinkingdata.thirdparty;

import cn.thinkingdata.android.ThinkingAnalyticsSDK;
import cn.thinkingdata.android.utils.TDLog;
import java.lang.reflect.Field;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class TAApplovinUserSyncData extends AbstractSyncThirdData {
    private Object mObj;
    private ThinkingAnalyticsSDK mThinkingSdk;

    public TAApplovinUserSyncData(ThinkingAnalyticsSDK thinkingAnalyticsSDK, Object obj) {
        this.mThinkingSdk = thinkingAnalyticsSDK;
        this.mObj = obj;
    }

    @Override // cn.thinkingdata.thirdparty.ISyncThirdPartyData
    public void syncThirdPartyData() {
        Object objInvoke;
        TDLog.d("ThinkingAnalytics.SyncData", "开始同步ApplovinUser数据");
        try {
            if (this.mObj == null) {
                TDLog.e("ThinkingAnalytics.SyncData", "ApplovinUser数据同步失败：广告对象为null");
                return;
            }
            JSONObject jSONObject = new JSONObject();
            Object obj = this.mObj;
            if (obj instanceof Map) {
                Map<String, Object> mapHandleMap = handleMap(obj);
                if (mapHandleMap != null) {
                    for (String str : mapHandleMap.keySet()) {
                        jSONObject.put(str, mapHandleMap.get(str));
                    }
                }
            } else {
                Class<?> cls = obj.getClass();
                jSONObject.put("revenue", cls.getDeclaredMethod("getRevenue", new Class[0]).invoke(this.mObj, new Object[0]));
                jSONObject.put("networkName", cls.getDeclaredMethod("getNetworkName", new Class[0]).invoke(this.mObj, new Object[0]));
                jSONObject.put("adUnitId", cls.getDeclaredMethod("getAdUnitId", new Class[0]).invoke(this.mObj, new Object[0]));
                Object objInvoke2 = cls.getDeclaredMethod("getFormat", new Class[0]).invoke(this.mObj, new Object[0]);
                if (objInvoke2 != null) {
                    jSONObject.put("adFormat", objInvoke2.toString());
                }
                jSONObject.put("placement", cls.getDeclaredMethod("getPlacement", new Class[0]).invoke(this.mObj, new Object[0]));
                Object applovinInstance = getApplovinInstance();
                if (applovinInstance != null && (objInvoke = applovinInstance.getClass().getMethod("getConfiguration", new Class[0]).invoke(applovinInstance, new Object[0])) != null) {
                    jSONObject.put("countryCode", objInvoke.getClass().getMethod("getCountryCode", new Class[0]).invoke(objInvoke, new Object[0]));
                }
            }
            ThinkingAnalyticsSDK thinkingAnalyticsSDK = this.mThinkingSdk;
            if (thinkingAnalyticsSDK != null) {
                thinkingAnalyticsSDK.track(TAThirdConstants.APPLOVIN_EVENT_NAME, jSONObject);
            }
            TDLog.d("ThinkingAnalytics.SyncData", "ApplovinUser数据同步成功");
        } catch (Exception e) {
            TDLog.e("ThinkingAnalytics.SyncData", "开始同步ApplovinUser同步失败:" + e.getMessage());
            e.printStackTrace();
        }
    }

    private Object getApplovinInstance() throws Exception {
        Field declaredField = Class.forName("com.applovin.sdk.AppLovinSdk").getDeclaredField("sdkInstances");
        declaredField.setAccessible(true);
        Map map = (Map) declaredField.get(null);
        if (map != null) {
            Iterator it = map.keySet().iterator();
            if (it.hasNext()) {
                return map.get((String) it.next());
            }
        }
        return null;
    }
}
