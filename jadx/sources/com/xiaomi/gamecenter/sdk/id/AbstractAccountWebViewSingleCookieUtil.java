package com.xiaomi.gamecenter.sdk.id;

import android.text.TextUtils;
import android.webkit.CookieManager;
import android.webkit.CookieSyncManager;
import android.webkit.WebView;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AbstractAccountWebViewSingleCookieUtil {
    public static final String a = "https://.account.xiaomi.com";
    public static ChangeQuickRedirect changeQuickRedirect;

    public static void a(CookieManager cookieManager, String str, String str2) {
        if (PatchProxy.proxy(new Object[]{cookieManager, str, str2}, null, changeQuickRedirect, true, 829, new Class[]{CookieManager.class, String.class, String.class}, Void.TYPE).isSupported || cookieManager == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        cookieManager.setCookie(a, String.format("%s=%s;", str, str2));
    }

    public abstract String a();

    public final void a(CookieManager cookieManager, String str) {
        if (PatchProxy.proxy(new Object[]{cookieManager, str}, this, changeQuickRedirect, false, 828, new Class[]{CookieManager.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        a(cookieManager, a(), str);
    }

    public final void a(WebView webView) {
        if (PatchProxy.proxy(new Object[]{webView}, this, changeQuickRedirect, false, 827, new Class[]{WebView.class}, Void.TYPE).isSupported || webView == null || TextUtils.isEmpty(b())) {
            return;
        }
        CookieSyncManager.createInstance(webView.getContext());
        a(CookieManager.getInstance(), a(), b());
        CookieSyncManager.getInstance().sync();
    }

    public abstract String b();
}
