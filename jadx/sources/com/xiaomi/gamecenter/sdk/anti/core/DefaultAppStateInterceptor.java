package com.xiaomi.gamecenter.sdk.anti.core;

import android.content.Context;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.anti.MiAntiConstants;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class DefaultAppStateInterceptor implements a {
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context a;
    private PackageManager b;

    public DefaultAppStateInterceptor(Context context) {
        this.a = context;
        this.b = context.getPackageManager();
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.a
    public boolean a(String str) {
        StringBuilder sb;
        String str2;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 425, new Class[]{String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (d.a().e(str)) {
            return true;
        }
        if (!MiAntiConstants.b) {
            sb = new StringBuilder();
            sb.append(str);
            str2 = " anti not enabled";
        } else {
            if (b(str)) {
                Logger.d(MiAntiSDK.a, str + " anti enabled");
                return false;
            }
            sb = new StringBuilder();
            sb.append(str);
            str2 = " user is adult";
        }
        sb.append(str2);
        Logger.d(MiAntiSDK.a, sb.toString());
        return true;
    }

    public boolean b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 426, new Class[]{String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        UserInfo userInfoK = d.a().k();
        if (userInfoK == null) {
            Logger.d(MiAntiSDK.a, "user not set");
        } else {
            if (TextUtils.isEmpty(userInfoK.a())) {
                return false;
            }
            if (!userInfoK.e() || userInfoK.d()) {
                return true;
            }
        }
        return false;
    }
}
