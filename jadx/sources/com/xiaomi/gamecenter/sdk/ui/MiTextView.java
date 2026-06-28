package com.xiaomi.gamecenter.sdk.ui;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiTextView extends TextView implements a {
    public static ChangeQuickRedirect changeQuickRedirect;
    private RelativeLayout.LayoutParams a;
    private int b;

    public MiTextView(Context context) {
        super(context);
        this.b = TextColors.b;
        a(context);
    }

    public MiTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.b = TextColors.b;
        a(context);
    }

    public MiTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.b = TextColors.b;
        a(context);
    }

    public MiTextView(Context context, View.OnClickListener onClickListener) {
        super(context);
        this.b = TextColors.b;
        setClickable(true);
        setEnabled(true);
        setId(hashCode());
        setTextSize(16.0f);
        setTextColor(-16777216);
        setText("");
        setOnClickListener(onClickListener);
    }

    private void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1219, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        setTextSize(16.0f);
        setTextColor(this.b);
        setId(hashCode());
    }

    private void e() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1220, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.a = new RelativeLayout.LayoutParams(-2, -2);
    }

    private void f() {
        if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1222, new Class[0], Void.TYPE).isSupported && this.a == null) {
            e();
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public RelativeLayout.LayoutParams a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1229, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        this.a.addRule(11);
        return this.a;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public RelativeLayout.LayoutParams a(View view) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1226, new Class[]{View.class}, RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        this.a.addRule(6, view.hashCode());
        return this.a;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public RelativeLayout.LayoutParams b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1230, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        this.a.addRule(9);
        return this.a;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public RelativeLayout.LayoutParams b(View view) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1227, new Class[]{View.class}, RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        this.a.addRule(3, view.hashCode());
        return this.a;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public RelativeLayout.LayoutParams c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1231, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        this.a.addRule(12);
        return this.a;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public RelativeLayout.LayoutParams c(View view) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1228, new Class[]{View.class}, RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        this.a.addRule(1, view.hashCode());
        return this.a;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public RelativeLayout.LayoutParams d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1232, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        this.a.addRule(15);
        return this.a;
    }

    public int getDefaultColor() {
        return this.b;
    }

    public RelativeLayout.LayoutParams getMiLayoutParam() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1223, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        f();
        return this.a;
    }

    public void setMiDrawableResource(Drawable drawable) {
        if (PatchProxy.proxy(new Object[]{drawable}, this, changeQuickRedirect, false, 1224, new Class[]{Drawable.class}, Void.TYPE).isSupported) {
            return;
        }
        setBackgroundDrawable(drawable);
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.a
    public void setMiLayoutParam(RelativeLayout.LayoutParams layoutParams) {
        if (PatchProxy.proxy(new Object[]{layoutParams}, this, changeQuickRedirect, false, 1221, new Class[]{RelativeLayout.LayoutParams.class}, Void.TYPE).isSupported) {
            return;
        }
        f();
        this.a = layoutParams;
    }

    public void setMiText(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1225, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        setText(str);
    }
}
