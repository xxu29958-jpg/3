package com.xiaomi.gamecenter.sdk.id;

import android.webkit.CookieManager;
import android.webkit.WebView;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public final class WebViewDeviceIdUtil extends AbstractAccountWebViewSingleCookieUtil {
    public static ChangeQuickRedirect changeQuickRedirect;

    @Override // com.xiaomi.gamecenter.sdk.id.AbstractAccountWebViewSingleCookieUtil
    public String a() {
        return "deviceId";
    }

    public void a(String str, CookieManager cookieManager) {
        if (PatchProxy.proxy(new Object[]{str, cookieManager}, this, changeQuickRedirect, false, 851, new Class[]{String.class, CookieManager.class}, Void.TYPE).isSupported) {
            return;
        }
        super.a(cookieManager, str);
    }

    @Override // com.xiaomi.gamecenter.sdk.id.AbstractAccountWebViewSingleCookieUtil
    public String b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 852, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : new HashedDeviceIdUtil(XMPassportSettings.e()).d();
    }

    public void b(WebView webView) {
        if (PatchProxy.proxy(new Object[]{webView}, this, changeQuickRedirect, false, 850, new Class[]{WebView.class}, Void.TYPE).isSupported) {
            return;
        }
        super.a(webView);
    }
}
