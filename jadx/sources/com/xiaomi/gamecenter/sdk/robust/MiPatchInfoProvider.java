package com.xiaomi.gamecenter.sdk.robust;

import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public interface MiPatchInfoProvider {
    String getAppId();

    String getExtra();

    HashMap<String, String> getProperties();

    String getVersionCode();

    boolean isTestEnvironment();
}
