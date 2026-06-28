package com.xiaomi.gamecenter.sdk.ui.mifloat.utils;

import android.view.View;
import android.view.ViewGroup;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatView;

/* JADX INFO: loaded from: classes3.dex */
public class e {
    public static ChangeQuickRedirect changeQuickRedirect;

    private e() {
    }

    public static void a(View view) {
        if (PatchProxy.proxy(new Object[]{view}, null, changeQuickRedirect, true, 1641, new Class[]{View.class}, Void.TYPE).isSupported) {
            return;
        }
        if ((view instanceof MiFloatView) && MiFloatView.a > 0) {
            view.setTag(MiFloatView.a, true);
        }
        if (view == null || view.getParent() == null) {
            return;
        }
        ((ViewGroup) view.getParent()).removeView(view);
    }
}
