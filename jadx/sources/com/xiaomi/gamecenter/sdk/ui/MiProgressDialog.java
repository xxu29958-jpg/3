package com.xiaomi.gamecenter.sdk.ui;

import android.R;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiProgressDialog {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static ProgressDialog a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1209, new Class[]{Context.class}, ProgressDialog.class);
        return patchProxyResultProxy.isSupported ? (ProgressDialog) patchProxyResultProxy.result : new ProgressDialog(context, R.style.Theme.Material.Light.Dialog);
    }

    public static ProgressDialog a(Context context, CharSequence charSequence, CharSequence charSequence2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, charSequence, charSequence2}, null, changeQuickRedirect, true, 1210, new Class[]{Context.class, CharSequence.class, CharSequence.class}, ProgressDialog.class);
        return patchProxyResultProxy.isSupported ? (ProgressDialog) patchProxyResultProxy.result : a(context, charSequence, charSequence2, false);
    }

    public static ProgressDialog a(Context context, CharSequence charSequence, CharSequence charSequence2, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, charSequence, charSequence2, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 1211, new Class[]{Context.class, CharSequence.class, CharSequence.class, Boolean.TYPE}, ProgressDialog.class);
        return patchProxyResultProxy.isSupported ? (ProgressDialog) patchProxyResultProxy.result : a(context, charSequence, charSequence2, z, false);
    }

    public static ProgressDialog a(Context context, CharSequence charSequence, CharSequence charSequence2, boolean z, boolean z2) {
        Object[] objArr = {context, charSequence, charSequence2, new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Boolean.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1212, new Class[]{Context.class, CharSequence.class, CharSequence.class, cls, cls}, ProgressDialog.class);
        return patchProxyResultProxy.isSupported ? (ProgressDialog) patchProxyResultProxy.result : a(context, charSequence, charSequence2, z, z2, null);
    }

    public static ProgressDialog a(Context context, CharSequence charSequence, CharSequence charSequence2, boolean z, boolean z2, DialogInterface.OnCancelListener onCancelListener) {
        Object[] objArr = {context, charSequence, charSequence2, new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0), onCancelListener};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Boolean.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1213, new Class[]{Context.class, CharSequence.class, CharSequence.class, cls, cls, DialogInterface.OnCancelListener.class}, ProgressDialog.class);
        if (patchProxyResultProxy.isSupported) {
            return (ProgressDialog) patchProxyResultProxy.result;
        }
        ProgressDialog progressDialog = new ProgressDialog(context, R.style.Theme.Material.Light.Dialog);
        progressDialog.setTitle(charSequence);
        progressDialog.setMessage(charSequence2);
        progressDialog.setIndeterminate(z);
        progressDialog.setCancelable(z2);
        progressDialog.setOnCancelListener(onCancelListener);
        progressDialog.show();
        return progressDialog;
    }
}
