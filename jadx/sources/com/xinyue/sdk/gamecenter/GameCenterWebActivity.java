package com.xinyue.sdk.gamecenter;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.webkit.JavascriptInterface;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

/* JADX INFO: loaded from: classes.dex */
public class GameCenterWebActivity extends Activity {
    public static final String EXTRA_LOAD_LOCAL = "extra_load_local";
    public static final String EXTRA_URL = "extra_url";
    private static final String TAG = "GameCenterWebActivity";
    private WebView webView;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setRequestedOrientation(0);
        requestWindowFeature(1);
        getWindow().setFlags(1024, 1024);
        WebView webView = new WebView(this);
        this.webView = webView;
        setContentView(webView);
        WebSettings settings = this.webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(true);
        settings.setUseWideViewPort(true);
        settings.setLoadWithOverviewMode(true);
        settings.setAllowFileAccessFromFileURLs(true);
        settings.setAllowUniversalAccessFromFileURLs(true);
        this.webView.setWebViewClient(new WebViewClient());
        this.webView.setWebChromeClient(new WebChromeClient());
        this.webView.addJavascriptInterface(new XinyueJsBridge(this), "xinyue");
        Intent intent = getIntent();
        boolean booleanExtra = intent.getBooleanExtra(EXTRA_LOAD_LOCAL, true);
        String stringExtra = intent.getStringExtra(EXTRA_URL);
        if (booleanExtra) {
            if (stringExtra == null) {
                stringExtra = "file:///android_asset/index.html";
            }
            this.webView.loadUrl(stringExtra);
        } else if (stringExtra != null) {
            this.webView.loadUrl(stringExtra);
        }
    }

    public static class XinyueJsBridge {
        private final Activity activity;

        @JavascriptInterface
        public String getPlatform() {
            return "android";
        }

        public XinyueJsBridge(Activity activity) {
            this.activity = activity;
        }

        @JavascriptInterface
        public void close() {
            Log.d(GameCenterWebActivity.TAG, "close: ()");
            this.activity.finish();
        }

        @JavascriptInterface
        public String getAppId() {
            GameCenterConfig gameCenterConfig = GameCenter.getInstance().config;
            return gameCenterConfig != null ? gameCenterConfig.getAppId() : "";
        }

        @JavascriptInterface
        public String getChannel() {
            GameCenterConfig gameCenterConfig = GameCenter.getInstance().config;
            return gameCenterConfig != null ? gameCenterConfig.getChannel() : "";
        }

        public String getPackageName() {
            GameCenterConfig gameCenterConfig = GameCenter.getInstance().config;
            return gameCenterConfig != null ? gameCenterConfig.getPackageName() : "";
        }

        @JavascriptInterface
        public void openBrowser(String str) {
            if (str == null || str.isEmpty()) {
                return;
            }
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setData(Uri.parse(str));
            this.activity.startActivity(intent);
        }
    }

    public void reloadErrorUrl() {
        WebView webView = this.webView;
        if (webView != null) {
            webView.reload();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        WebView webView = this.webView;
        if (webView != null) {
            webView.destroy();
        }
        super.onDestroy();
    }
}
