package com.xiaomi.gamecenter.sdk.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.widget.RelativeLayout;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public abstract class MiLayout extends RelativeLayout {
    public static ChangeQuickRedirect changeQuickRedirect;
    protected static int d;
    protected static int e;
    public static float f;
    public static DisplayMetrics g;
    public Context a;
    protected RelativeLayout b;
    protected RelativeLayout c;
    public MiAppInfo h;
    private Intent i;
    private ActionTransfor.DataAction j;

    public MiLayout(Context context, Intent intent) {
        Bundle bundle;
        super(context);
        ((MiActivity) context).getWindow().setSoftInputMode(3);
        DisplayMetrics displayMetrics = context.getApplicationContext().getResources().getDisplayMetrics();
        g = displayMetrics;
        f = displayMetrics.density;
        this.i = intent;
        if (intent.getExtras() != null && (bundle = intent.getExtras().getBundle("action_bundle")) != null) {
            this.j = (ActionTransfor.DataAction) bundle.getParcelable("action_request");
        }
        this.h = MiCommplatform.getInstance().getMiAppInfo();
        c(context);
    }

    private static int a(float f2, float f3) {
        return (int) ((f2 / f3) + (d > 480 ? 3.0f : 0.5f));
    }

    public static int a(int i) {
        return (int) (f * ((float) (((double) i) / 1.5d)));
    }

    public static void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1198, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Activity activity = (Activity) context;
        activity.finish();
        activity.overridePendingTransition(0, 0);
    }

    public static void a(Context context, int i) {
        if (PatchProxy.proxy(new Object[]{context, new Integer(i)}, null, changeQuickRedirect, true, 1199, new Class[]{Context.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        ((Activity) context).setResult(i);
    }

    public static void a(Context context, int i, Intent intent) {
        if (PatchProxy.proxy(new Object[]{context, new Integer(i), intent}, null, changeQuickRedirect, true, 1200, new Class[]{Context.class, Integer.TYPE, Intent.class}, Void.TYPE).isSupported) {
            return;
        }
        ((Activity) context).setResult(i, intent);
    }

    public static void a(Context context, Intent intent, int i) {
        if (PatchProxy.proxy(new Object[]{context, intent, new Integer(i)}, null, changeQuickRedirect, true, 1197, new Class[]{Context.class, Intent.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        ((Activity) context).startActivityForResult(intent, i);
    }

    public static void a(Context context, Intent intent, String str) {
        if (PatchProxy.proxy(new Object[]{context, intent, str}, null, changeQuickRedirect, true, 1195, new Class[]{Context.class, Intent.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        intent.putExtra("classKey", str);
        intent.addFlags(268435456);
        context.startActivity(intent);
    }

    public static void a(Context context, String str) {
        if (PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 1193, new Class[]{Context.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(context, (Class<?>) MiActivity.class);
        intent.putExtra("classKey", str);
        intent.addFlags(268435456);
        context.startActivity(intent);
    }

    public static void a(Context context, String str, int i) {
        if (PatchProxy.proxy(new Object[]{context, str, new Integer(i)}, null, changeQuickRedirect, true, 1196, new Class[]{Context.class, String.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(context, (Class<?>) MiActivity.class);
        intent.putExtra("classKey", str);
        ((Activity) context).startActivityForResult(intent, i);
    }

    public static int b(int i) {
        float f2 = f;
        return (int) (f2 * (f2 >= 2.0f ? i / 2 : (float) ((((double) i) / 1.5d) / 1.5d)));
    }

    private void b(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1188, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        MiActivity miActivity = (MiActivity) context;
        d = miActivity.getWindowManager().getDefaultDisplay().getWidth();
        e = miActivity.getWindowManager().getDefaultDisplay().getHeight();
    }

    public static void b(Context context, String str) {
        if (PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 1194, new Class[]{Context.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(context, (Class<?>) MiActivity.class);
        intent.putExtra("classKey", str);
        intent.putExtra("isDialog", true);
        intent.addFlags(268435456);
        context.startActivity(intent);
    }

    public static int c(int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, null, changeQuickRedirect, true, 1192, new Class[]{Integer.TYPE}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : a(TypedValue.applyDimension(0, i, g), g.scaledDensity);
    }

    private void c(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1189, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        setId(hashCode());
        this.a = context;
        b(context);
        d(context);
    }

    private void d(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1190, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        RelativeLayout relativeLayout = new RelativeLayout(context);
        this.b = relativeLayout;
        relativeLayout.setBackgroundColor(TextColors.f);
        addView(this.b, b());
        RelativeLayout relativeLayout2 = new RelativeLayout(context);
        this.c = relativeLayout2;
        relativeLayout2.setId(relativeLayout2.hashCode());
        this.c.setFocusable(true);
        this.c.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.c.setGravity(16);
        this.c.setBackgroundDrawable(context.getResources().getDrawable(ResourceUtils.c(context, "mio_img_title")));
        c();
        this.b.addView(this.c, new RelativeLayout.LayoutParams(-1, a(76)));
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        layoutParams.addRule(13);
        layoutParams.addRule(3, this.c.hashCode());
        this.b.addView(d(), layoutParams);
    }

    public static int getScreenHeight() {
        return e;
    }

    public static int getScreenWidth() {
        return d;
    }

    public static float getdensity() {
        return f;
    }

    public abstract void a(int i, int i2, Intent intent);

    public abstract void a(Configuration configuration);

    public void a(ActionTransfor.ActionResult actionResult, int i) {
        ActionTransfor.DataAction dataAction;
        if (PatchProxy.proxy(new Object[]{actionResult, new Integer(i)}, this, changeQuickRedirect, false, 1187, new Class[]{ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported || (dataAction = this.j) == null) {
            return;
        }
        dataAction.b = actionResult;
        this.j.d = i;
        ActionTransferUtils.a(this.j);
    }

    public boolean a() {
        return true;
    }

    public RelativeLayout.LayoutParams b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1191, new Class[0], RelativeLayout.LayoutParams.class);
        return patchProxyResultProxy.isSupported ? (RelativeLayout.LayoutParams) patchProxyResultProxy.result : new RelativeLayout.LayoutParams(-1, -1);
    }

    public abstract void c();

    public abstract View d();

    public abstract void e();

    public abstract void f();

    public ActionTransfor.DataAction getDataAction() {
        return this.j;
    }

    public Intent getIntent() {
        return this.i;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public abstract boolean onKeyDown(int i, KeyEvent keyEvent);
}
