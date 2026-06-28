package com.xiaomi.gamecenter.sdk.ui;

import android.content.Context;
import android.graphics.LightingColorFilter;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Button;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class MiButton extends Button {
    private static final LightingColorFilter a = new LightingColorFilter(-1, 255);
    public static ChangeQuickRedirect changeQuickRedirect;

    public MiButton(Context context) {
        super(context);
        b();
    }

    public MiButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        b();
    }

    public MiButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        b();
    }

    public MiButton(Context context, View.OnClickListener onClickListener) {
        super(context);
        setClickable(true);
        setEnabled(true);
        setId(hashCode());
        setTextSize(16.0f);
        setTextColor(-16777216);
        setText("");
        setBackgroundDrawable(MiSelector.a(context.getResources().getDrawable(ResourceUtils.c(context, "mio_btn_bg")), context.getResources().getDrawable(ResourceUtils.c(context, "mio_btn_bg_click"))));
        setOnClickListener(onClickListener);
    }

    private void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1184, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        setOnTouchListener(new View.OnTouchListener() { // from class: com.xiaomi.gamecenter.sdk.ui.MiButton.1
            public static ChangeQuickRedirect changeQuickRedirect;

            /* JADX WARN: Code restructure failed: missing block: B:12:0x004d, code lost:
            
                if (r0.contains((int) r12.getX(), (int) r12.getY()) == false) goto L13;
             */
            @Override // android.view.View.OnTouchListener
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public boolean onTouch(android.view.View r11, android.view.MotionEvent r12) {
                /*
                    r10 = this;
                    r0 = 2
                    java.lang.Object[] r1 = new java.lang.Object[r0]
                    r8 = 0
                    r1[r8] = r11
                    r9 = 1
                    r1[r9] = r12
                    com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r3 = com.xiaomi.gamecenter.sdk.ui.MiButton.AnonymousClass1.changeQuickRedirect
                    java.lang.Class[] r6 = new java.lang.Class[r0]
                    java.lang.Class<android.view.View> r2 = android.view.View.class
                    r6[r8] = r2
                    java.lang.Class<android.view.MotionEvent> r2 = android.view.MotionEvent.class
                    r6[r9] = r2
                    java.lang.Class r7 = java.lang.Boolean.TYPE
                    r4 = 0
                    r5 = 1186(0x4a2, float:1.662E-42)
                    r2 = r10
                    com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r1 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r1, r2, r3, r4, r5, r6, r7)
                    boolean r3 = r1.isSupported
                    if (r3 == 0) goto L2c
                    java.lang.Object r11 = r1.result
                    java.lang.Boolean r11 = (java.lang.Boolean) r11
                    boolean r11 = r11.booleanValue()
                    return r11
                L2c:
                    int r1 = r12.getActionMasked()
                    if (r1 == 0) goto L59
                    if (r1 == r9) goto L4f
                    if (r1 == r0) goto L37
                    goto L6f
                L37:
                    android.graphics.Rect r0 = new android.graphics.Rect
                    r0.<init>()
                    r11.getDrawingRect(r0)
                    float r11 = r12.getX()
                    int r11 = (int) r11
                    float r12 = r12.getY()
                    int r12 = (int) r12
                    boolean r11 = r0.contains(r11, r12)
                    if (r11 != 0) goto L6f
                L4f:
                    com.xiaomi.gamecenter.sdk.ui.MiButton r11 = com.xiaomi.gamecenter.sdk.ui.MiButton.this
                    android.graphics.drawable.Drawable r11 = r11.getBackground()
                    r11.clearColorFilter()
                    goto L66
                L59:
                    com.xiaomi.gamecenter.sdk.ui.MiButton r11 = com.xiaomi.gamecenter.sdk.ui.MiButton.this
                    android.graphics.drawable.Drawable r11 = r11.getBackground()
                    android.graphics.LightingColorFilter r12 = com.xiaomi.gamecenter.sdk.ui.MiButton.a()
                    r11.setColorFilter(r12)
                L66:
                    com.xiaomi.gamecenter.sdk.ui.MiButton r11 = com.xiaomi.gamecenter.sdk.ui.MiButton.this
                    android.graphics.drawable.Drawable r11 = r11.getBackground()
                    r11.invalidateSelf()
                L6f:
                    return r8
                */
                throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.ui.MiButton.AnonymousClass1.onTouch(android.view.View, android.view.MotionEvent):boolean");
            }
        });
    }

    public void setMiText(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1185, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        setText(str);
    }
}
