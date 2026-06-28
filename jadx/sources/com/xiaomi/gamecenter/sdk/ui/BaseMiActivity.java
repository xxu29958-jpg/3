package com.xiaomi.gamecenter.sdk.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.View;
import android.widget.RelativeLayout;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BaseMiActivity extends Activity {
    public static final String a = "app";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    protected static int e = 0;
    protected static int f = 0;
    public static float g = 0.0f;
    public static DisplayMetrics h = null;
    private static final String k = Logger.DEF_TAG + ".BaseMiActivity";
    private static final int m = 2000000;
    protected Context b;
    protected RelativeLayout c;
    protected RelativeLayout d;
    protected Intent i;
    protected MiAppEntry j;
    private ActionTransfor.DataAction l;

    public static int a() {
        return e;
    }

    private static int a(float f2, float f3) {
        return (int) ((f2 / f3) + (e > 480 ? 3.0f : 0.5f));
    }

    public static int a(int i) {
        return (int) (g * ((float) (((double) i) / 1.5d)));
    }

    public static int a(Context context, float f2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, new Float(f2)}, null, changeQuickRedirect, true, 1142, new Class[]{Context.class, Float.TYPE}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : (int) TypedValue.applyDimension(1, f2, context.getResources().getDisplayMetrics());
    }

    public static void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1144, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        ((Activity) context).finish();
    }

    public static void a(Context context, int i) {
        if (PatchProxy.proxy(new Object[]{context, new Integer(i)}, null, changeQuickRedirect, true, 1145, new Class[]{Context.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        ((Activity) context).setResult(i);
    }

    public static void a(Context context, int i, Intent intent) {
        if (PatchProxy.proxy(new Object[]{context, new Integer(i), intent}, null, changeQuickRedirect, true, 1146, new Class[]{Context.class, Integer.TYPE, Intent.class}, Void.TYPE).isSupported) {
            return;
        }
        ((Activity) context).setResult(i, intent);
    }

    public static void a(Context context, Intent intent, int i) {
        if (PatchProxy.proxy(new Object[]{context, intent, new Integer(i)}, null, changeQuickRedirect, true, 1143, new Class[]{Context.class, Intent.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        ((Activity) context).startActivityForResult(intent, i);
    }

    public static int b(int i) {
        float f2 = g;
        return (int) (f2 * (f2 >= 2.0f ? i / 2 : (float) ((((double) i) / 1.5d) / 1.5d)));
    }

    public static int c(int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, null, changeQuickRedirect, true, 1141, new Class[]{Integer.TYPE}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : a(TypedValue.applyDimension(0, i, h), h.scaledDensity);
    }

    public static float e() {
        return g;
    }

    private void g() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1134, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        e = getWindowManager().getDefaultDisplay().getWidth();
        f = getWindowManager().getDefaultDisplay().getHeight();
    }

    public void a(ActionTransfor.ActionResult actionResult, int i) {
        ActionTransfor.DataAction dataAction;
        if (PatchProxy.proxy(new Object[]{actionResult, new Integer(i)}, this, changeQuickRedirect, false, 1137, new Class[]{ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported || (dataAction = this.l) == null) {
            return;
        }
        dataAction.b = actionResult;
        this.l.d = i;
        ActionTransferUtils.a(this.l);
    }

    public void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1136, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (z) {
            getWindow().setFlags(1024, 1024);
        } else {
            getWindow().setFlags(1024, com.alipay.sdk.m.p0.c.n);
        }
    }

    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1135, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        RelativeLayout relativeLayout = new RelativeLayout(this);
        this.c = relativeLayout;
        relativeLayout.setBackgroundColor(TextColors.f);
        RelativeLayout relativeLayout2 = new RelativeLayout(this);
        this.d = relativeLayout2;
        relativeLayout2.setId(relativeLayout2.hashCode());
        this.d.setFocusable(true);
        this.d.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.d.setGravity(16);
        try {
            this.d.setBackgroundResource(ResourceUtils.c(this, "img_title"));
        } catch (Exception unused) {
        }
        b(false);
        this.c.addView(this.d, new RelativeLayout.LayoutParams(-1, a(76)));
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        layoutParams.addRule(13);
        layoutParams.addRule(3, this.d.hashCode());
        this.c.addView(d(), layoutParams);
    }

    public void b(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1139, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (z) {
            this.d.setVisibility(0);
        } else {
            this.d.setVisibility(8);
        }
    }

    public RelativeLayout.LayoutParams c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1138, new Class[0], RelativeLayout.LayoutParams.class);
        return patchProxyResultProxy.isSupported ? (RelativeLayout.LayoutParams) patchProxyResultProxy.result : new RelativeLayout.LayoutParams(-1, -1);
    }

    public abstract View d();

    public ActionTransfor.DataAction f() {
        return this.l;
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1133, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        requestWindowFeature(1);
        super.onCreate(bundle);
        Logger.d(k, "onCreate");
        a(true);
        this.b = this;
        getWindow().setSoftInputMode(3);
        DisplayMetrics displayMetrics = getApplicationContext().getResources().getDisplayMetrics();
        h = displayMetrics;
        g = displayMetrics.density;
        Intent intent = getIntent();
        this.i = intent;
        if (intent.getExtras() != null) {
            this.j = (MiAppEntry) this.i.getExtras().getParcelable(a);
        }
        g();
        b();
        setContentView(this.c, c());
    }

    @Override // android.app.Activity
    public void onStart() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1140, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        getWindow().setWindowAnimations(0);
        super.onStart();
    }
}
