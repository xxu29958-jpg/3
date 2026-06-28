package com.xiaomi.gamecenter.sdk.verifyid;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class VerifyIdVisitorDialogLayout extends RelativeLayout {
    public static ChangeQuickRedirect changeQuickRedirect;
    private View.OnClickListener a;
    private TextView b;
    private TextView c;

    public VerifyIdVisitorDialogLayout(Context context, View.OnClickListener onClickListener) {
        super(context);
        this.a = onClickListener;
        a();
    }

    private void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2153, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(ResourceUtils.f(getContext(), "mio_dialog_verify_visitor"), this);
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "mio_dialog_verify_visitor_verify"));
        this.c = textView;
        textView.setOnClickListener(this.a);
        TextView textView2 = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "mio_dialog_verify_visitor_visitor"));
        this.b = textView2;
        textView2.setOnClickListener(this.a);
    }

    public int getVerifyBtnId() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2154, new Class[0], Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : this.c.getId();
    }

    public int getVisitorBtnId() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2155, new Class[0], Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : this.b.getId();
    }
}
