package com.xiaomi.gamecenter.sdk.hy.dj.fragment;

import android.content.Intent;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.SslErrorHandler;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.RelativeLayout;
import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import java.net.URLDecoder;

/* JADX INFO: loaded from: classes3.dex */
public class HyWxWapFragment extends BaseFragment {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final String d = "HyWxWapFragment";
    private byte[] e = new byte[0];
    private WebView f;
    private String g;

    public class a extends WebViewClient {
        public static ChangeQuickRedirect changeQuickRedirect;

        a() {
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedError(WebView webView, int i, String str, String str2) {
            boolean z = PatchProxy.proxy(new Object[]{webView, new Integer(i), str, str2}, this, changeQuickRedirect, false, 761, new Class[]{WebView.class, Integer.TYPE, String.class, String.class}, Void.TYPE).isSupported;
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
            if (PatchProxy.proxy(new Object[]{webView, webResourceRequest, webResourceError}, this, changeQuickRedirect, false, 760, new Class[]{WebView.class, WebResourceRequest.class, WebResourceError.class}, Void.TYPE).isSupported) {
                return;
            }
            super.onReceivedError(webView, webResourceRequest, webResourceError);
            HyWxWapFragment.this.b(ResultCode.q);
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
            if (PatchProxy.proxy(new Object[]{webView, sslErrorHandler, sslError}, this, changeQuickRedirect, false, 762, new Class[]{WebView.class, SslErrorHandler.class, SslError.class}, Void.TYPE).isSupported) {
                return;
            }
            super.onReceivedSslError(webView, sslErrorHandler, sslError);
            HyWxWapFragment.this.b(ResultCode.q);
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, final String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{webView, str}, this, changeQuickRedirect, false, 759, new Class[]{WebView.class, String.class}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (str.startsWith("http:") || str.startsWith("https:")) {
                return false;
            }
            new Thread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyWxWapFragment.a.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 763, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    try {
                        HyWxWapFragment.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
                    } catch (Exception unused) {
                        HyWxWapFragment.this.getActivity().runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyWxWapFragment.a.1.1
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // java.lang.Runnable
                            public void run() {
                                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 764, new Class[0], Void.TYPE).isSupported) {
                                    return;
                                }
                                HyWxWapFragment.this.b(ResultCode.q);
                            }
                        });
                    }
                    synchronized (HyWxWapFragment.this.e) {
                        try {
                            HyWxWapFragment.this.e.wait();
                        } catch (InterruptedException unused2) {
                            HyWxWapFragment.this.getActivity().runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyWxWapFragment.a.1.2
                                public static ChangeQuickRedirect changeQuickRedirect;

                                @Override // java.lang.Runnable
                                public void run() {
                                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 765, new Class[0], Void.TYPE).isSupported) {
                                        return;
                                    }
                                    HyWxWapFragment.this.b(ResultCode.q);
                                }
                            });
                        }
                    }
                    HyWxWapFragment.this.getActivity().runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyWxWapFragment.a.1.3
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // java.lang.Runnable
                        public void run() {
                            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 766, new Class[0], Void.TYPE).isSupported) {
                                return;
                            }
                            HyWxWapFragment.this.a(HyWxWapFragment.this.g, 4000L, 1000L);
                        }
                    });
                }
            }).start();
            return true;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, com.xiaomi.gamecenter.sdk.hy.dj.protocol.a
    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 758, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d(Logger.DEF_TAG, "WX支付查询支付结果" + str);
        if (str.equals("TRADE_SUCCESS")) {
            Logger.d(Logger.DEF_TAG, "Wx支付成功");
            ReporterUtils.getInstance().report(ResultCode.o);
            b(ResultCode.o);
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, com.xiaomi.gamecenter.sdk.hy.dj.protocol.a
    public void a(String str, String str2, String str3) {
        if (PatchProxy.proxy(new Object[]{str, str2, str3}, this, changeQuickRedirect, false, 756, new Class[]{String.class, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e(Logger.DEF_TAG, "准备WX支付中...payinfo = " + str2 + "referer" + str3);
        this.g = str;
        String strDecode = URLDecoder.decode(str2);
        String strDecode2 = URLDecoder.decode(str3);
        if (!TextUtils.isEmpty(strDecode2) && strDecode2.startsWith("http://")) {
            strDecode2 = strDecode2.replace("http://", "https://");
        }
        WebView webView = this.f;
        webView.loadDataWithBaseURL(strDecode2, "<script>\n        window.location.href=\"" + strDecode + "\";\n    </script>", "text/html", "UTF-8", null);
    }

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 754, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
    }

    @Override // android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{layoutInflater, viewGroup, bundle}, this, changeQuickRedirect, false, 755, new Class[]{LayoutInflater.class, ViewGroup.class, Bundle.class}, View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        RelativeLayout relativeLayout = new RelativeLayout(getActivity());
        relativeLayout.setBackgroundColor(0);
        relativeLayout.setGravity(17);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(0, 0);
        WebView webView = new WebView(getActivity());
        this.f = webView;
        webView.getSettings().setJavaScriptEnabled(true);
        this.f.getSettings().setMixedContentMode(1);
        this.f.setBackgroundColor(0);
        this.f.setLayerType(1, null);
        this.f.getSettings().setDisplayZoomControls(false);
        this.f.getSettings().setSupportZoom(false);
        this.f.setWebViewClient(new a());
        relativeLayout.addView(this.f, layoutParams);
        return relativeLayout;
    }

    @Override // android.app.Fragment
    public void onResume() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 757, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.onResume();
        synchronized (this.e) {
            this.e.notify();
        }
    }
}
