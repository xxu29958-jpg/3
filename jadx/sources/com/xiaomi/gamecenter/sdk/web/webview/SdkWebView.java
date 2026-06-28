package com.xiaomi.gamecenter.sdk.web.webview;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.webkit.CookieManager;
import android.webkit.DownloadListener;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import com.alipay.sdk.m.x.d;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterChromeClient;
import com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient;
import com.xiaomi.gamecenter.sdk.web.webview.webkit.b;
import com.xiaomi.gamecenter.sdk.web.webview.webkit.c;
import java.util.Random;

/* JADX INFO: loaded from: classes3.dex */
public class SdkWebView extends FrameLayout implements View.OnClickListener, DownloadListener {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final String i = "WFXoOSL49iBaJ713";
    public static final String j = "h6FMMA2nnj8zCj656czMSjxcWX";
    protected static final String k = "http://game.xiaomi.com/bbs/plugin.php?id=forum_game_rs:jump";
    protected static final String l = "http://game.xiaomi.com/xiaomiauth/login_url.php?";
    protected static final String m = "http://game.xiaomi.com/xiaomiauth/login_url_v2.php?";
    protected static final String n = "http://game.xiaomi.com/newgame/keywordlist.php?";
    protected static final String o = "http://migc-fe-staging.g.mi.com/sdk-fe/realname/index.html?";
    protected CornerWebView a;
    protected MiProgressView b;
    protected GameCenterChromeClient c;
    protected GameCenterWebViewClient d;
    protected RelativeLayout e;
    protected Context f;
    protected String g;
    protected String h;
    protected boolean p;
    protected String q;
    protected MiAppEntry r;
    protected String s;
    public View.OnKeyListener t;
    private boolean u;

    public enum UrlType {
        bbs,
        strategy,
        customer,
        gamewebview,
        promotion,
        no_params,
        http,
        verifyid,
        msg;

        public static ChangeQuickRedirect changeQuickRedirect;

