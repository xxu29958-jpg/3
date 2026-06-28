package cn.thinkingdata.thirdparty;

import cn.thinkingdata.android.ThinkingAnalyticsSDK;
import cn.thinkingdata.android.router.plugin.IPlugin;
import cn.thinkingdata.android.router.plugin.MethodCall;

/* JADX INFO: loaded from: classes.dex */
public class ThirdPartyPlugin implements IPlugin {
    public void onMethodCall(MethodCall methodCall) {
        String str = methodCall.method;
        str.hashCode();
        if (str.equals("enableThirdPartySharingWithParams")) {
            TAThirdPartyManager.enableThirdPartySharing(((Integer) methodCall.argument("type")).intValue(), (ThinkingAnalyticsSDK) methodCall.argument("instance"), (String) methodCall.argument("loginId"), methodCall.argument("params"));
        } else if (str.equals("enableThirdPartySharing")) {
            TAThirdPartyManager.enableThirdPartySharing(((Integer) methodCall.argument("type")).intValue(), (ThinkingAnalyticsSDK) methodCall.argument("instance"), (String) methodCall.argument("loginId"));
        }
    }
}
