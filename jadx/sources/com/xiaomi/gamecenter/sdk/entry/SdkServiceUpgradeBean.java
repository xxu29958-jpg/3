package com.xiaomi.gamecenter.sdk.entry;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class SdkServiceUpgradeBean {
    public static ChangeQuickRedirect changeQuickRedirect;
    private final boolean isForceUpdate;
    private final boolean isJarForceUpdate;
    private final boolean isSdkForceUpdate;
    private final int jarHintFrequency;
    private final long minVersion;
    private final int sdkHintFrequency;

    public SdkServiceUpgradeBean(JSONObject jSONObject) {
        this.isForceUpdate = jSONObject.optBoolean("forceUpdate");
        this.isSdkForceUpdate = jSONObject.optBoolean("sdkForceUpdate");
        this.isJarForceUpdate = jSONObject.optBoolean("jarForceUpdate");
        this.sdkHintFrequency = jSONObject.optInt("sdkHintFrequency");
        this.jarHintFrequency = jSONObject.optInt("jarHintFrequency");
        this.minVersion = jSONObject.optLong("minVersion");
    }

    public int getJarHintFrequency() {
        return this.jarHintFrequency;
    }

    public long getMinVersion() {
        return this.minVersion;
    }

    public int getSdkHintFrequency() {
        return this.sdkHintFrequency;
    }

    public boolean isForceUpdate() {
        return this.isForceUpdate;
    }

    public boolean isJarForceUpdate() {
        return this.isJarForceUpdate;
    }

    public boolean isSdkForceUpdate() {
        return this.isSdkForceUpdate;
    }
}
