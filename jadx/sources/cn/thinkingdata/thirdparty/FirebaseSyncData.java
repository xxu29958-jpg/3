package cn.thinkingdata.thirdparty;

import android.content.Context;
import cn.thinkingdata.android.ThinkingAnalyticsSDK;
import cn.thinkingdata.android.utils.TDLog;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes.dex */
public class FirebaseSyncData extends AbstractSyncThirdData {
    private final ThinkingAnalyticsSDK mThinkingSdk;

    public FirebaseSyncData(ThinkingAnalyticsSDK thinkingAnalyticsSDK, String str) {
        super(str);
        this.mThinkingSdk = thinkingAnalyticsSDK;
    }

    @Override // cn.thinkingdata.thirdparty.ISyncThirdPartyData
    public void syncThirdPartyData() {
        TDLog.d("ThinkingAnalytics.SyncData", "开始同步Firebase数据");
        try {
            Class<?> cls = Class.forName("com.google.firebase.analytics.FirebaseAnalytics");
            ThinkingAnalyticsSDK thinkingAnalyticsSDK = this.mThinkingSdk;
            if (thinkingAnalyticsSDK != null) {
                Field declaredField = thinkingAnalyticsSDK.getClass().getDeclaredField("mConfig");
                declaredField.setAccessible(true);
                Object obj = declaredField.get(this.mThinkingSdk);
                if (obj != null) {
                    Field declaredField2 = obj.getClass().getDeclaredField("mContext");
                    declaredField2.setAccessible(true);
                    Object obj2 = declaredField2.get(obj);
                    if (obj2 instanceof Context) {
                        cls.getMethod("setUserId", String.class).invoke(cls.getMethod("getInstance", Context.class).invoke(null, (Context) obj2), this.distinctId);
                        TDLog.d("ThinkingAnalytics.SyncData", "Firebase数据同步成功");
                    }
                }
            }
        } catch (Exception e) {
            TDLog.d("ThinkingAnalytics.SyncData", "Firebase数据同步失败：" + e.getMessage());
            e.printStackTrace();
        }
    }
}
