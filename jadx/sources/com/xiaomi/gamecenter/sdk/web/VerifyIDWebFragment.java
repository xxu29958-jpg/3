package com.xiaomi.gamecenter.sdk.web;

import android.app.Fragment;
import android.app.FragmentManager;
import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.JsResult;
import android.webkit.SslErrorHandler;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.anti.MiAntiConstants;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.utils.BtnClickUtil;
import com.xiaomi.gamecenter.sdk.utils.DensityUtils;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyActionType;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyIdTipDialogLayout;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyIdVisitorDialogLayout;
import com.xiaomi.gamecenter.sdk.web.webview.MiProgressView;
import com.xiaomi.gamecenter.sdk.web.webview.SdkWebView;

/* JADX INFO: loaded from: classes3.dex */
public class VerifyIDWebFragment extends Fragment implements View.OnClickListener, View.OnKeyListener, com.xiaomi.gamecenter.sdk.web.webview.webkit.c {
    public static ChangeQuickRedirect changeQuickRedirect;
    private SdkWebView a;
    private String b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private b j;
    private int k;
    private int l;
    private boolean m;
    private VerifyIdTipDialogLayout o;
    private VerifyIdVisitorDialogLayout p;
    private FrameLayout q;
    private String n = "";
    private View.OnKeyListener r = new View.OnKeyListener() { // from class: com.xiaomi.gamecenter.sdk.web.VerifyIDWebFragment.1
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // android.view.View.OnKeyListener
        public boolean onKey(View view, int i, KeyEvent keyEvent) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view, new Integer(i), keyEvent}, this, changeQuickRedirect, false, 2183, new Class[]{View.class, Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (i != 4 || keyEvent.getAction() != 1) {
                return false;
            }
            if (VerifyIDWebFragment.this.j == null) {
                VerifyIDWebFragment.b(VerifyIDWebFragment.this);
                return true;
            }
            if (VerifyIDWebFragment.this.a == null) {
                VerifyIDWebFragment.this.j.a();
                return true;
            }
            String url = VerifyIDWebFragment.this.a.getUrl();
            if (!VerifyIDWebFragment.this.a.getWebView().canGoBack() || VerifyIDWebFragment.this.n.equals(url)) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dz).build());
                VerifyIDWebFragment.e(VerifyIDWebFragment.this);
            } else {
                if (url != null) {
                    VerifyIDWebFragment.this.n = url;
                }
                VerifyIDWebFragment.this.a.getWebView().goBack();
            }
            return true;
        }
    };

    private void a(int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 2179, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(i).build());
    }

    private int b(int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 2180, new Class[]{Integer.TYPE}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (!"pay".equals(this.i)) {
            return i;
        }
        if (i == 2022) {
            return SDefine.fx;
        }
        if (i == 2023) {
            return SDefine.fy;
        }
        if (i == 2024) {
            return SDefine.fz;
        }
        if (i == 2025) {
            return SDefine.fA;
        }
        if (i == 2026) {
            return SDefine.fB;
        }
        if (i == 2027) {
            return SDefine.fC;
        }
        return -1;
    }

    static /* synthetic */ void b(VerifyIDWebFragment verifyIDWebFragment) {
        if (PatchProxy.proxy(new Object[]{verifyIDWebFragment}, null, changeQuickRedirect, true, 2181, new Class[]{VerifyIDWebFragment.class}, Void.TYPE).isSupported) {
            return;
        }
        verifyIDWebFragment.f();
    }

    private void e() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2175, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        if ("cp".equals(this.i)) {
            b bVar = this.j;
            if (bVar != null) {
                bVar.a();
            }
            f();
            return;
        }
        if (VerifyActionType.d.equals(this.i)) {
            b bVar2 = this.j;
            if (bVar2 != null) {
                bVar2.b();
            }
            f();
            return;
        }
        if (this.k != 404) {
            b bVar3 = this.j;
            if (bVar3 != null) {
                bVar3.b();
            }
            f();
            return;
        }
        this.a.setVisibility(4);
        if ("login".equals(this.i) && MiAntiConstants.a) {
            h();
        } else {
            g();
        }
    }

    static /* synthetic */ void e(VerifyIDWebFragment verifyIDWebFragment) {
        if (PatchProxy.proxy(new Object[]{verifyIDWebFragment}, null, changeQuickRedirect, true, 2182, new Class[]{VerifyIDWebFragment.class}, Void.TYPE).isSupported) {
            return;
        }
        verifyIDWebFragment.e();
    }

    private void f() {
        FragmentManager fragmentManager;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2176, new Class[0], Void.TYPE).isSupported || (fragmentManager = getFragmentManager()) == null) {
            return;
        }
        fragmentManager.beginTransaction().remove(fragmentManager.findFragmentByTag("VerifyWebView")).commitAllowingStateLoss();
    }

    private void g() {
        String str;
        String str2;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2177, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.a.setVisibility(8);
        VerifyIdVisitorDialogLayout verifyIdVisitorDialogLayout = this.p;
        if (verifyIdVisitorDialogLayout != null) {
            verifyIdVisitorDialogLayout.setVisibility(8);
        }
        if (this.o == null) {
            this.o = new VerifyIdTipDialogLayout(getActivity(), this);
            if ("pay".equals(this.i)) {
                str2 = "您未完成真实身份登记，根据国家规定，无法为游戏充值";
                str = "取消支付";
            } else {
                str = "退出游戏";
                str2 = ("login".equals(this.i) || VerifyActionType.i.equals(this.i)) ? "您未完成真实身份登记，根据国家规定，无法登录游戏" : "您未完成真实身份登记，根据国家规定，无法继续操作";
            }
            this.o.setTipText(str2);
            this.o.setOkBtnText(str);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(DensityUtils.a(getActivity(), 326.0f), -2);
            layoutParams.gravity = 17;
            this.q.addView(this.o, layoutParams);
        }
        this.o.setVisibility(0);
        a(b(2207));
    }

    private void h() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2178, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.a.setVisibility(8);
        VerifyIdTipDialogLayout verifyIdTipDialogLayout = this.o;
        if (verifyIdTipDialogLayout != null) {
            verifyIdTipDialogLayout.setVisibility(8);
        }
        if (this.p == null) {
            this.p = new VerifyIdVisitorDialogLayout(getActivity(), this);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(DensityUtils.a(getActivity(), 326.0f), -2);
            layoutParams.gravity = 17;
            this.q.addView(this.p, layoutParams);
        }
        this.p.setVisibility(0);
        a(b(2208));
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a() {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(ValueCallback<Uri> valueCallback, String str, String str2) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, int i) {
        MiProgressView miprogress;
        if (PatchProxy.proxy(new Object[]{webView, new Integer(i)}, this, changeQuickRedirect, false, 2172, new Class[]{WebView.class, Integer.TYPE}, Void.TYPE).isSupported || (miprogress = this.a.getMiprogress()) == null) {
            return;
        }
        if (i <= 0 || i >= 100) {
            miprogress.setVisibility(8);
        } else if (!miprogress.isShown()) {
            miprogress.setVisibility(0);
        }
        miprogress.setProgress(i);
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, Bitmap bitmap) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, String str) {
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(WebView webView, String str, Bitmap bitmap) {
    }

    public void a(b bVar) {
        this.j = bVar;
    }

    @Override // com.xiaomi.gamecenter.sdk.web.webview.webkit.c
    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2173, new Class[]{String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str)) {
            return;
        }
        if (TextUtils.equals(str, "success")) {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dE).build());
            b bVar = this.j;
            if (bVar != null) {
                bVar.b();
            }
            f();
            return;
        }
        if (!TextUtils.equals(str, "successWithToast")) {
            if (TextUtils.equals(str, "closed")) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dy).build());
                e();
                return;
            }
            return;
        }
        Toast.makeText(getActivity(), "已为您保存在小宝箱-优惠券中", 1).show();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dE).build());
        b bVar2 = this.j;
        if (bVar2 != null) {
            bVar2.b();
        }
        f();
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

    public View.OnKeyListener d() {
        return this.r;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 2171, new Class[]{View.class}, Void.TYPE).isSupported) {
            return;
        }
        int id = view.getId();
        if (BtnClickUtil.a()) {
            return;
        }
        VerifyIdTipDialogLayout verifyIdTipDialogLayout = this.o;
        if (verifyIdTipDialogLayout != null) {
            if (id == verifyIdTipDialogLayout.getOkBtnId()) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dA).build());
                b bVar = this.j;
                if (bVar != null) {
                    bVar.a();
                }
                f();
                return;
            }
            if (id == this.o.getVerifyBtnId()) {
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dB).build());
                this.o.setVisibility(8);
                this.a.setVisibility(0);
                return;
            }
        }
        VerifyIdVisitorDialogLayout verifyIdVisitorDialogLayout = this.p;
        if (verifyIdVisitorDialogLayout != null) {
            if (id != verifyIdVisitorDialogLayout.getVisitorBtnId()) {
                if (id == this.p.getVerifyBtnId()) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dB).build());
                    this.p.setVisibility(8);
                    this.a.setVisibility(0);
                    return;
                }
                return;
            }
            if (TextUtils.isEmpty(this.d) || TextUtils.isEmpty(this.h) || TextUtils.isEmpty(this.f) || TextUtils.isEmpty(this.e)) {
                Toast.makeText(getActivity(), "获取账号信息失败,无法进入游客模式", 1).show();
                return;
            }
            MiAntiSDK.a(new GameInfo(this.d, getActivity().getPackageName(), true, false));
            UserInfo userInfo = new UserInfo(this.h, this.f, this.e);
            userInfo.a(MiAntiConstants.a);
            MiAntiSDK.a(userInfo);
            MiAntiSDK.a(this.g);
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dE).build());
            b bVar2 = this.j;
            if (bVar2 != null) {
                bVar2.b();
            }
            f();
        }
    }

    @Override // android.app.Fragment
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 2168, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        getActivity().getWindow().setFlags(1024, com.alipay.sdk.m.p0.c.n);
        this.b = getArguments().getString("_url");
        this.k = getArguments().getInt("_code");
        this.c = getArguments().getString("_bgUrl");
        this.l = getArguments().getInt("_configId");
        this.i = getArguments().getString("_actionType");
        this.m = getArguments().getBoolean("_visitorMode");
        this.e = getArguments().getString("_session");
        this.f = getArguments().getString("_openId");
        this.h = getArguments().getString("_uId");
        this.g = getActivity().getPackageName();
        this.d = MiCommplatform.getInstance().getMiAppInfo().getAppId();
    }

    @Override // android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{layoutInflater, viewGroup, bundle}, this, changeQuickRedirect, false, 2169, new Class[]{LayoutInflater.class, ViewGroup.class, Bundle.class}, View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        FrameLayout frameLayout = new FrameLayout(getActivity());
        this.q = frameLayout;
        frameLayout.setBackgroundColor(0);
        this.a = new SdkWebView(getActivity());
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(DensityUtils.a(getActivity(), 320.0f), DensityUtils.a(getActivity(), 300.0f));
        layoutParams.gravity = 17;
        if (DebugUtils.b()) {
            WebView.setWebContentsDebuggingEnabled(true);
        }
        this.a.setLayoutParams(layoutParams);
        this.a.setBackgroundColor(0);
        this.a.setCorner(getResources().getDimension(ResourceUtil.h(getActivity(), "view_dimen_10")));
        this.a.setOnKeyListener(this.r);
        this.q.addView(this.a);
        this.a.a(this, null, "test", null);
        this.a.c(this.b);
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dx).build());
        return this.q;
    }

    @Override // android.view.View.OnKeyListener
    public boolean onKey(View view, int i, KeyEvent keyEvent) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view, new Integer(i), keyEvent}, this, changeQuickRedirect, false, 2174, new Class[]{View.class, Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (TextUtils.equals(VerifyActionType.i, this.i)) {
            return true;
        }
        if (i != 4 || keyEvent.getAction() != 1) {
            return false;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dz).build());
        e();
        return true;
    }

    @Override // android.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{view, bundle}, this, changeQuickRedirect, false, 2170, new Class[]{View.class, Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onViewCreated(view, bundle);
    }
}
