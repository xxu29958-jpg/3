package com.bantuxiaomi.apiadapter.channel.check;

import android.R;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.widget.Button;

/* JADX INFO: compiled from: CloseButton.java */
/* JADX INFO: loaded from: classes.dex */
public final class l extends Button {
    public l(Context context) {
        super(context);
        setBackgroundDrawable(b(60, 60, 26));
    }

    public final void a(int width, int height, int size) {
        setBackgroundDrawable(b(width, height, size));
    }

    private static Drawable b(int width, int height, int size) {
        m normalDrawable = new m();
        normalDrawable.a(width, height, size, "#FFFFFF");
        m pressedDrawable = new m();
        pressedDrawable.a(width, height, size, "#FFFFFF");
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_pressed}, pressedDrawable);
        drawable.addState(new int[]{-16842910}, normalDrawable);
        return drawable;
    }
}
