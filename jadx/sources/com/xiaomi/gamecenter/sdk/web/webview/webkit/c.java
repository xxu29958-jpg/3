package com.xiaomi.gamecenter.sdk.web.webview.webkit;

import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.webkit.JsResult;
import android.webkit.SslErrorHandler;
import android.webkit.ValueCallback;
import android.webkit.WebView;

/* JADX INFO: loaded from: classes3.dex */
public interface c {
    void a();

    void a(ValueCallback<Uri> valueCallback, String str, String str2);

    void a(WebView webView, int i);

    void a(WebView webView, Bitmap bitmap);

    void a(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError);

    void a(WebView webView, String str);

    void a(WebView webView, String str, Bitmap bitmap);

    void a(String str);

    boolean a(WebView webView, String str, String str2, JsResult jsResult);

    void b();

    void b(WebView webView, String str);

    boolean b(WebView webView, String str, String str2, JsResult jsResult);

    void c(WebView webView, String str);

    boolean c();
}
