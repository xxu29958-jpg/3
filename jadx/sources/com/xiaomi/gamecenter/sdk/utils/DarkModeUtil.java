package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.util.ArrayMap;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.oauth.jar.R;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class DarkModeUtil {
    private static volatile DarkModeUtil a;
    private static ArrayMap<Integer, DarkModeSingleViewSetting> b;
    public static ChangeQuickRedirect changeQuickRedirect;

    public static class DarkModeSingleViewSetting {
        public static final int a = 0;
        public static final int b = 1;
        public static final int c = 2;
        public static ChangeQuickRedirect changeQuickRedirect = null;
        public static final int d = 3;
        private HashMap<Integer, Integer> e;
        private boolean f;

        public @interface a {
        }

        public DarkModeSingleViewSetting() {
            this.f = true;
        }

        public DarkModeSingleViewSetting(boolean z) {
            this.f = z;
        }

        private void a(View view) {
            if (!PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1775, new Class[]{View.class}, Void.TYPE).isSupported && this.f) {
                for (Map.Entry<Integer, Integer> entry : this.e.entrySet()) {
                    int iIntValue = entry.getKey().intValue();
                    if (iIntValue == 0) {
                        a(view, entry.getValue().intValue());
                    } else if (iIntValue != 2) {
                        if (iIntValue == 3) {
                            view.setAlpha(entry.getValue().intValue() / 100.0f);
                        }
                    } else if (view instanceof TextView) {
                        ((TextView) view).setTextColor(entry.getValue().intValue());
                    }
                }
            }
        }

        private void a(View view, int i) {
            if (PatchProxy.proxy(new Object[]{view, new Integer(i)}, this, changeQuickRedirect, false, 1776, new Class[]{View.class, Integer.TYPE}, Void.TYPE).isSupported) {
                return;
            }
            if (view.getBackground() instanceof ColorDrawable) {
                view.setBackgroundColor(i);
                return;
            }
            if (!(view.getBackground() instanceof GradientDrawable) || Build.VERSION.SDK_INT < 24) {
                return;
            }
            GradientDrawable gradientDrawable = (GradientDrawable) view.getBackground();
            if (gradientDrawable.getColor() != null) {
                gradientDrawable.setColor(i);
            }
            view.setBackground(gradientDrawable);
        }

        static /* synthetic */ void a(DarkModeSingleViewSetting darkModeSingleViewSetting, View view) {
            if (PatchProxy.proxy(new Object[]{darkModeSingleViewSetting, view}, null, changeQuickRedirect, true, 1777, new Class[]{DarkModeSingleViewSetting.class, View.class}, Void.TYPE).isSupported) {
                return;
            }
            darkModeSingleViewSetting.a(view);
        }

        public DarkModeSingleViewSetting a(int i, int i2) {
            Object[] objArr = {new Integer(i), new Integer(i2)};
            ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
            Class cls = Integer.TYPE;
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 1774, new Class[]{cls, cls}, DarkModeSingleViewSetting.class);
            if (patchProxyResultProxy.isSupported) {
                return (DarkModeSingleViewSetting) patchProxyResultProxy.result;
            }
            if (this.e == null) {
                this.e = new HashMap<>();
            }
            if (i == 3 && (i2 < 0 || i2 > 100)) {
                return null;
            }
            this.e.put(Integer.valueOf(i), Integer.valueOf(i2));
            return this;
        }

        public void a(boolean z) {
            this.f = z;
        }
    }

    private DarkModeUtil() {
    }

    private double a(double d) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Double(d)}, this, changeQuickRedirect, false, 1772, new Class[]{Double.TYPE}, Double.TYPE);
        return patchProxyResultProxy.isSupported ? ((Double) patchProxyResultProxy.result).doubleValue() : Math.pow(125050.0d - Math.pow(d + 195.0d, 2.0d), 0.5d) - 195.0d;
    }

    private int a(int i, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1771, new Class[]{Integer.TYPE, Boolean.TYPE}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        int iA = a(i);
        double[] dArrB = b(d(new double[]{b(r5), c(r5), d(r5)}));
        double dA = a(dArrB[0]);
        if (z) {
            dArrB[0] = Math.max(dA, dArrB[0]);
        } else {
            dArrB[0] = Math.min(dA, dArrB[0]);
        }
        int[] iArrC = c(a(dArrB));
        return Color.argb(iA, iArrC[0], iArrC[1], iArrC[2]);
    }

    private int a(long j) {
        return (int) ((j & (-16777216)) >>> 24);
    }

    private static long a(int i) {
        return ((long) i) & 4294967295L;
    }

    public static DarkModeUtil a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1763, new Class[0], DarkModeUtil.class);
        if (patchProxyResultProxy.isSupported) {
            return (DarkModeUtil) patchProxyResultProxy.result;
        }
        if (a == null) {
            synchronized (DarkModeUtil.class) {
                if (a == null) {
                    a = new DarkModeUtil();
                }
            }
        }
        return a;
    }

    private void a(View view) {
        int i = 0;
        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1766, new Class[]{View.class}, Void.TYPE).isSupported) {
            return;
        }
        Object tag = view.getTag(R.string.darkModeSetting);
        if (tag instanceof DarkModeSingleViewSetting) {
            DarkModeSingleViewSetting darkModeSingleViewSetting = (DarkModeSingleViewSetting) tag;
            DarkModeSingleViewSetting.a(darkModeSingleViewSetting, view);
            if (!(view instanceof ViewGroup) || !darkModeSingleViewSetting.f) {
                return;
            }
        } else {
            if (view instanceof ImageView) {
                return;
            }
            if (view.getBackground() instanceof ColorDrawable) {
                view.setBackgroundColor(a(((ColorDrawable) view.getBackground()).getColor(), false));
            } else if ((view.getBackground() instanceof GradientDrawable) && Build.VERSION.SDK_INT >= 24) {
                GradientDrawable gradientDrawable = (GradientDrawable) view.getBackground();
                ColorStateList color = gradientDrawable.getColor();
                if (color != null) {
                    gradientDrawable.setColor(a(color.getDefaultColor(), false));
                }
                int[] colors = gradientDrawable.getColors();
                if (colors != null) {
                    for (int i2 = 0; i2 < colors.length; i2++) {
                        colors[i2] = a(colors[i2], false);
                    }
                    gradientDrawable.setColors(colors);
                }
                view.setBackground(gradientDrawable);
            }
            if (!(view instanceof ViewGroup)) {
                if (view instanceof TextView) {
                    TextView textView = (TextView) view;
                    textView.setTextColor(a(textView.getCurrentTextColor(), true));
                    return;
                }
                return;
            }
        }
        while (true) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (i >= viewGroup.getChildCount()) {
                return;
            }
            a(viewGroup.getChildAt(i));
            i++;
        }
    }

    public static boolean a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1773, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : (context.getApplicationContext().getResources().getConfiguration().uiMode & 48) == 32;
    }

    private double[] a(double[] dArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{dArr}, this, changeQuickRedirect, false, 1767, new Class[]{double[].class}, double[].class);
        if (patchProxyResultProxy.isSupported) {
            return (double[]) patchProxyResultProxy.result;
        }
        double[] dArr2 = new double[3];
        double d = dArr[0];
        double d2 = (16.0d + d) / 116.0d;
        double d3 = (dArr[1] / 500.0d) + d2;
        double d4 = d2 - (dArr[2] / 200.0d);
        if (d3 > 0.2069d) {
            dArr2[0] = Math.pow(d3, 3.0d) * 95.04d;
        } else {
            dArr2[0] = (d3 - 0.1379d) * 95.04d * 0.1284d;
        }
        if (d2 > 0.2069d || d > 8.0d) {
            dArr2[1] = 100.0d * Math.pow(d2, 3.0d);
        } else {
            dArr2[1] = (d2 - 0.1379d) * 100.0d * 0.1284d;
        }
        if (d4 > 0.2069d) {
            dArr2[2] = Math.pow(d4, 3.0d) * 108.89d;
            return dArr2;
        }
        dArr2[2] = (d4 - 0.1379d) * 108.89d * 0.1284d;
        return dArr2;
    }

    private int b(long j) {
        return (int) ((j & 16711680) >> 16);
    }

    private double[] b(double[] dArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{dArr}, this, changeQuickRedirect, false, 1768, new Class[]{double[].class}, double[].class);
        if (patchProxyResultProxy.isSupported) {
            return (double[]) patchProxyResultProxy.result;
        }
        double d = dArr[0] / 95.04d;
        double d2 = dArr[1] / 100.0d;
        double d3 = dArr[2] / 108.89d;
        double dPow = d > 0.008856d ? Math.pow(d, 0.333333d) : (d * 7.787d) + 0.137931d;
        double dPow2 = d2 > 0.008856d ? Math.pow(d2, 0.333333d) : (d2 * 7.787d) + 0.137931d;
        return new double[]{Math.min(Math.max((116.0d * dPow2) - 16.0d, 0.0d), 100.0d), Math.min(Math.max((dPow - dPow2) * 500.0d, -128.0d), 127.0d), Math.min(Math.max((dPow2 - (d3 > 0.008856d ? Math.pow(d3, 0.333333d) : (d3 * 7.787d) + 0.137931d)) * 200.0d, -128.0d), 127.0d)};
    }

    private int c(long j) {
        return (int) ((j & 65280) >> 8);
    }

    private int[] c(double[] dArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{dArr}, this, changeQuickRedirect, false, 1769, new Class[]{double[].class}, int[].class);
        if (patchProxyResultProxy.isSupported) {
            return (int[]) patchProxyResultProxy.result;
        }
        double d = dArr[0];
        double d2 = dArr[1];
        double d3 = dArr[2];
        double d4 = ((0.032406d * d) - (0.015371d * d2)) - (0.0049895d * d3);
        double d5 = ((-0.0096891d) * d) + (0.018757d * d2) + (4.1914E-4d * d3);
        double d6 = ((d * 5.5708E-4d) - (d2 * 0.0020401d)) + (d3 * 0.01057d);
        return new int[]{(int) Math.min(Math.max(Math.min(255.0d, (d4 <= 0.00313d ? d4 * 12.92d : (Math.exp(Math.log(d4) / 2.4d) * 1.055d) - 0.055d) * 255.0d) + 0.5d, 0.0d), 255.0d), (int) Math.min(Math.max(Math.min(255.0d, (d5 <= 0.00313d ? d5 * 12.92d : (Math.exp(Math.log(d5) / 2.4d) * 1.055d) - 0.055d) * 255.0d) + 0.5d, 0.0d), 255.0d), (int) Math.min(Math.max(Math.min(255.0d, (d6 <= 0.00313d ? d6 * 12.92d : (Math.exp(Math.log(d6) / 2.4d) * 1.055d) - 0.055d) * 255.0d) + 0.5d, 0.0d), 255.0d)};
    }

    private int d(long j) {
        return (int) (j & 255);
    }

    private double[] d(double[] dArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{dArr}, this, changeQuickRedirect, false, 1770, new Class[]{double[].class}, double[].class);
        if (patchProxyResultProxy.isSupported) {
            return (double[]) patchProxyResultProxy.result;
        }
        double d = dArr[0] / 255.0d;
        double d2 = dArr[1] / 255.0d;
        double d3 = dArr[2] / 255.0d;
        double dPow = d <= 0.04045d ? d / 12.92d : Math.pow((d + 0.055d) / 1.055d, 2.4d);
        double dPow2 = d2 <= 0.04045d ? d2 / 12.92d : Math.pow((d2 + 0.055d) / 1.055d, 2.4d);
        double dPow3 = d3 <= 0.04045d ? d3 / 12.92d : Math.pow((d3 + 0.055d) / 1.055d, 2.4d);
        return new double[]{(41.24d * dPow) + (35.76d * dPow2) + (18.05d * dPow3), (21.26d * dPow) + (71.52d * dPow2) + (7.2d * dPow3), (dPow * 1.93d) + (dPow2 * 11.92d) + (dPow3 * 95.05d)};
    }

    public void a(Context context, View view) {
        if (!PatchProxy.proxy(new Object[]{context, view}, this, changeQuickRedirect, false, 1764, new Class[]{Context.class, View.class}, Void.TYPE).isSupported && (context.getApplicationContext().getResources().getConfiguration().uiMode & 48) == 32) {
            ArrayMap<Integer, DarkModeSingleViewSetting> arrayMap = b;
            if (arrayMap != null) {
                arrayMap.clear();
                b = null;
            }
            a(view);
        }
    }

    public void a(Context context, View view, ArrayMap<Integer, DarkModeSingleViewSetting> arrayMap) {
        if (!PatchProxy.proxy(new Object[]{context, view, arrayMap}, this, changeQuickRedirect, false, 1765, new Class[]{Context.class, View.class, ArrayMap.class}, Void.TYPE).isSupported && (context.getApplicationContext().getResources().getConfiguration().uiMode & 48) == 32) {
            ArrayMap<Integer, DarkModeSingleViewSetting> arrayMap2 = b;
            if (arrayMap2 != null) {
                arrayMap2.clear();
                b = null;
            }
            b = arrayMap;
            a(view);
        }
    }
}
