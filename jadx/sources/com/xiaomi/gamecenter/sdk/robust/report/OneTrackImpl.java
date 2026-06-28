package com.xiaomi.gamecenter.sdk.robust.report;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider;
import com.xiaomi.gamecenter.sdk.robust.utils.DeviceUtils;
import com.xiaomi.gamecenter.sdk.robust.utils.WorkThreadHandler;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.onetrack.Configuration;
import com.xiaomi.onetrack.OnMainThreadException;
import com.xiaomi.onetrack.OneTrack;
import com.xiaomi.onetrack.c.y;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public class OneTrackImpl {
    private static String OAID = "";
    private static boolean canReadOaid;
    private static final CountDownLatch oaidLock = new CountDownLatch(1);
    private static boolean sHasInitialize;
    private static OneTrack sOneTrack;

    private static Map<String, Object> getCommonParam() {
        HashMap map = new HashMap();
        map.put("timestamp", DeviceUtils.getCurrentDate());
        map.put("androidApi", Build.VERSION.SDK_INT + "");
        map.put("osVersion", DeviceUtils.getOSVersion());
        map.put("oaid", OAID);
        map.put("deviceName", DeviceUtils.getUserAgent());
        return map;
    }

    public static String getOAID() {
        if (!canReadOaid) {
            return "";
        }
        if (TextUtils.isEmpty(OAID)) {
            CountDownLatch countDownLatch = oaidLock;
            if (countDownLatch.getCount() > 0) {
                try {
                    countDownLatch.await(1000L, TimeUnit.MILLISECONDS);
                } catch (InterruptedException unused) {
                }
            }
        }
        return OAID;
    }

    public static void init(final Context context, boolean z) {
        if (sOneTrack != null) {
            return;
        }
        canReadOaid = z;
        sOneTrack = OneTrack.createInstance(context, new Configuration.Builder().setAppId("31000000842").setMode(OneTrack.Mode.SDK).setUseCustomPrivacyPolicy(true).build());
        OneTrack.setDebugMode(false);
        sOneTrack.setCustomPrivacyPolicyAccepted(true);
        WorkThreadHandler.getInstance().post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.robust.report.OneTrackImpl$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                OneTrackImpl.lambda$init$0(context);
            }
        });
    }

    static /* synthetic */ void lambda$init$0(Context context) {
        try {
            if (canReadOaid) {
                OAID = sOneTrack.getOAID(context);
            }
            oaidLock.countDown();
            sOneTrack.setCommonProperty(getCommonParam());
            sHasInitialize = true;
        } catch (OnMainThreadException unused) {
        }
    }

    public static void recordEvent(int i, int i2, MiPatchInfoProvider miPatchInfoProvider) {
        if (sHasInitialize) {
            HashMap map = new HashMap();
            map.put(OneTrackParams.XMSdkParams.NUM, Integer.valueOf(i));
            map.put("patch_id", Integer.valueOf(i2));
            map.put(y.b, miPatchInfoProvider.getAppId());
            map.put("versionCode", miPatchInfoProvider.getVersionCode());
            recordEvent(map);
        }
    }

    private static void recordEvent(Map<String, Object> map) {
        if (sHasInitialize) {
            try {
                sOneTrack.track("EVENT_PATCH", map);
            } catch (Throwable unused) {
            }
        }
    }
}
