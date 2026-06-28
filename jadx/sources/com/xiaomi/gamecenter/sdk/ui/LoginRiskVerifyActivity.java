package com.xiaomi.gamecenter.sdk.ui;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.JsResult;
import android.webkit.SslErrorHandler;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.widget.RelativeLayout;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.protocol.Constants;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import com.xiaomi.gamecenter.sdk.ui.SoftKeyBoardListener;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import com.xiaomi.gamecenter.sdk.web.webview.SdkFullScreenWebView;
import java.net.URLEncoder;

/* JADX INFO: loaded from: classes3.dex */
public class LoginRiskVerifyActivity extends Activity implements com.xiaomi.gamecenter.sdk.web.webview.webkit.c {
    public static ChangeQuickRedirect changeQuickRedirect;
    protected MiAppEntry a;
    private long c;
    private String d;
    private RelativeLayout e;
    private ActionTransfor.DataAction g;
    private SdkFullScreenWebView b = null;
    private int f = 0;
    private int h = 0;
    private boolean i = false;

    private void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1168, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Logger.i("LoginRiskVerifyActivity_setVerifyResult_flag:" + z);
        a(z ? 118 : 119);
    }

    private RelativeLayout.LayoutParams d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1163, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        this.e.setBackgroundColor(ResourceUtils.h(this, "text_color_black_75"));
        return new RelativeLayout.LayoutParams(-1, -1);
    }

    private void e() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1164, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        RelativeLayout relativeLayout = new RelativeLayout(this);
        this.e = relativeLayout;
        relativeLayout.setBackgroundColor(TextColors.f);
        this.e.setGravity(13);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        layoutParams.addRule(13);
        this.e.addView(f(), layoutParams);
    }

    private View f() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1165, new Class[0], View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        View viewInflate = LayoutInflater.from(this).inflate(ResourceUtils.f(this, "login_risk_verify_activity"), (ViewGroup) null);
        SdkFullScreenWebView sdkFullScreenWebView = (SdkFullScreenWebView) viewInflate.findViewById(ResourceUtils.d(this, "login_verify_web"));
        this.b = sdkFullScreenWebView;
        sdkFullScreenWebView.a(this, null, "test", null);
        this.b.setWebViewBackgroundColor(ResourceUtils.h(this, "translucent_background"));
        return viewInflate;
    }

    private void g() {
        String strEncode;
        String strEncode2;
        String strEncode3;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1166, new Class[0], Void.TYPE).isSupported || this.a == null || this.b == null) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(Constants.d());
        String oaid = Client.getOAID();
        String strValueOf = String.valueOf(System.currentTimeMillis());
        String strEncode4 = this.h == 1 ? "game_register" : "game_login";
        try {
            strValueOf = URLEncoder.encode(strValueOf, "UTF-8");
            oaid = URLEncoder.encode(oaid, "UTF-8");
            strEncode4 = URLEncoder.encode(strEncode4, "UTF-8");
            strEncode = URLEncoder.encode(String.valueOf(this.f), "UTF-8");
            try {
                strEncode2 = URLEncoder.encode(this.d, "UTF-8");
            } catch (Exception e) {
                e = e;
                strEncode2 = "";
            }
            try {
                strEncode3 = URLEncoder.encode(String.valueOf(this.c), "UTF-8");
            } catch (Exception e2) {
                e = e2;
                Logger.i("LoginRiskVerifyActivity_showView_URLEncoder_encode_ex:" + e.getMessage());
                strEncode3 = "";
            }
        } catch (Exception e3) {
            e = e3;
            strEncode = "";
            strEncode2 = strEncode;
        }
        sb.append("oaid=" + oaid + com.alipay.sdk.m.s.a.n);
        sb.append("time=" + strValueOf + com.alipay.sdk.m.s.a.n);
        sb.append("scene=" + strEncode4 + com.alipay.sdk.m.s.a.n);
        sb.append("fuid=" + strEncode3 + com.alipay.sdk.m.s.a.n);
        sb.append("serviceToken=" + strEncode2 + com.alipay.sdk.m.s.a.n);
        sb.append("riskCode=" + strEncode + "");
        this.b.c(sb.toString());
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a() {
    }

    public void a(int i) {
        ActionTransfor.DataAction dataAction;
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1169, new Class[]{Integer.TYPE}, Void.TYPE).isSupported || (dataAction = this.g) == null) {
            return;
        }
        dataAction.b = ActionTransfor.ActionResult.ACTION_OK;
        this.g.d = i;
        ActionTransfor.a(this.g);
        this.g = null;
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(ValueCallback<Uri> valueCallback, String str, String str2) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, int i) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, Bitmap bitmap) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, String str) {
        if (PatchProxy.proxy(new Object[]{webView, str}, this, changeQuickRedirect, false, 1170, new Class[]{WebView.class, String.class}, Void.TYPE).isSupported || this.i) {
            return;
        }
        this.i = true;
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fp).build());
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, String str, Bitmap bitmap) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1171, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        boolean z = str != null && Boolean.parseBoolean(str);
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(z ? SDefine.fq : SDefine.fr).build());
        a(z);
        finish();
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public boolean a(WebView webView, String str, String str2, JsResult jsResult) {
        return false;
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void b() {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void b(WebView webView, String str) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public boolean b(WebView webView, String str, String str2, JsResult jsResult) {
        return false;
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void c(WebView webView, String str) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public boolean c() {
        return false;
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1162, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        Logger.i("LoginRiskVerifyActivity_onCreate");
        if (Build.VERSION.SDK_INT < 26) {
            setRequestedOrientation(3);
        }
        getWindow().setSoftInputMode(3);
        Intent intent = getIntent();
        if (intent != null && intent.getExtras() != null) {
            try {
                this.g = (ActionTransfor.DataAction) intent.getExtras().getParcelable("action_request");
                this.a = (MiAppEntry) intent.getExtras().getParcelable(BaseMiActivity.a);
            } catch (Exception e) {
                Logger.i("LoginRiskVerifyActivity_onCreate_getExtra_ex:" + e.getMessage());
            }
        }
        e();
        RelativeLayout.LayoutParams layoutParamsD = d();
        getWindow().setFlags(1024, 1024);
        setContentView(this.e, layoutParamsD);
        ActionTransfor.DataAction dataAction = this.g;
        if (dataAction != null && dataAction.c != null) {
            this.f = this.g.c.getInt("riskCode");
            this.h = this.g.c.getInt("action");
            this.c = this.g.c.getLong("uuid");
            this.d = this.g.c.getString("serviceToken");
        }
        Logger.i("LoginRiskVerifyActivity_onCreate");
        g();
        SoftKeyBoardListener.a(this, new SoftKeyBoardListener.a() { // from class: com.xiaomi.gamecenter.sdk.ui.LoginRiskVerifyActivity.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.ui.SoftKeyBoardListener.a
            public void a(int i) {
                if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1172, new Class[]{Integer.TYPE}, Void.TYPE).isSupported || LoginRiskVerifyActivity.this.b == null || LoginRiskVerifyActivity.this.b.getVisibility() != 0) {
                    return;
                }
                LoginRiskVerifyActivity.this.b.c("javascript:onKeyboardChange(true);");
            }

            @Override // com.xiaomi.gamecenter.sdk.ui.SoftKeyBoardListener.a
            public void b(int i) {
                if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1173, new Class[]{Integer.TYPE}, Void.TYPE).isSupported || LoginRiskVerifyActivity.this.b == null || LoginRiskVerifyActivity.this.b.getVisibility() != 0) {
                    return;
                }
                LoginRiskVerifyActivity.this.b.c("javascript:onKeyboardChange(false);");
            }
        });
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), keyEvent}, this, changeQuickRedirect, false, 1167, new Class[]{Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (i == 4) {
            Logger.i("LoginRiskVerifyActivity_onKeyDown_KEYCODE_BACK");
            a(false);
        }
        return super.onKeyDown(i, keyEvent);
    }
}
