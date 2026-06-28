package cn.thinkingdata.thirdparty;

import cn.thinkingdata.android.utils.TDLog;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class TAApplovinImpressionSyncData extends AbstractSyncThirdData {
    public TAApplovinImpressionSyncData(String str) {
        super(str);
    }

    @Override // cn.thinkingdata.thirdparty.ISyncThirdPartyData
    public void syncThirdPartyData() {
        TDLog.d("ThinkingAnalytics.SyncData", "开始同步ApplovinImpression数据");
        try {
            Class<?> cls = Class.forName("com.applovin.sdk.AppLovinSdk");
            Field declaredField = cls.getDeclaredField("sdkInstances");
            declaredField.setAccessible(true);
            Map map = (Map) declaredField.get(null);
            Method method = cls.getMethod("setUserIdentifier", String.class);
            if (map != null) {
                Iterator it = map.keySet().iterator();
                while (it.hasNext()) {
                    method.invoke(map.get((String) it.next()), this.distinctId);
                }
            }
            TDLog.d("ThinkingAnalytics.SyncData", "ApplovinImpression数据同步成功");
        } catch (Exception e) {
            TDLog.e("ThinkingAnalytics.SyncData", "ApplovinImpression数据同步异常：" + e.getMessage());
            e.printStackTrace();
        }
    }
}
