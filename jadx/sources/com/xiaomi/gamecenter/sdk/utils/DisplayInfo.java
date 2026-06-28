package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class DisplayInfo {
    public static final float a = Resources.getSystem().getDisplayMetrics().density;
    private static int b;
    public static ChangeQuickRedirect changeQuickRedirect;

    public static int a(int i) {
        return (int) ((i - 0.5f) / a);
    }

    public static String a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1780, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        float fE = e(context);
        float fD = d(context);
        return ((float) Math.sqrt((double) ((fE * fE) + (fD * fD)))) < 4.5f ? "mobile" : "pad";
    }

    public static void a(View view, int i) {
        if (PatchProxy.proxy(new Object[]{view, new Integer(i)}, null, changeQuickRedirect, true, 1786, new Class[]{View.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        try {
            view.getClass().getMethod("setLayerType", Integer.TYPE, Paint.class).invoke(view, Integer.valueOf(i), null);
        } catch (Exception unused) {
        }
    }

    public static void a(Window window) {
        if (PatchProxy.proxy(new Object[]{window}, null, changeQuickRedirect, true, 1787, new Class[]{Window.class}, Void.TYPE).isSupported) {
            return;
        }
        window.addFlags(16777216);
    }

    public static void a(Window window, float f) {
        if (PatchProxy.proxy(new Object[]{window, new Float(f)}, null, changeQuickRedirect, true, 1788, new Class[]{Window.class, Float.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.screenBrightness = f;
        if (attributes.screenBrightness <= 0.03f && attributes.screenBrightness != -1.0f) {
            attributes.screenBrightness = 0.03f;
        }
        window.setAttributes(attributes);
    }

    public static boolean a(Canvas canvas) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{canvas}, null, changeQuickRedirect, true, 1782, new Class[]{Canvas.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            return ((Boolean) Canvas.class.getDeclaredMethod("isHardwareAccelerated", null).invoke(canvas, null)).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    public static Display b(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1781, new Class[]{Context.class}, Display.class);
        return patchProxyResultProxy.isSupported ? (Display) patchProxyResultProxy.result : ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
    }

    public static int c(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1783, new Class[]{Context.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (b == 0) {
            b = a(((WindowManager) context.getSystemService("window")).getDefaultDisplay().getHeight());
        }
        return b;
    }

    public static float d(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1784, new Class[]{Context.class}, Float.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Float) patchProxyResultProxy.result).floatValue();
        }
        b(context).getMetrics(new DisplayMetrics());
        return r8.getHeight() / r0.densityDpi;
    }

    public static float e(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1785, new Class[]{Context.class}, Float.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Float) patchProxyResultProxy.result).floatValue();
        }
        b(context).getMetrics(new DisplayMetrics());
        return r8.getWidth() / r0.densityDpi;
    }
}
