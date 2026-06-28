package com.bantuxiaomi.notifier;

import android.util.Log;
import com.bantuxiaomi.Sdk;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.plugin.PluginStatus;

/* JADX INFO: compiled from: BaseInitNotifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class b implements InitNotifier {
    private static final String a = "BaseLib.BIN";
    private InitNotifier b;

    public b(InitNotifier initNotifier) {
        this.b = null;
        this.b = initNotifier;
    }

    @Override // com.bantuxiaomi.notifier.InitNotifier
    public final void onSuccess() {
        Log.d(a, "=>BIN onSuccess");
        if (this.b != null) {
            this.b.onSuccess();
        }
        if (Sdk.getInstance().a) {
            Sdk.getInstance().getActivity();
            Sdk.getInstance().a = false;
        }
        PluginManager.a().a(PluginNode.AFTER_INIT, Sdk.getInstance().getActivity(), PluginStatus.INIT_SUCCESS);
    }

    @Override // com.bantuxiaomi.notifier.InitNotifier
    public final void onFailed(String message, String trace) {
        Log.d(a, "=>BIN onFailed message = " + message + ", trace = " + trace);
        if (this.b != null) {
            this.b.onFailed(message, trace);
        }
        if (Sdk.getInstance().b) {
            Sdk.getInstance().getActivity();
            Sdk.getInstance().b = false;
        }
        PluginManager.a().a(PluginNode.AFTER_INIT, Sdk.getInstance().getActivity(), PluginStatus.INIT_FAILED);
    }
}
