package com.qk.plugin.qkfx;

import android.R;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.widget.Button;

/* JADX INFO: compiled from: AlertDialog.java */
/* JADX INFO: loaded from: classes2.dex */
class CloseButton extends Button {
    public CloseButton(Context context) {
        super(context);
        setBackgroundDrawable(getMyBackground(60, 60, 26));
    }

    public void init(int width, int height, int size) {
        setBackgroundDrawable(getMyBackground(width, height, size));
    }

    private Drawable getMyBackground(int width, int height, int size) {
        CloseDrawable normalDrawable = new CloseDrawable();
        normalDrawable.init(width, height, size, "#e026adf0");
        CloseDrawable pressedDrawable = new CloseDrawable();
        pressedDrawable.init(width, height, size, "#e01974a1");
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_pressed}, pressedDrawable);
        drawable.addState(new int[]{-16842910}, normalDrawable);
        return drawable;
    }
}
