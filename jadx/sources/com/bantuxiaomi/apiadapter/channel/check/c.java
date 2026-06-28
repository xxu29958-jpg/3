package com.bantuxiaomi.apiadapter.channel.check;

import android.R;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: compiled from: ActionBoxListItem.java */
/* JADX INFO: loaded from: classes.dex */
public final class c extends LinearLayout {
    public static final int a = 1000;
    public static final int b = 1001;
    private Context c;
    private j d;
    private TextView e;
    private TextView f;

    public c(Context context) {
        super(context);
        this.d = new j(context);
        setOrientation(1);
        ViewGroup.LayoutParams params = new AbsListView.LayoutParams(-1, -1);
        setLayoutParams(params);
        int color = Color.parseColor("#EAEAEA");
        int color2 = Color.parseColor("#F2F2F2");
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(color2);
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, gradientDrawable);
        stateListDrawable.addState(new int[]{-16842910}, gradientDrawable2);
        setBackgroundDrawable(stateListDrawable);
        setPadding(this.d.a(6.0f), this.d.a(6.0f), this.d.a(6.0f), this.d.a(6.0f));
        this.c = context;
        this.e = new TextView(this.c);
        this.e.setId(1000);
        AbsListView.LayoutParams layoutParams = new AbsListView.LayoutParams(-1, -2);
        this.e.setLayoutParams(layoutParams);
        this.e.setText("");
        this.e.setTextColor(Color.parseColor("#1E1E1E"));
        this.e.setTextSize(14.0f);
        this.f = new TextView(this.c);
        this.f.setId(1001);
        this.f.setPadding(0, this.d.a(2.0f), 0, 0);
        this.f.setLayoutParams(layoutParams);
        this.f.setText("");
        this.f.setLineSpacing(1.0f, 1.0f);
        this.f.setTextColor(Color.parseColor("#787878"));
        this.f.setTextSize(10.0f);
        addView(this.e);
        addView(this.f);
    }

    private void a() {
        this.e = new TextView(this.c);
        this.e.setId(1000);
        AbsListView.LayoutParams params = new AbsListView.LayoutParams(-1, -2);
        this.e.setLayoutParams(params);
        this.e.setText("");
        this.e.setTextColor(Color.parseColor("#1E1E1E"));
        this.e.setTextSize(14.0f);
        this.f = new TextView(this.c);
        this.f.setId(1001);
        this.f.setPadding(0, this.d.a(2.0f), 0, 0);
        this.f.setLayoutParams(params);
        this.f.setText("");
        this.f.setLineSpacing(1.0f, 1.0f);
        this.f.setTextColor(Color.parseColor("#787878"));
        this.f.setTextSize(10.0f);
        addView(this.e);
        addView(this.f);
    }

    private static Drawable b() {
        int fillColor1 = Color.parseColor("#EAEAEA");
        int fillColor2 = Color.parseColor("#F2F2F2");
        GradientDrawable drawable1 = new GradientDrawable();
        drawable1.setColor(fillColor1);
        GradientDrawable drawable2 = new GradientDrawable();
        drawable2.setColor(fillColor2);
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_pressed}, drawable1);
        drawable.addState(new int[]{-16842910}, drawable2);
        return drawable;
    }
}
