package com.bantuxiaomi.notifier;

import android.util.Log;
import com.bantuxiaomi.Sdk;
import com.bantuxiaomi.User;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.plugin.PluginStatus;

/* JADX INFO: compiled from: BaseLogoutNotifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class d implements LogoutNotifier {
    private static final String a = "BaseLib.BLON";
    private LogoutNotifier b;

    public d(LogoutNotifier logoutNotifier) {
        this.b = null;
        this.b = logoutNotifier;
    }

    @Override // com.bantuxiaomi.notifier.LogoutNotifier
    public final void onSuccess() {
        Log.d(a, "=>BLON onSuccess");
        User.getInstance().setUserInfo(null);
        if (this.b != null) {
            this.b.onSuccess();
        }
        PluginManager.a().a(PluginNode.AFTER_LOGOUT, Sdk.getInstance().getActivity());
        Connect.getInstance().b();
    }

    @Override // com.bantuxiaomi.notifier.LogoutNotifier
    public final void onFailed(String message, String trace) {
        Log.d(a, "=>BLON onFailed message = " + message + ", trace = " + trace);
        if (this.b != null) {
            this.b.onFailed(message, trace);
        }
        PluginManager.a().a(PluginNode.AFTER_LOGOUT, Sdk.getInstance().getActivity(), PluginStatus.LOGOUT_FAILED);
    }
}
