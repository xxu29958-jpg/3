package com.xiaomi.gamecenter.sdk.robust;

/* JADX INFO: loaded from: classes3.dex */
public abstract class MiPatchInfoProviderV2 implements MiPatchInfoProvider {
    public boolean canReadOaid() {
        return true;
    }

    public String getUrlWithDomainMapping(String str) {
        return null;
    }

    public boolean needChangeHttpHost() {
        return false;
    }
}
