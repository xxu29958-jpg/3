package com.xiaomi.gamecenter.sdk.ui;

import android.R;
import android.app.AlertDialog;
import android.content.Context;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiAlertDialog {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static AlertDialog.Builder a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1183, new Class[]{Context.class}, AlertDialog.Builder.class);
        return patchProxyResultProxy.isSupported ? (AlertDialog.Builder) patchProxyResultProxy.result : new AlertDialog.Builder(context, R.style.Theme.Material.Light.Dialog.Alert);
    }
}
