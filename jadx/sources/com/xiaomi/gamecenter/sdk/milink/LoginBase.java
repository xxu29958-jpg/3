package com.xiaomi.gamecenter.sdk.milink;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.protocol.GameLastLoginInfo;
import com.xiaomi.gamecenter.sdk.protocol.MessageFactory;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import com.xiaomi.gamecenter.sdk.ui.LoginRiskVerifyActivity;
import com.xiaomi.gamecenter.sdk.ui.b;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;

/* JADX INFO: loaded from: classes3.dex */
public abstract class LoginBase implements Runnable {
    public static ChangeQuickRedirect changeQuickRedirect;
    private static final String g = Logger.DEF_TAG + ".LoginBase";
    public Context a;
    public b c;
    public MiAppEntry e;
    public boolean f;
    public long b = -1;
    public String d = null;

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 962, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        String str = g;
        Logger.i(str, "startMessageVerify_continueLogin_begin");
        GameLastLoginInfo gameLastLoginInfoA = MessageFactory.a(this.a, this.b, this.d, this.e);
        Logger.i(str, "startMessageVerify_continueLogin_loginInfo：" + gameLastLoginInfoA);
        a(gameLastLoginInfoA);
    }

    public void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 961, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.milink.LoginBase$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.c();
            }
        });
    }

    public void a(int i, int i2, final GameLastLoginInfo gameLastLoginInfo) {
        Object[] objArr = {new Integer(i), new Integer(i2), gameLastLoginInfo};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 960, new Class[]{cls, cls, GameLastLoginInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        String str = g;
        Logger.i(str, "startMessageVerify_riskCode:" + i);
        Logger.i(str, "startMessageVerify_milinkUid:" + this.b);
        Logger.i(str, "startMessageVerify_milinkServiceToken:" + this.d);
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fl).build());
        Bundle bundle = new Bundle();
        bundle.putInt("riskCode", i);
        bundle.putInt("action", i2);
        bundle.putLong("uuid", this.b);
        bundle.putString("serviceToken", this.d);
        if (ActionTransfor.a(this.a, LoginRiskVerifyActivity.class, new ActionTransfor.DataAction(bundle), new ActionTransfor.a() { // from class: com.xiaomi.gamecenter.sdk.milink.LoginBase.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.ui.ActionTransfor.a
            public void a(ActionTransfor.DataAction dataAction) {
                if (PatchProxy.proxy(new Object[]{dataAction}, this, changeQuickRedirect, false, 963, new Class[]{ActionTransfor.DataAction.class}, Void.TYPE).isSupported) {
                    return;
                }
                if (dataAction != null && dataAction.d == 118) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fn).build());
                    Logger.i(LoginBase.g, "startMessageVerify_Verify_Success");
                    LoginBase.this.a();
                } else {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fo).build());
                    Logger.i(LoginBase.g, "startMessageVerify_Verify_Fail");
                    if (LoginBase.this.c != null) {
                        LoginBase.this.c.a(gameLastLoginInfo.f(), gameLastLoginInfo.a());
                    }
                }
            }
        }, false, this.e)) {
            return;
        }
        Logger.i(str, "startMessageVerify_startActivity_fail");
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.fm).build());
        b bVar = this.c;
        if (bVar != null) {
            bVar.a(gameLastLoginInfo.f(), gameLastLoginInfo.a());
        }
    }

    abstract void a(GameLastLoginInfo gameLastLoginInfo);

    public void b(GameLastLoginInfo gameLastLoginInfo) {
        if (PatchProxy.proxy(new Object[]{gameLastLoginInfo}, this, changeQuickRedirect, false, 959, new Class[]{GameLastLoginInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        int iA = gameLastLoginInfo.a();
        int iH = gameLastLoginInfo.h();
        if (iA == 8001 || iA == 8002) {
            String strF = gameLastLoginInfo.f();
            if (TextUtils.isEmpty(strF)) {
                strF = iA == 8001 ? "您今天游戏时长已超过90分钟，根据国家相关规定，今天您将无法登录游戏，请注意休息，明天再来哦" : "您今天游戏时长已超过180分钟，根据国家相关规定，今天您将无法登录游戏，请注意休息，明天再来哦";
            }
            this.c.a(iA, strF);
            return;
        }
        if (iA == 8004) {
            String strF2 = gameLastLoginInfo.f();
            if (TextUtils.isEmpty(strF2)) {
                strF2 = "每天的22:00 ～ 次日8:00为休息时间，根据国家相关规定，今天您将无法登录游戏，请注意休息哦";
            }
            this.c.a(iA, strF2);
            return;
        }
        if (iA == 9006 && (iH == 7003 || iH == 8009)) {
            a(iH, gameLastLoginInfo.j(), gameLastLoginInfo);
        } else if (this.f) {
            this.c.b(TextUtils.isEmpty(gameLastLoginInfo.f()) ? "登录信息异常" : gameLastLoginInfo.f(), iA);
        } else {
            this.c.a(gameLastLoginInfo.f(), gameLastLoginInfo.a());
        }
    }
}