        public static UrlType valueOf(String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, SDefine.eT, new Class[]{String.class}, UrlType.class);
            return (UrlType) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(UrlType.class, str));
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static UrlType[] valuesCustom() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, SDefine.eS, new Class[0], UrlType[].class);
            return (UrlType[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
        }
    }

    public SdkWebView(Context context) {
        super(context);
        this.g = null;
        this.h = null;
        this.u = true;
        this.p = true;
        this.r = null;
        this.t = new View.OnKeyListener() { // from class: com.xiaomi.gamecenter.sdk.web.webview.SdkWebView.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i2, KeyEvent keyEvent) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view, new Integer(i2), keyEvent}, this, changeQuickRedirect, false, SDefine.eR, new Class[]{View.class, Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                if (keyEvent.getAction() == 0 && i2 == 4) {
                    if (!SdkWebView.this.u) {
                        Logger.e("KeyBack isAnswerKeyBack=false");
                        SdkWebView.this.d(d.u);
                        return true;
                    }
                    Logger.e("XXX", "view on key down back");
                    Logger.e("goback");
                    String strGobackHistory = SdkWebView.this.d.gobackHistory();
                    Logger.e("goback url=" + strGobackHistory);
                    if (!TextUtils.isEmpty(strGobackHistory)) {
                        SdkWebView.this.c(strGobackHistory);
                        return true;
                    }
                    if (SdkWebView.this.getWebView().canGoBack()) {
                        SdkWebView.this.getWebView().goBack();
                        return true;
                    }
                }
                return false;
            }
        };
        a(context);
    }

    public SdkWebView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.g = null;
        this.h = null;
        this.u = true;
        this.p = true;
        this.r = null;
        this.t = new View.OnKeyListener() { // from class: com.xiaomi.gamecenter.sdk.web.webview.SdkWebView.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i2, KeyEvent keyEvent) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view, new Integer(i2), keyEvent}, this, changeQuickRedirect, false, SDefine.eR, new Class[]{View.class, Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                if (keyEvent.getAction() == 0 && i2 == 4) {
                    if (!SdkWebView.this.u) {
                        Logger.e("KeyBack isAnswerKeyBack=false");
                        SdkWebView.this.d(d.u);
                        return true;
                    }
                    Logger.e("XXX", "view on key down back");
                    Logger.e("goback");
                    String strGobackHistory = SdkWebView.this.d.gobackHistory();
                    Logger.e("goback url=" + strGobackHistory);
                    if (!TextUtils.isEmpty(strGobackHistory)) {
                        SdkWebView.this.c(strGobackHistory);
                        return true;
                    }
                    if (SdkWebView.this.getWebView().canGoBack()) {
                        SdkWebView.this.getWebView().goBack();
                        return true;
                    }
                }
                return false;
            }
        };
        a(context);
    }

    public void a(int i2, int i3) {
        Object[] objArr = {new Integer(i2), new Integer(i3)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 2195, new Class[]{cls, cls}, Void.TYPE).isSupported || this.e == null) {
            return;
        }
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(getResources().getDimensionPixelSize(i2), getResources().getDimensionPixelSize(i3));
        layoutParams.addRule(13);
        this.e.setLayoutParams(layoutParams);
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(getResources().getDimensionPixelSize(i2), getResources().getDimensionPixelSize(i3));
        layoutParams2.addRule(13);
        setLayoutParams(layoutParams2);
    }

    public void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 2193, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        this.f = context;
        LayoutInflater.from(context).inflate(ResourceUtil.a(context, "mio_base_webview"), this);
        this.e = (RelativeLayout) findViewById(ResourceUtil.e(context, "base_web_root_layout"));
        this.a = (CornerWebView) findViewById(ResourceUtil.e(context, "test_webView"));
        this.b = (MiProgressView) findViewById(ResourceUtil.e(context, "base_progress"));
        e();
        this.a.setOnKeyListener(this.t);
        this.a.setDownloadListener(this);
        MainHandler.a(context);
    }

    public void a(c cVar, b bVar, String str, MiAppEntry miAppEntry) {
        if (PatchProxy.proxy(new Object[]{cVar, bVar, str, miAppEntry}, this, changeQuickRedirect, false, 2196, new Class[]{c.class, b.class, String.class, MiAppEntry.class}, Void.TYPE).isSupported) {
            return;
        }
        this.s = str;
        this.r = miAppEntry;
        this.c = new GameCenterChromeClient(cVar);
        GameCenterWebViewClient gameCenterWebViewClient = new GameCenterWebViewClient(this.f, cVar, bVar, this, miAppEntry);
        this.d = gameCenterWebViewClient;
        gameCenterWebViewClient.setFromPage(str);
        this.a.setWebViewClient(this.d);
        this.a.setWebChromeClient(this.c);
    }

    public void a(String str) {
        this.g = str;
    }

    public void a(String str, UrlType urlType, String str2) {
        if (PatchProxy.proxy(new Object[]{str, urlType, str2}, this, changeQuickRedirect, false, 2198, new Class[]{String.class, UrlType.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.q = str2;
        if (!str.startsWith("javascript:") && TextUtils.isEmpty(this.g)) {
            a(str);
        }
        this.a.loadUrl(str);
    }

    public void a(boolean z) {
    }

    public boolean a() {
        return this.u;
    }

    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2194, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        a(false);
        findViewById(ResourceUtil.e(this.f, "line_view")).setVisibility(8);
    }

    public void b(String str) {
        this.h = str;
    }

    public void c() {
    }

    public void c(String str) {
        CornerWebView cornerWebView;
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.eI, new Class[]{String.class}, Void.TYPE).isSupported || (cornerWebView = this.a) == null) {
            return;
        }
        cornerWebView.loadUrl(str);
    }

    public void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eK, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.a.loadUrl("javascript:document.write(\"\");");
    }

    public void d(String str) {
        GameCenterWebViewClient gameCenterWebViewClient;
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2207, new Class[]{String.class}, Void.TYPE).isSupported || (gameCenterWebViewClient = this.d) == null) {
            return;
        }
        gameCenterWebViewClient.keyEvent(getWebView(), str);
    }

    public void e() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eM, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        WebSettings settings = this.a.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setLoadsImagesAutomatically(true);
        settings.setUseWideViewPort(false);
        settings.setLoadWithOverviewMode(false);
        settings.setSaveFormData(true);
        settings.setSavePassword(true);
        settings.setDefaultZoom(WebSettings.ZoomDensity.MEDIUM);
        CookieManager.getInstance().setAcceptCookie(true);
        settings.setSupportZoom(true);
        settings.setSupportMultipleWindows(true);
        setLongClickable(true);
        setScrollbarFadingEnabled(true);
        setScrollBarStyle(0);
        setDrawingCacheEnabled(true);
        settings.setDatabaseEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setUserAgentString(settings.getUserAgentString() + " gcvSDK_MI_SP_3.4.7 gc-sdk");
        settings.setCacheMode(2);
    }

    public String getAppid() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eL, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : MiCommplatform.getInstance().getMiAppInfo().getAppId();
    }

    public String getFromPage() {
        return this.s;
    }

    public MiProgressView getMiprogress() {
        return this.b;
    }

    public String getNonce() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eJ, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : String.valueOf((new Random(System.currentTimeMillis()).nextInt() >>> 1) % 10000000);
    }

    public String getUrl() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2199, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : this.a.getUrl();
    }

    public GameCenterWebViewClient getWebClient() {
        return this.d;
    }

    public WebView getWebView() {
        return this.a;
    }

    public Context getWebViewContext() {
        return this.f;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (!PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, SDefine.eN, new Class[]{View.class}, Void.TYPE).isSupported && view.getId() == ResourceUtil.e(this.f, d.u)) {
            ((Activity) this.f).finish();
            ((Activity) this.f).overridePendingTransition(0, 0);
        }
    }

    @Override // android.webkit.DownloadListener
    public void onDownloadStart(String str, String str2, String str3, String str4, long j2) {
        if (PatchProxy.proxy(new Object[]{str, str2, str3, str4, new Long(j2)}, this, changeQuickRedirect, false, SDefine.eO, new Class[]{String.class, String.class, String.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        this.f.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
    }

    public void setAnswerKeyBack(boolean z) {
        this.u = z;
    }

    public void setCorner(float f) {
        CornerWebView cornerWebView;
        if (PatchProxy.proxy(new Object[]{new Float(f)}, this, changeQuickRedirect, false, 2192, new Class[]{Float.TYPE}, Void.TYPE).isSupported || (cornerWebView = this.a) == null) {
            return;
        }
        cornerWebView.setCorner(f);
        this.a.invalidate();
    }

    public void setFromPage(String str) {
        this.s = str;
    }

    public void setProgressVisible(boolean z) {
        MiProgressView miProgressView;
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 2197, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported || (miProgressView = this.b) == null) {
            return;
        }
        if (z) {
            miProgressView.setVisibility(0);
        } else {
            miProgressView.setVisibility(8);
        }
    }

    public void setSdkWebTitle(String str) {
    }

    public void setWebViewBackgroundColor(int i2) {
        CornerWebView cornerWebView;
        if (PatchProxy.proxy(new Object[]{new Integer(i2)}, this, changeQuickRedirect, false, 2208, new Class[]{Integer.TYPE}, Void.TYPE).isSupported || (cornerWebView = this.a) == null) {
            return;
        }
        cornerWebView.setBackgroundColor(getResources().getColor(i2));
    }
}
