package com.swpprotect.sdk;

import com.android.installreferrer.api.InstallReferrerStateListener;

/* JADX INFO: loaded from: classes.dex */
public class GoogleReferrer implements InstallReferrerStateListener {
    public void onInstallReferrerServiceDisconnected() {
    }

    public native void onInstallReferrerSetupFinished(int i);
}
