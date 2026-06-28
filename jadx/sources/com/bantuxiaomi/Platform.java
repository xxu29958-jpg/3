package com.bantuxiaomi;

import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.notifier.ChargeNotifier;
import com.bantuxiaomi.notifier.ExitNotifier;
import com.bantuxiaomi.notifier.InitNotifier;
import com.bantuxiaomi.notifier.LoginNotifier;
import com.bantuxiaomi.notifier.LogoutNotifier;
import com.bantuxiaomi.notifier.PayNotifier;
import com.bantuxiaomi.notifier.SwitchAccountNotifier;
import com.bantuxiaomi.notifier.a;
import com.bantuxiaomi.notifier.b;
import com.bantuxiaomi.notifier.c;
import com.bantuxiaomi.notifier.d;
import com.bantuxiaomi.notifier.e;
import com.bantuxiaomi.notifier.f;
import com.bantuxiaomi.utility.AppConfig;

/* JADX INFO: compiled from: QuickSDK.java */
/* JADX INFO: loaded from: classes.dex */
public class Platform {
    private static Platform a = null;
    private InitNotifier b = null;
    private LoginNotifier c = null;
    private LogoutNotifier d = null;
    private ExitNotifier e = null;
    private PayNotifier f = null;
    private ChargeNotifier g = null;
    private SwitchAccountNotifier h = null;

    private Platform() {
    }

    public static Platform getInstance() {
        if (a == null) {
            a = new Platform();
        }
        return a;
    }

    public Platform setDebugMode(boolean debugMode) {
        AppConfig.getInstance().setDebugMode(debugMode);
        return a;
    }

    public Platform setIsLandScape(boolean isLandScape) {
        AppConfig.getInstance().setIsLandScape(isLandScape);
        return a;
    }

    public Platform setInitNotifier(InitNotifier notifier) {
        this.b = new b(notifier);
        return a;
    }

    public Platform setLoginNotifier(LoginNotifier notifier) {
        this.c = new c(notifier);
        return a;
    }

    public Platform setLogoutNotifier(LogoutNotifier notifier) {
        this.d = new d(notifier);
        return a;
    }

    public Platform setExitNotifier(ExitNotifier notifier) {
        this.e = new a(notifier);
        return a;
    }

    public Platform setPayNotifier(PayNotifier notifier) {
        this.f = new e(notifier);
        return a;
    }

    public Platform setChargeNotifier(ChargeNotifier notifier) {
        this.g = notifier;
        return a;
    }

    public Platform setSwitchAccountNotifier(SwitchAccountNotifier notifier) {
        this.h = new f(notifier);
        return a;
    }

    @Deprecated
    public Platform setShowExitDialog(boolean dialogShow) {
        AppConfig.getInstance().setShowExistDialog(dialogShow);
        return a;
    }

    public boolean isShowExitDialog() {
        return Sdk.getInstance().isSDKShowExitDialog();
    }

    public Boolean isLandscape() {
        return Boolean.valueOf(AppConfig.getInstance().isLandScape());
    }

    public InitNotifier getInitNotifier() {
        return this.b;
    }

    public LoginNotifier getLoginNotifier() {
        return this.c;
    }

    public LogoutNotifier getLogoutNotifier() {
        return this.d;
    }

    public ExitNotifier getExitNotifier() {
        return this.e;
    }

    public PayNotifier getPayNotifier() {
        return this.f;
    }

    public ChargeNotifier getChargeNotifier() {
        return this.g;
    }

    public SwitchAccountNotifier getSwitchAccountNotifier() {
        if (this.h == null) {
            this.h = new SwitchAccountNotifier() { // from class: com.bantuxiaomi.Platform.1
                @Override // com.bantuxiaomi.notifier.LoginNotifier
                public void onSuccess(UserInfo userInfo) {
                    if (Platform.this.c != null) {
                        Platform.this.c.onSuccess(userInfo);
                    }
                }

                @Override // com.bantuxiaomi.notifier.LoginNotifier
                public void onCancel() {
                    if (Platform.this.c != null) {
                        Platform.this.c.onCancel();
                    }
                }

                @Override // com.bantuxiaomi.notifier.LoginNotifier
                public void onFailed(String message, String trace) {
                    if (Platform.this.c != null) {
                        Platform.this.c.onFailed(message, trace);
                    }
                }
            };
        }
        return this.h;
    }
}
