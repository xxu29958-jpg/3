package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.widget.AbsListView;
import android.widget.TextView;

/* JADX INFO: compiled from: QuickToast.java */
/* JADX INFO: loaded from: classes.dex */
final class y extends TextView {
    private j a;

    public y(Context context) {
        super(context);
        this.a = new j(context);
        int color = Color.parseColor("#545454");
        int iA = this.a.a(4.0f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color);
        gradientDrawable.setCornerRadius(iA);
        setBackgroundDrawable(gradientDrawable);
        setLayoutParams(new AbsListView.LayoutParams(-2, -2));
        setTextColor(Color.parseColor("#F8F8FF"));
        setTextSize(12.0f);
        setPadding(this.a.a(6.0f), this.a.a(6.0f), this.a.a(6.0f), this.a.a(6.0f));
    }

    private Drawable a() {
        int fillColor = Color.parseColor("#545454");
        int roundRadius = this.a.a(4.0f);
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(fillColor);
        drawable.setCornerRadius(roundRadius);
        return drawable;
    }
}
