package com.xiaomi.gamecenter.sdk.web;

import android.app.Fragment;
import android.app.FragmentManager;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.CookieManager;
import android.webkit.CookieSyncManager;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.xiaomi.gamecenter.sdk.component.item.MiProgressView;
import com.xiaomi.gamecenter.sdk.id.WebViewDeviceIdUtil;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.MiLayout;
import com.xiaomi.gamecenter.sdk.utils.DensityUtils;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class LoginWebFragment extends Fragment implements View.OnClickListener, View.OnKeyListener, com.xiaomi.gamecenter.sdk.web.a {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String i = "MiGameSDK";
    private WebView a;
    private String b;
    private e c;
    private int d;
    private String e;
    private ImageView f;
    private MiProgressView g;
    private String h = "";

    public class a extends WebViewClient {
        public static ChangeQuickRedirect changeQuickRedirect;

        private a() {
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            if (PatchProxy.proxy(new Object[]{webView, str}, this, changeQuickRedirect, false, 2166, new Class[]{WebView.class, String.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.e(LoginWebFragment.i, "LoginWebFragment onPageFinished " + str);
            CookieManager.getInstance().getCookie(str);
            super.onPageFinished(webView, str);
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{webView, str}, this, changeQuickRedirect, false, 2167, new Class[]{WebView.class, String.class}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            Logger.e(LoginWebFragment.i, "LoginWebFragment shouldOverrideUrlLoading loadUrl:" + str);
            if (LoginWebFragment.this.c == null) {
                LoginWebFragment.b(LoginWebFragment.this);
                return true;
            }
            if (LoginWebFragment.this.a == null) {
                LoginWebFragment.this.c.a(null);
                return true;
            }
            if (str.startsWith("http://game.xiaomi.com/oauthcallback/mioauth")) {
                Uri uri = Uri.parse(str.replaceAll("#", "?"));
                String queryParameter = uri.getQueryParameter(com.xiaomi.onetrack.g.a.d);
                String queryParameter2 = uri.getQueryParameter("state");
                uri.getQueryParameter("error");
                uri.getQueryParameter("error_description");
                if (!LoginWebFragment.this.e.equals(queryParameter2) || TextUtils.isEmpty(queryParameter)) {
                    if (LoginWebFragment.this.c != null) {
                        LoginWebFragment.this.c.a(null);
                    }
                } else if (LoginWebFragment.this.c != null) {
                    LoginWebFragment.this.c.a(queryParameter, null, null, null);
                }
                LoginWebFragment.b(LoginWebFragment.this);
            } else {
                LoginWebFragment.this.a.loadUrl(str);
            }
            LoginWebFragment.this.a.setFocusableInTouchMode(true);
            LoginWebFragment.this.a.requestFocus();
            return true;
        }
    }

    private void a() {
        FragmentManager fragmentManager;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2163, new Class[0], Void.TYPE).isSupported || (fragmentManager = getFragmentManager()) == null) {
            return;
        }
        fragmentManager.beginTransaction().remove(fragmentManager.findFragmentByTag("LoginWebView")).commitAllowingStateLoss();
    }

    static /* synthetic */ void b(LoginWebFragment loginWebFragment) {
        if (PatchProxy.proxy(new Object[]{loginWebFragment}, null, changeQuickRedirect, true, 2164, new Class[]{LoginWebFragment.class}, Void.TYPE).isSupported) {
            return;
        }
        loginWebFragment.a();
    }

    @Override // com.xiaomi.gamecenter.sdk.web.a
    public void a(WebView webView, int i2) {
        MiProgressView miProgressView;
        if (PatchProxy.proxy(new Object[]{webView, new Integer(i2)}, this, changeQuickRedirect, false, 2161, new Class[]{WebView.class, Integer.TYPE}, Void.TYPE).isSupported || (miProgressView = this.g) == null) {
            return;
        }
        miProgressView.setProgress(i2);
        if (i2 <= 0 || i2 >= 100) {
            this.g.setVisibility(8);
        } else {
            if (this.g.isShown()) {
                return;
            }
            this.g.setVisibility(0);
        }
    }

    public void a(e eVar) {
        this.c = eVar;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (!PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 2160, new Class[]{View.class}, Void.TYPE).isSupported && this.f.hashCode() == view.getId()) {
            e eVar = this.c;
            if (eVar != null) {
                eVar.b(null);
            }
            a();
        }
    }

    @Override // android.app.Fragment
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 2157, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        getActivity().getWindow().setFlags(1024, com.alipay.sdk.m.p0.c.n);
        this.b = getArguments().getString("_url");
        this.d = getArguments().getInt("_accountType");
        this.e = getArguments().getString("_state");
        Logger.e(i, "LoginWebFragment onCreate loadUrl:" + this.b + "accountType:" + this.d + "mState:" + this.e);
    }

    @Override // android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RelativeLayout.LayoutParams layoutParams;
        int iA;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{layoutInflater, viewGroup, bundle}, this, changeQuickRedirect, false, 2158, new Class[]{LayoutInflater.class, ViewGroup.class, Bundle.class}, View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        RelativeLayout relativeLayout = new RelativeLayout(getActivity());
        relativeLayout.setBackgroundColor(Color.parseColor("#b0000000"));
        this.a = new WebView(getActivity());
        if (getResources().getConfiguration().orientation == 2) {
            iA = DensityUtils.a(getActivity(), 500.0f);
            layoutParams = new RelativeLayout.LayoutParams(iA, -1);
        } else {
            layoutParams = new RelativeLayout.LayoutParams(-1, DensityUtils.a(getActivity(), 640.0f));
            iA = 0;
        }
        layoutParams.addRule(13);
        layoutParams.addRule(14);
        layoutParams.addRule(15);
        this.a.setLayoutParams(layoutParams);
        this.a.setWebViewClient(new a());
        this.a.setWebChromeClient(new GameSdkChromeClient(this));
        WebSettings settings = this.a.getSettings();
        if (settings != null) {
            settings.setDisplayZoomControls(false);
            settings.setSupportZoom(false);
            settings.setJavaScriptEnabled(true);
            settings.setCacheMode(2);
            settings.setMixedContentMode(1);
            CookieSyncManager.createInstance(this.a.getContext());
            this.a.clearHistory();
            this.a.clearFormData();
            this.a.clearCache(true);
            CookieManager cookieManager = CookieManager.getInstance();
            cookieManager.setAcceptCookie(true);
            cookieManager.removeSessionCookie();
            cookieManager.removeAllCookie();
        }
        WebView webView = this.a;
        webView.setId(webView.hashCode());
        this.a.setOnKeyListener(new View.OnKeyListener() { // from class: com.xiaomi.gamecenter.sdk.web.LoginWebFragment.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i2, KeyEvent keyEvent) {
                PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{view, new Integer(i2), keyEvent}, this, changeQuickRedirect, false, 2165, new Class[]{View.class, Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
                if (patchProxyResultProxy2.isSupported) {
                    return ((Boolean) patchProxyResultProxy2.result).booleanValue();
                }
                if (i2 != 4 || keyEvent.getAction() != 1) {
                    return false;
                }
                if (LoginWebFragment.this.c == null) {
                    LoginWebFragment.b(LoginWebFragment.this);
                    return true;
                }
                if (LoginWebFragment.this.a == null) {
                    LoginWebFragment.this.c.a(null);
                    return true;
                }
                String url = LoginWebFragment.this.a.getUrl();
                if (!LoginWebFragment.this.a.canGoBack() || LoginWebFragment.this.h.equals(url)) {
                    if (LoginWebFragment.this.c != null) {
                        LoginWebFragment.this.c.b(null);
                    }
                    LoginWebFragment.b(LoginWebFragment.this);
                } else {
                    if (url != null) {
                        LoginWebFragment.this.h = url;
                    }
                    LoginWebFragment.this.a.goBack();
                }
                return true;
            }
        });
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams2.addRule(6, this.a.hashCode());
        layoutParams2.addRule(5, this.a.hashCode());
        ImageView imageView = new ImageView(getActivity());
        this.f = imageView;
        imageView.setImageResource(ResourceUtils.c(getActivity(), "mio_close"));
        this.f.setClickable(true);
        ImageView imageView2 = this.f;
        imageView2.setId(imageView2.hashCode());
        this.f.setOnClickListener(this);
        this.f.setLayoutParams(layoutParams2);
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(iA, MiLayout.b(6));
        layoutParams3.addRule(6, this.a.hashCode());
        layoutParams3.addRule(14);
        MiProgressView miProgressView = new MiProgressView(getActivity());
        this.g = miProgressView;
        miProgressView.setClickable(false);
        MiProgressView miProgressView2 = this.g;
        miProgressView2.setId(miProgressView2.hashCode());
        this.g.setLayoutParams(layoutParams3);
        this.g.setVisibility(0);
        relativeLayout.addView(this.a);
        relativeLayout.addView(this.f);
        relativeLayout.addView(this.g);
        this.a.loadDataWithBaseURL("www.mi.com", "<script>\n        window.location.href=\"" + this.b + "\";\n    </script>", "text/html", "UTF-8", null);
        new WebViewDeviceIdUtil().b(this.a);
        this.a.loadUrl(this.b);
        e eVar = this.c;
        if (eVar != null) {
            eVar.a();
        }
        return relativeLayout;
    }

    @Override // android.view.View.OnKeyListener
    public boolean onKey(View view, int i2, KeyEvent keyEvent) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view, new Integer(i2), keyEvent}, this, changeQuickRedirect, false, 2162, new Class[]{View.class, Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (i2 != 4 || keyEvent.getAction() != 1) {
            return false;
        }
        e eVar = this.c;
        if (eVar != null) {
            eVar.b(null);
        }
        a();
        return true;
    }

    @Override // android.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{view, bundle}, this, changeQuickRedirect, false, 2159, new Class[]{View.class, Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onViewCreated(view, bundle);
        getView().setFocusableInTouchMode(true);
        getView().requestFocus();
        getView().setOnKeyListener(this);
    }
}
