package com.xiaomi.onetrack.util.oaid.helpers;

import android.content.ContentProviderClient;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import com.xiaomi.onetrack.OneTrack$$ExternalSyntheticBackport0;
import com.xiaomi.onetrack.util.q;

/* JADX INFO: loaded from: classes3.dex */
public class i {
    private static final String a = "NubiaDeviceIDHelper";

    public String a(Context context) {
        try {
            ContentProviderClient contentProviderClientAcquireContentProviderClient = context.getContentResolver().acquireContentProviderClient(Uri.parse("content://cn.nubia.identity/identity"));
            Bundle bundleCall = contentProviderClientAcquireContentProviderClient.call("getOAID", null, null);
            if (contentProviderClientAcquireContentProviderClient != null) {
                if (Build.VERSION.SDK_INT >= 24) {
                    OneTrack$$ExternalSyntheticBackport0.m(contentProviderClientAcquireContentProviderClient);
                } else {
                    contentProviderClientAcquireContentProviderClient.release();
                }
            }
            if (bundleCall.getInt(com.xiaomi.onetrack.g.a.d, -1) != 0) {
                return "";
            }
            return bundleCall.getString("id");
        } catch (Exception e) {
            q.a(a, e.getMessage());
            return "";
        }
    }
}
