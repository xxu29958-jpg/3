package com.xiaomi.gamecenter.sdk.ui.mifloat.utils;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewTreeObserver;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class AndroidBug54971Workaround {
    public static ChangeQuickRedirect changeQuickRedirect;
    private View a;
    private int b;
    private int c;
    private a d;

    public interface a {
        void a(int i);

        void b(int i);
    }

    public AndroidBug54971Workaround(View view, a aVar) {
        this.a = view;
        view.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.utils.AndroidBug54971Workaround.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1593, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                AndroidBug54971Workaround androidBug54971Workaround = AndroidBug54971Workaround.this;
                AndroidBug54971Workaround.a(androidBug54971Workaround, AndroidBug54971Workaround.a(androidBug54971Workaround));
                AndroidBug54971Workaround androidBug54971Workaround2 = AndroidBug54971Workaround.this;
                AndroidBug54971Workaround.b(androidBug54971Workaround2, AndroidBug54971Workaround.b(androidBug54971Workaround2));
            }
        });
        this.d = aVar;
    }

    private int a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1587, new Class[0], Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        Rect rect = new Rect();
        this.a.getWindowVisibleDisplayFrame(rect);
        return rect.bottom - rect.top;
    }

    static /* synthetic */ int a(AndroidBug54971Workaround androidBug54971Workaround) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{androidBug54971Workaround}, null, changeQuickRedirect, true, 1589, new Class[]{AndroidBug54971Workaround.class}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : androidBug54971Workaround.a();
    }

    private void a(int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1585, new Class[]{Integer.TYPE}, Void.TYPE).isSupported || i == this.b) {
            return;
        }
        this.b = i;
        a aVar = this.d;
        if (aVar != null) {
            aVar.a(i);
        }
    }

    static /* synthetic */ void a(AndroidBug54971Workaround androidBug54971Workaround, int i) {
        if (PatchProxy.proxy(new Object[]{androidBug54971Workaround, new Integer(i)}, null, changeQuickRedirect, true, 1590, new Class[]{AndroidBug54971Workaround.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        androidBug54971Workaround.a(i);
    }

    private int b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1588, new Class[0], Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        Rect rect = new Rect();
        this.a.getWindowVisibleDisplayFrame(rect);
        return rect.right - rect.left;
    }

    static /* synthetic */ int b(AndroidBug54971Workaround androidBug54971Workaround) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{androidBug54971Workaround}, null, changeQuickRedirect, true, 1591, new Class[]{AndroidBug54971Workaround.class}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : androidBug54971Workaround.b();
    }

    private void b(int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1586, new Class[]{Integer.TYPE}, Void.TYPE).isSupported || i == this.c) {
            return;
        }
        this.c = i;
        a aVar = this.d;
        if (aVar != null) {
            aVar.b(i);
        }
    }

    static /* synthetic */ void b(AndroidBug54971Workaround androidBug54971Workaround, int i) {
        if (PatchProxy.proxy(new Object[]{androidBug54971Workaround, new Integer(i)}, null, changeQuickRedirect, true, 1592, new Class[]{AndroidBug54971Workaround.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        androidBug54971Workaround.b(i);
    }
}
