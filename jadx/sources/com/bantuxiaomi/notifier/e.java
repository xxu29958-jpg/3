package com.bantuxiaomi.notifier;

import android.util.Log;
import com.bantuxiaomi.Payment;
import com.bantuxiaomi.Sdk;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.plugin.PluginStatus;

/* JADX INFO: compiled from: BasePayNotifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class e implements PayNotifier {
    private static final String a = "BaseLib.BPN";
    private PayNotifier b;

    public e(PayNotifier payNotifier) {
        this.b = null;
        this.b = payNotifier;
    }

    @Override // com.bantuxiaomi.notifier.PayNotifier
    public final void onSuccess(String sdkOrderID, String cpOrderID, String extrasParams) {
        Log.d(a, "=>BPN onSuccess");
        if (this.b != null) {
            this.b.onSuccess(sdkOrderID, cpOrderID, extrasParams);
        }
        PluginManager.a().a(PluginNode.AFTER_PAY, Sdk.getInstance().getActivity(), PluginStatus.PAY_SUCCESS, cpOrderID);
        if (Payment.getInstance().b) {
            Sdk.getInstance().getActivity();
            Payment.getInstance().b = false;
        }
    }

    @Override // com.bantuxiaomi.notifier.PayNotifier
    public final void onCancel(String cpOrderID) {
        Log.d(a, "=>BPN onCancel");
        if (this.b != null) {
            this.b.onCancel(cpOrderID);
        }
        PluginManager.a().a(PluginNode.AFTER_PAY, Sdk.getInstance().getActivity(), PluginStatus.PAY_CANCEL, cpOrderID);
        if (Payment.getInstance().d) {
            Sdk.getInstance().getActivity();
            Payment.getInstance().d = false;
        }
    }

    @Override // com.bantuxiaomi.notifier.PayNotifier
    public final void onFailed(String cpOrderID, String message, String trace) {
        Log.d(a, "=>BPN onFailed message = " + message + ", trace = " + trace);
        if (this.b != null) {
            this.b.onFailed(cpOrderID, message, trace);
        }
        PluginManager.a().a(PluginNode.AFTER_PAY, Sdk.getInstance().getActivity(), PluginStatus.PAY_FAILED, cpOrderID);
        if (Payment.getInstance().c) {
            Sdk.getInstance().getActivity();
            Payment.getInstance().c = false;
        }
    }
}
