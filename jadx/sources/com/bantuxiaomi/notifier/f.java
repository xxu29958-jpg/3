package com.bantuxiaomi.notifier;

import android.util.Log;
import com.bantuxiaomi.User;
import com.bantuxiaomi.entity.UserInfo;

/* JADX INFO: compiled from: BaseSwitchAccountNotifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class f implements SwitchAccountNotifier {
    private static final String a = "BaseLib.BSAN";
    private SwitchAccountNotifier b;

    public f(SwitchAccountNotifier switchAccountNotifier) {
        this.b = null;
        this.b = switchAccountNotifier;
    }

    @Override // com.bantuxiaomi.notifier.LoginNotifier
    public final void onSuccess(UserInfo userInfo) {
        Log.d(a, "=>BSAN onSuccess");
        User.getInstance().setUserInfo(userInfo);
        if (this.b != null) {
            this.b.onSuccess(userInfo);
        }
    }

    @Override // com.bantuxiaomi.notifier.LoginNotifier
    public final void onCancel() {
        Log.d(a, "=>BSAN onCancel");
        if (this.b != null) {
            this.b.onCancel();
        }
    }

    @Override // com.bantuxiaomi.notifier.LoginNotifier
    public final void onFailed(String message, String trace) {
        Log.d(a, "=>BSAN onFailed message = " + message + ", trace = " + trace);
        if (this.b != null) {
            this.b.onFailed(message, trace);
        }
    }
}
