package com.xiaomi.gamecenter.sdk.milink;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.GeneralStatInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.LoginEvent;
import com.xiaomi.gamecenter.sdk.protocol.GameLastLoginInfo;
import com.xiaomi.gamecenter.sdk.protocol.MessageFactory;
import com.xiaomi.gamecenter.sdk.protocol.ReqLoginForThirdOauth;
import com.xiaomi.gamecenter.sdk.protocol.ServiceToken;
import com.xiaomi.gamecenter.sdk.protocol.login.LoginThirdOauthResult;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.ui.b;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class LoginForSDK extends LoginBase {
    public static ChangeQuickRedirect changeQuickRedirect;
    private static final String g = Logger.DEF_TAG + ".LoginForSDK";
    private LoginEvent.OAuthResultEvent h;
    private AccountType i;
    private LoginThirdOauthResult j = null;

    public LoginForSDK(Context context, b bVar, LoginEvent.OAuthResultEvent oAuthResultEvent, MiAppEntry miAppEntry) {
        this.f = false;
        this.h = oAuthResultEvent;
        this.i = oAuthResultEvent.h();
        this.e = miAppEntry;
        this.a = context;
        this.c = bVar;
        HyUtils.a().submit(this);
    }

    @Override // com.xiaomi.gamecenter.sdk.milink.LoginBase
    public void a(GameLastLoginInfo gameLastLoginInfo) throws Throwable {
        if (PatchProxy.proxy(new Object[]{gameLastLoginInfo}, this, changeQuickRedirect, false, 969, new Class[]{GameLastLoginInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        if (gameLastLoginInfo == null || this.j == null) {
            this.c.a("登录信息为空，可能需要重新登录，甚至清除缓存。");
            return;
        }
        int iA = gameLastLoginInfo.a();
        String str = g;
        Logger.i(str, "LoginForSDK_processLoginResult_loginInfo_code:" + iA);
        if (iA != 200 && iA != 8003) {
            b(gameLastLoginInfo);
            return;
        }
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a(gameLastLoginInfo.e());
        Logger.i(str, "LoginForSDK_processLoginResult_milink_service_token:" + this.d);
        String strG = gameLastLoginInfo.g();
        Logger.i(str, "LoginForSDK_processLoginResult_GetServiceToken:" + strG);
        ServiceToken.b(this.i);
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b.b().a(strG);
        ServiceToken.a(strG, gameLastLoginInfo.b(), this.i);
        PackgeInfoHelper.a().a(this.e.getNewAppId(), this.i);
        if (iA == 8003 && this.e != null) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("uid", this.b);
                jSONObject.put("openId", gameLastLoginInfo.b());
                jSONObject.put("openSession", gameLastLoginInfo.d());
            } catch (JSONException unused) {
            }
            this.c.a(iA, jSONObject.toString());
            return;
        }
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put("uid", this.b);
            jSONObject2.put("openId", gameLastLoginInfo.b());
            jSONObject2.put("openSession", gameLastLoginInfo.d());
            jSONObject2.put("accountType", this.i.ordinal());
            jSONObject2.put("isAuto", false);
            jSONObject2.put("serviceToken", this.d);
            jSONObject2.put("nickname", this.j.d());
            jSONObject2.put("sex", this.j.k());
            jSONObject2.put("img", this.j.e());
        } catch (JSONException unused2) {
            this.c.a("JSONException");
        }
        this.c.c(jSONObject2.toString());
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 968, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Logger.i("LoginForSDK_run_login_begin_accountType=" + this.i);
        JSONObject jSONObjectA = new ReqLoginForThirdOauth(this.a, this.h.a(), this.h.e(), this.h.f(), this.h.b(), true).a();
        if (jSONObjectA == null) {
            this.c.a("登录返回为空。");
            return;
        }
        LoginThirdOauthResult loginThirdOauthResult = new LoginThirdOauthResult(jSONObjectA);
        this.j = loginThirdOauthResult;
        if (loginThirdOauthResult.a() != 0) {
            this.c.a("登录返回异常。", this.j.a());
            return;
        }
        Logger.i("LoginForSDK_run_oauth_uid=" + this.j.b());
        MilinkAccount.a(this.j, this.i);
        this.b = this.j.b();
        GeneralStatInfo.a(this.b);
        DataCollectFactory.updateFuid(String.valueOf(this.b));
        this.d = this.j.c();
        GameLastLoginInfo gameLastLoginInfoA = MessageFactory.a(this.a, this.b, this.d, this.e);
        Logger.i(g, "LoginForSDK_run_loginInfo:" + gameLastLoginInfoA);
        a(gameLastLoginInfoA);
    }
}
