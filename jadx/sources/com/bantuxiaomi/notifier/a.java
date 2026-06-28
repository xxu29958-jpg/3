package com.bantuxiaomi.notifier;

import android.util.Log;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;

/* JADX INFO: compiled from: BaseExitNotifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class a implements ExitNotifier {
    private static final String a = "BaseLib.BEN";
    private ExitNotifier b;

    public a(ExitNotifier exitNotifier) {
        this.b = null;
        this.b = exitNotifier;
    }

    @Override // com.bantuxiaomi.notifier.ExitNotifier
    public final void onSuccess() {
        Log.d(a, "=>BEN onSuccess");
        PluginManager.a().a(PluginNode.AFTER_EXIT, new Object[0]);
        PluginManager.a();
        PluginManager.b();
        if (this.b != null) {
            this.b.onSuccess();
        }
    }

    @Override // com.bantuxiaomi.notifier.ExitNotifier
    public final void onFailed(String message, String trace) {
        Log.d(a, "=>BEN onFailed message = " + message + ", trace = " + trace);
        if (this.b != null) {
            this.b.onFailed(message, trace);
        }
    }
}
