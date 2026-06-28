package cn.thinkingdata.analytics;

import android.content.Context;
import android.text.TextUtils;
import cn.thinkingdata.analytics.TDConfig;
import cn.thinkingdata.analytics.ThinkingAnalyticsSDK;
import cn.thinkingdata.analytics.encrypt.TDSecreteKey;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class TDAnalyticsCocosAPI {
    private static final String TAG = "TDAnalytics";
    static Map<String, ThinkingAnalyticsSDK> sInstances = new HashMap();
    static List<String> sAppIds = new ArrayList();

    public static native String getDynamicPropertiesJson(String str);

    public static void setCustomerLibInfo(String str, String str2) {
        ThinkingAnalyticsSDK.setCustomerLibInfo(str, str2);
    }

    public static ThinkingAnalyticsSDK sharedInstance(Context context, String str, String str2) {
        return ThinkingAnalyticsSDK.sharedInstance(TDConfig.getInstance(context, str, str2));
    }

    public static ThinkingAnalyticsSDK sharedInstance(TDConfig tDConfig) {
        String name = TextUtils.isEmpty(tDConfig.getName()) ? tDConfig.mToken : tDConfig.getName();
        if (sInstances.get(name) == null) {
            sInstances.put(name, ThinkingAnalyticsSDK.sharedInstance(tDConfig));
            sAppIds.add(name);
        }
        return ThinkingAnalyticsSDK.sharedInstance(tDConfig);
    }

    public static ThinkingAnalyticsSDK sharedInstance(TDConfig tDConfig, int i, int i2, int i3, String str) {
        tDConfig.setMode(TDConfig.ModeEnum.values()[i]);
        if (i2 == 1) {
            tDConfig.enableEncrypt(true);
            TDSecreteKey tDSecreteKey = new TDSecreteKey();
            tDSecreteKey.publicKey = str;
            tDSecreteKey.version = i3;
            tDSecreteKey.symmetricEncryption = "AES";
            tDSecreteKey.asymmetricEncryption = "RSA";
            tDConfig.setSecretKey(tDSecreteKey);
        }
        String name = TextUtils.isEmpty(tDConfig.getName()) ? tDConfig.mToken : tDConfig.getName();
        if (sInstances.get(name) == null) {
            sInstances.put(name, ThinkingAnalyticsSDK.sharedInstance(tDConfig));
            sAppIds.add(name);
        }
        return ThinkingAnalyticsSDK.sharedInstance(tDConfig);
    }

    public static String createLightInstance(String str) {
        ThinkingAnalyticsSDK thinkingAnalyticsSDKM56createLightInstance = currentInstance(str).m56createLightInstance();
        String string = UUID.randomUUID().toString();
        sInstances.put(string, thinkingAnalyticsSDKM56createLightInstance);
        return string;
    }

    public static String currentToken(String str) {
        return (!TextUtils.isEmpty(str) || sAppIds.size() <= 0) ? str : sAppIds.get(0);
    }

    public static ThinkingAnalyticsSDK currentInstance(String str) {
        String strCurrentToken = currentToken(str);
        if (sInstances.containsKey(strCurrentToken)) {
            return sInstances.get(strCurrentToken);
        }
        return null;
    }

    public static void track(String str, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).track(str);
        }
    }

    public static void track(String str, JSONObject jSONObject, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).track(str, jSONObject);
        }
    }

    public static void track(String str, JSONObject jSONObject, Date date, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).track(str, jSONObject, date);
        }
    }

    public static void track(String str, JSONObject jSONObject, Date date, TimeZone timeZone, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).track(str, jSONObject, date, timeZone);
        }
    }

    public static void track(ThinkingAnalyticsEvent thinkingAnalyticsEvent, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).track(thinkingAnalyticsEvent);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x002d  */
    /* JADX WARN: Removed duplicated region for block: B:20:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void track(java.lang.String r1, org.json.JSONObject r2, java.lang.String r3, int r4, java.lang.String r5) {
        /*
            r0 = 1
            if (r4 == r0) goto L17
            r0 = 2
            if (r4 == r0) goto L11
            r0 = 3
            if (r4 == r0) goto Lb
            r1 = 0
            goto L2b
        Lb:
            cn.thinkingdata.analytics.TDOverWritableEvent r4 = new cn.thinkingdata.analytics.TDOverWritableEvent
            r4.<init>(r1, r2, r3)
            goto L2a
        L11:
            cn.thinkingdata.analytics.TDUpdatableEvent r4 = new cn.thinkingdata.analytics.TDUpdatableEvent
            r4.<init>(r1, r2, r3)
            goto L2a
        L17:
            cn.thinkingdata.analytics.TDFirstEvent r4 = new cn.thinkingdata.analytics.TDFirstEvent
            r4.<init>(r1, r2)
            if (r3 == 0) goto L2a
            int r1 = r3.length()
            if (r1 == 0) goto L2a
            r1 = r4
            cn.thinkingdata.analytics.TDFirstEvent r1 = (cn.thinkingdata.analytics.TDFirstEvent) r1
            r4.setFirstCheckId(r3)
        L2a:
            r1 = r4
        L2b:
            if (r1 == 0) goto L30
            track(r1, r5)
        L30:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.TDAnalyticsCocosAPI.track(java.lang.String, org.json.JSONObject, java.lang.String, int, java.lang.String):void");
    }

    public static void timeEvent(String str, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).timeEvent(str);
        }
    }

    public static void login(String str, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).login(str);
        }
    }

    public static void logout(String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).logout();
        }
    }

    public static void setDistinctId(String str, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).identify(str);
        }
    }

    public static void user_set(JSONObject jSONObject, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).user_set(jSONObject);
        }
    }

    public static void user_setOnce(JSONObject jSONObject, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).user_setOnce(jSONObject);
        }
    }

    public static void user_add(JSONObject jSONObject, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).user_add(jSONObject);
        }
    }

    public static void user_append(JSONObject jSONObject, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).user_append(jSONObject);
        }
    }

    public static void user_uniqAppend(JSONObject jSONObject, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).user_uniqAppend(jSONObject);
        }
    }

    public static void user_add(String str, Number number, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).user_add(str, number);
        }
    }

    public static void user_delete(String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).user_delete();
        }
    }

    public static void user_unset(String str, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).user_unset(str);
        }
    }

    public static void setSuperProperties(JSONObject jSONObject, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).setSuperProperties(jSONObject);
        }
    }

    public static void unsetSuperProperty(String str, String str2) {
        if (currentInstance(str2) != null) {
            currentInstance(str2).unsetSuperProperty(str);
        }
    }

    public static void clearSuperProperties(String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).clearSuperProperties();
        }
    }

    public static String getDistinctId(String str) {
        return currentInstance(str) != null ? currentInstance(str).getDistinctId() : "";
    }

    public static JSONObject getSuperProperties(String str) {
        if (currentInstance(str) != null) {
            return currentInstance(str).getSuperProperties();
        }
        return new JSONObject();
    }

    public static TDPresetProperties getPresetProperties(String str) {
        if (currentInstance(str) != null) {
            return currentInstance(str).getPresetProperties();
        }
        return new TDPresetProperties();
    }

    public static void enableAutoTrack(String str) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_START);
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_INSTALL);
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_END);
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_CRASH);
        if (currentInstance(str) != null) {
            currentInstance(str).enableAutoTrack(arrayList);
        }
    }

    public static void enableAutoTrack(String str, JSONObject jSONObject) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_START);
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_INSTALL);
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_END);
        arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_CRASH);
        if (currentInstance(str) != null) {
            currentInstance(str).enableAutoTrack(arrayList, jSONObject);
        }
    }

    public static void enableAutoTrack(String str, int i, JSONObject jSONObject) {
        ArrayList arrayList = new ArrayList();
        if ((i & 1) > 0) {
            arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_START);
        }
        if ((i & 2) > 0) {
            arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_END);
        }
        if ((i & 4) > 0) {
            arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_CRASH);
        }
        if ((i & 8) > 0) {
            arrayList.add(ThinkingAnalyticsSDK.AutoTrackEventType.APP_INSTALL);
        }
        if (currentInstance(str) != null) {
            currentInstance(str).enableAutoTrack(arrayList, jSONObject);
        }
    }

    public static void flush(String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).flush();
        }
    }

    public static String getDeviceId() {
        return currentInstance("") != null ? currentInstance("").getDeviceId() : "";
    }

    public static void enableTracking(boolean z, String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).enableTracking(z);
        }
    }

    public static void enableTrackLog(boolean z) {
        ThinkingAnalyticsSDK.enableTrackLog(z);
    }

    public static void optOutTrackingAndDeleteUser(String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).optOutTrackingAndDeleteUser();
        }
    }

    public static void optOutTracking(String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).optOutTracking();
        }
    }

    public static void optInTracking(String str) {
        if (currentInstance(str) != null) {
            currentInstance(str).optInTracking();
        }
    }

    public static void calibrateTimeWithNtp(String str) {
        ThinkingAnalyticsSDK.calibrateTimeWithNtp(str);
    }

    public static void calibrateTime(long j) {
        ThinkingAnalyticsSDK.calibrateTime(j);
    }

    public static void setTrackStatus(int i, String str) {
        if (currentInstance(str) != null) {
            if (i == 0) {
                currentInstance(str).setTrackStatus(ThinkingAnalyticsSDK.TATrackStatus.PAUSE);
                return;
            }
            if (i == 1) {
                currentInstance(str).setTrackStatus(ThinkingAnalyticsSDK.TATrackStatus.STOP);
            } else if (i == 2) {
                currentInstance(str).setTrackStatus(ThinkingAnalyticsSDK.TATrackStatus.SAVE_ONLY);
            } else if (i == 3) {
                currentInstance(str).setTrackStatus(ThinkingAnalyticsSDK.TATrackStatus.NORMAL);
            }
        }
    }

    public static List<Map<String, Object>> jsonArr2Map(JSONArray jSONArray) throws Exception {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            if (jSONArray.get(i) instanceof JSONObject) {
                arrayList.add(jsonObject2Map((JSONObject) jSONArray.get(i)));
            }
        }
        return arrayList;
    }

    public static Map<String, Object> jsonObject2Map(JSONObject jSONObject) throws Exception {
        HashMap map = new HashMap();
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            Object string = jSONObject.getString(next);
            if (string instanceof JSONObject) {
                map.put(next, jsonObject2Map((JSONObject) string));
            } else if (string instanceof JSONArray) {
                map.put(next, jsonArr2Map((JSONArray) string));
            } else {
                map.put(next, string);
            }
        }
        return map;
    }

    public static void enableThirdPartySharing(JSONObject jSONObject, int i, String str) {
        if (currentInstance(str) != null) {
            try {
                currentInstance(str).enableThirdPartySharing(i, jsonObject2Map(jSONObject));
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public static void setDynamicSuperProperties(final String str) {
        if (currentInstance(str) != null) {
            try {
                currentInstance(str).setDynamicSuperPropertiesTracker(new ThinkingAnalyticsSDK.DynamicSuperPropertiesTracker() { // from class: cn.thinkingdata.analytics.TDAnalyticsCocosAPI.1
                    @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.DynamicSuperPropertiesTracker
                    public JSONObject getDynamicSuperProperties() {
                        try {
                            return new JSONObject(TDAnalyticsCocosAPI.getDynamicPropertiesJson(str));
                        } catch (JSONException e) {
                            JSONObject jSONObject = new JSONObject();
                            e.printStackTrace();
                            return jSONObject;
                        }
                    }
                });
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
