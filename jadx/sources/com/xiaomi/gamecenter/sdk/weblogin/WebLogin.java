package com.xiaomi.gamecenter.sdk.weblogin;

import android.R;
import android.app.Activity;
import android.os.Bundle;
import com.xiaomi.gamecenter.sdk.MiErrorCode;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import com.xiaomi.gamecenter.sdk.utils.SocketTouch;
import com.xiaomi.gamecenter.sdk.web.LoginWebFragment;
import com.xiaomi.gamecenter.sdk.web.e;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;

/* JADX INFO: loaded from: classes3.dex */
public class WebLogin {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "MiGameSDK";
    private Activity a;
    private e b;
    private AccountType c;

    public WebLogin(Activity activity, AccountType accountType) {
        this.a = activity;
        this.c = accountType;
    }

    public void a(e eVar) {
        if (PatchProxy.proxy(new Object[]{eVar}, this, changeQuickRedirect, false, 2264, new Class[]{e.class}, Void.TYPE).isSupported) {
            return;
        }
        this.b = eVar;
        Bundle bundle = new Bundle();
        String strB = SocketTouch.b();
        Logger.e(d, "WebLogin login:" + this.c);
        if (AccountType.AccountType_MI == this.c) {
            String strEncode = "http://game.xiaomi.com/oauthcallback/mioauth";
            try {
                strEncode = URLEncoder.encode("http://game.xiaomi.com/oauthcallback/mioauth", RSASignature.c);
            } catch (UnsupportedEncodingException unused) {
            }
            bundle.putString("_url", "https://account.xiaomi.com/oauth2/authorize?client_id=2882303761517516898&response_type=code&scope=1 3&redirect_uri=" + strEncode + "&state=" + strB);
            bundle.putInt("_accountType", MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_MI);
            bundle.putString("_state", strB);
            LoginWebFragment loginWebFragment = new LoginWebFragment();
            loginWebFragment.setArguments(bundle);
            loginWebFragment.a(this.b);
            this.a.getFragmentManager().beginTransaction().add(R.id.content, loginWebFragment, "LoginWebView").commitAllowingStateLoss();
        }
    }
}
