package com.xiaomi.gamecenter.sdk.basetool;

import android.content.SharedPreferences;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class EmptyDeviceId {
    private static String a;
    public static ChangeQuickRedirect changeQuickRedirect;

    public static synchronized String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 534, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        String str = a;
        if (str != null) {
            return str;
        }
        SharedPreferences sharedPreferences = MiCommplatform.getApplicationContext().getSharedPreferences("cache_id", 0);
        String string = sharedPreferences.getString("emptyDeviceId", null);
        a = string;
        if (string == null) {
            a = System.currentTimeMillis() + "";
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            editorEdit.putString("emptyDeviceId", a);
            editorEdit.apply();
        }
        return a;
    }
}
