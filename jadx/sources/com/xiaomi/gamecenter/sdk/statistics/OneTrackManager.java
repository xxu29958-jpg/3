package com.xiaomi.gamecenter.sdk.statistics;

import android.content.Context;
import android.os.Process;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.DeviceUtil;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.onetrack.Configuration;
import com.xiaomi.onetrack.OnMainThreadException;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.api.al;
import com.xiaomi.onetrack.util.aa;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class OneTrackManager {
    private static final String TAG = Logger.DEF_TAG + ".OneTrackManager";
    public static ChangeQuickRedirect changeQuickRedirect;
    private String appId;
    private String fuid;
    private int gameVersion;
    private OneTrack sOneTrack;
    private String sdkVersionCode;
    private String serviceVersionCode;
    private String trackId;

    public static class OneTrackManagerHolder {
        private static final OneTrackManager INSTANCE = new OneTrackManager();
        public static ChangeQuickRedirect changeQuickRedirect;

        private OneTrackManagerHolder() {
        }
    }

    private OneTrackManager() {
        this.trackId = "";
        this.fuid = "";
        this.appId = "";
        this.sdkVersionCode = "";
        this.serviceVersionCode = "";
        this.gameVersion = 0;
    }

    public static OneTrackManager getInstance() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1106, new Class[0], OneTrackManager.class);
        return patchProxyResultProxy.isSupported ? (OneTrackManager) patchProxyResultProxy.result : OneTrackManagerHolder.INSTANCE;
    }

    public void addCommonProperty(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1108, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        addStaticCommonProperty(context);
        addDynamicCommonProperty();
    }

    void addDynamicCommonProperty() {
        OneTrack oneTrack;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1112, new Class[0], Void.TYPE).isSupported || (oneTrack = this.sOneTrack) == null) {
            return;
        }
        oneTrack.setDynamicCommonProperty(new OneTrack.ICommonPropertyProvider() { // from class: com.xiaomi.gamecenter.sdk.statistics.OneTrackManager.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.onetrack.OneTrack.ICommonPropertyProvider
            public Map<String, Object> getDynamicProperty(String str) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1113, new Class[]{String.class}, Map.class);
                if (patchProxyResultProxy.isSupported) {
                    return (Map) patchProxyResultProxy.result;
                }
                Logger.d("addDynamicCommonProperty", "dynamic   eventName = " + str);
                if (al.i.equals(str)) {
                    return null;
                }
                HashMap map = new HashMap();
                map.put(OneTrackParams.CommonParams.FUID, OneTrackManager.this.fuid);
                map.put(OneTrackParams.CommonParams.TRACK_ID, OneTrackManager.this.trackId);
                return map;
            }
        });
    }

    void addStaticCommonProperty(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1111, new Class[]{Context.class}, Void.TYPE).isSupported || this.sOneTrack == null) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put(OneTrackParams.CommonParams.CID, Client.i(context));
            map.put(OneTrackParams.CommonParams.CARRIER, "unknown");
            map.put(OneTrackParams.CommonParams.DEV_APPID, this.appId);
            map.put(OneTrackParams.CommonParams.UA, Client.g);
            map.put(OneTrackParams.CommonParams.SDK_JAR_VERSION, this.sdkVersionCode);
            map.put("game_sdk_ver", this.serviceVersionCode);
            map.put(OneTrackParams.CommonParams.GAME_VERSION, Integer.valueOf(this.gameVersion));
            map.put(OneTrackParams.CommonParams.GC_RAM, DeviceUtil.a(context));
            map.put(OneTrackParams.CommonParams.GC_ROM, DeviceUtil.a());
            map.put(OneTrackParams.CommonParams.ANDROID_UID, Integer.valueOf(Process.myUid()));
            this.sOneTrack.setCommonProperty(map);
        } catch (Throwable unused) {
        }
    }

    public String getOaid(Context context) throws OnMainThreadException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1109, new Class[]{Context.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : (this.sOneTrack == null || !Client.p) ? "" : this.sOneTrack.getOAID(context);
    }

    public void init(Context context, String str, String str2) {
        if (PatchProxy.proxy(new Object[]{context, str, str2}, this, changeQuickRedirect, false, 1107, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e("checkSdkConfig", "MiGameEnhance:" + Client.p);
        if (!Client.p) {
            OneTrack.setGlobalBasicModeEnable(true);
        }
        OneTrack oneTrackCreateInstance = OneTrack.createInstance(context.getApplicationContext(), new Configuration.Builder().setAppId("2882303761517213229").setMode(OneTrack.Mode.SDK).setInternational(false).setExceptionCatcherEnable(false).setUseCustomPrivacyPolicy(true).build());
        this.sOneTrack = oneTrackCreateInstance;
        oneTrackCreateInstance.setCustomPrivacyPolicyAccepted(true);
        OneTrack.setDisable(false);
        OneTrack.setTestMode(false);
        OneTrack.setDebugMode(DebugUtils.a());
        this.appId = str;
        this.sdkVersionCode = str2;
        String strF = Client.f(context);
        if (!TextUtils.isEmpty(strF)) {
            this.serviceVersionCode = "SDK_TY_" + strF;
        }
        this.gameVersion = Client.b(context);
    }

    public void track(String str, HashMap<String, Object> map) {
        if (PatchProxy.proxy(new Object[]{str, map}, this, changeQuickRedirect, false, 1110, new Class[]{String.class, HashMap.class}, Void.TYPE).isSupported || this.sOneTrack == null) {
            return;
        }
        try {
            StringBuilder sb = new StringBuilder();
            sb.append("event=");
            sb.append(str);
            sb.append(aa.b);
            if (map != null) {
                for (String str2 : map.keySet()) {
                    Object obj = map.get(str2);
                    if (obj != null) {
                        sb.append((Object) str2);
                        sb.append("=");
                        sb.append(obj);
                        sb.append(aa.b);
                    }
                }
            }
            Logger.d(TAG, sb.toString());
        } catch (Exception unused) {
        }
        this.sOneTrack.track(str, map);
    }

    void updateFuid(String str) {
        this.fuid = str;
    }

    void updateTrackId(String str) {
        this.trackId = str;
    }
}
