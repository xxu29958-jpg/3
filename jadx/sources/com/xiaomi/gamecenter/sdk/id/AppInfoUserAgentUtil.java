package com.xiaomi.gamecenter.sdk.id;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import cn.thinkingdata.core.router.TRouterMap;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.onetrack.util.aa;

/* JADX INFO: loaded from: classes3.dex */
public class AppInfoUserAgentUtil {
    private static final String a = "AppInfoUserAgentUtil";
    private static final String b = "APP/";
    private static final String c = "APPV/";
    public static ChangeQuickRedirect changeQuickRedirect;
    private final String d;
    private final Context e;

    public AppInfoUserAgentUtil(Context context, String str) {
        this.d = str;
        this.e = context;
    }

    public static boolean a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 831, new Class[]{String.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : str != null && str.contains(b);
    }

    public final String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 830, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (this.e == null) {
            return this.d;
        }
        String strB = this.d;
        if (TextUtils.isEmpty(strB)) {
            strB = b();
        }
        if (TextUtils.isEmpty(strB)) {
            return null;
        }
        if (a(strB)) {
            return strB;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(strB);
        sb.append(" APP/");
        String packageName = this.e.getPackageName();
        String[] strArrSplit = packageName.split(aa.a);
        if (strArrSplit.length > 2) {
            sb.append(strArrSplit[strArrSplit.length - 2]);
            sb.append(TRouterMap.DOT);
            sb.append(strArrSplit[strArrSplit.length - 1]);
        } else {
            sb.append(packageName);
        }
        try {
            PackageInfo packageInfo = this.e.getPackageManager().getPackageInfo(packageName, 0);
            if (packageInfo != null) {
                sb.append(" ");
                sb.append(c);
                sb.append(packageInfo.versionCode);
            }
        } catch (PackageManager.NameNotFoundException unused) {
        }
        return sb.toString();
    }

    String b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 832, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : System.getProperty("http.agent");
    }
}
