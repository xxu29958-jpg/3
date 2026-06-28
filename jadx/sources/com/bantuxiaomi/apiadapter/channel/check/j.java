package com.bantuxiaomi.apiadapter.channel.check;

import android.R;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.widget.LinearLayout;

/* JADX INFO: compiled from: CheckUtils.java */
/* JADX INFO: loaded from: classes.dex */
public final class j {
    private Context a;

    public j(Context context) {
        this.a = context;
    }

    public final int a(float dpValue) {
        if (dpValue <= 0.0f) {
            return (int) dpValue;
        }
        float scale = this.a.getResources().getDisplayMetrics().density;
        return (int) ((dpValue * scale) + 0.5f);
    }

    public final LinearLayout.LayoutParams a(int width, int height) {
        return a(width, height, 0, 0, 0, 0);
    }

    public final LinearLayout.LayoutParams b(int width, int height) {
        return b(width, height, 0, 0, 0, 0);
    }

    public final LinearLayout.LayoutParams a(int width, int height, int left, int top, int right, int bottom) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(a(width), a(height));
        params.setMargins(a(left), a(top), a(right), a(bottom));
        params.gravity = 17;
        return params;
    }

    public final LinearLayout.LayoutParams b(int width, int height, int left, int top, int right, int bottom) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(width, height);
        params.setMargins(a(left), a(top), a(right), a(bottom));
        params.gravity = 17;
        return params;
    }

    public final void a(String value) {
        SharedPreferences.Editor editor = this.a.getSharedPreferences("userInfo", 0).edit();
        editor.putString("userName", value);
        editor.commit();
    }

    public final String a() {
        return this.a.getSharedPreferences("userInfo", 0).getString("userName", "");
    }

    public final void b() {
        SharedPreferences.Editor editor = this.a.getSharedPreferences("userInfo", 0).edit();
        editor.putBoolean("isFirstShowLoginAlert", false);
        editor.commit();
    }

    public final boolean c() {
        return this.a.getSharedPreferences("userInfo", 0).getBoolean("isFirstShowLoginAlert", true);
    }

    public final void d() {
        SharedPreferences.Editor editor = this.a.getSharedPreferences("userInfo", 0).edit();
        editor.putBoolean("isFirstShowPayAlert", false);
        editor.commit();
    }

    public final boolean e() {
        return this.a.getSharedPreferences("userInfo", 0).getBoolean("isFirstShowPayAlert", true);
    }

    public final Drawable f() {
        int strokeWidth = a(0.6f);
        int roundRadius = a(5.0f);
        int strokeColor = Color.parseColor("#D4D4D4");
        int fillColor = Color.parseColor("#FFFFFF");
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(fillColor);
        drawable.setCornerRadius(roundRadius);
        drawable.setStroke(strokeWidth, strokeColor);
        return drawable;
    }

    public final Drawable g() {
        int roundRadius = a(3.0f);
        int pressedColor = Color.parseColor("#0d9be1");
        int nomarlColor = Color.parseColor("#26adf0");
        GradientDrawable pressDrawable = new GradientDrawable();
        pressDrawable.setColor(pressedColor);
        pressDrawable.setCornerRadius(roundRadius);
        GradientDrawable nomarlDrawable = new GradientDrawable();
        nomarlDrawable.setColor(nomarlColor);
        nomarlDrawable.setCornerRadius(roundRadius);
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_pressed}, pressDrawable);
        drawable.addState(new int[]{-16842910}, nomarlDrawable);
        return drawable;
    }

    public final Drawable h() {
        int roundRadius = a(3.0f);
        int pressedColor = Color.parseColor("#969696");
        int nomarlColor = Color.parseColor("#CCCCCC");
        GradientDrawable pressDrawable = new GradientDrawable();
        pressDrawable.setColor(pressedColor);
        pressDrawable.setCornerRadius(roundRadius);
        GradientDrawable nomarlDrawable = new GradientDrawable();
        nomarlDrawable.setColor(nomarlColor);
        nomarlDrawable.setCornerRadius(roundRadius);
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_pressed}, pressDrawable);
        drawable.addState(new int[]{-16842910}, nomarlDrawable);
        return drawable;
    }

    public final Drawable i() {
        int strokeWidth = a(0.5f);
        int roundRadius = a(3.0f);
        int focusedStrokeColor = Color.parseColor("#969696");
        int normalStrokeColor = Color.parseColor("#CCCCCC");
        int normalColor = Color.parseColor("#FFFFFF");
        GradientDrawable focusedDrawable = new GradientDrawable();
        focusedDrawable.setColor(normalColor);
        focusedDrawable.setCornerRadius(roundRadius);
        focusedDrawable.setStroke(strokeWidth, focusedStrokeColor);
        GradientDrawable normalDrawable = new GradientDrawable();
        normalDrawable.setColor(normalColor);
        normalDrawable.setCornerRadius(roundRadius);
        normalDrawable.setStroke(strokeWidth, normalStrokeColor);
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_focused}, focusedDrawable);
        drawable.addState(new int[]{-16842908}, normalDrawable);
        return drawable;
    }
}
