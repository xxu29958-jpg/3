package com.xiaomi.gamecenter.sdk.web.webview;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;

/* JADX INFO: loaded from: classes3.dex */
public class SdkFullScreenWebView extends SdkWebView {
    public static ChangeQuickRedirect changeQuickRedirect;

    public SdkFullScreenWebView(Context context) {
        super(context);
    }

    public SdkFullScreenWebView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.SdkWebView
    public void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 2191, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        this.f = context;
        LayoutInflater.from(context).inflate(ResourceUtil.a(context, "mio_base_fullscreen_webview"), this);
        this.a = (CornerWebView) findViewById(ResourceUtil.e(context, "webView"));
        this.b = (MiProgressView) findViewById(ResourceUtil.e(context, "base_progress"));
        e();
        this.a.setOnKeyListener(this.t);
        this.a.setDownloadListener(this);
        MainHandler.a(context);
    }
}
