package com.bantuxiaomi.apiadapter.channel.check;

import android.R;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;

/* JADX INFO: compiled from: BaseLinearLayout.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class e extends LinearLayout {
    public static final int close_btn = 10004;
    public static final int left_btn = 10002;
    public static final int right_btn = 10003;
    private j checkUtils;
    public l closeButton;
    public TextView contentTextView;
    private Context context;
    public Button leftButton;
    public ImageView line;
    public Button rightButton;
    public TextView titleTextView;

    public e(Context context) {
        super(context);
        this.context = context;
        this.checkUtils = new j(context);
        setOrientation(1);
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setBackgroundDrawable(a("#fafafa", true));
    }

    public RelativeLayout getTitle(String name) {
        RelativeLayout layout = new RelativeLayout(this.context);
        layout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        layout.setBackgroundDrawable(a("#FFFFFF", false));
        this.titleTextView = new TextView(this.context);
        RelativeLayout.LayoutParams params1 = new RelativeLayout.LayoutParams(-1, 140);
        params1.addRule(13);
        this.titleTextView.setLayoutParams(params1);
        this.titleTextView.setGravity(17);
        this.titleTextView.setTextColor(Color.parseColor("#000000"));
        this.titleTextView.setTextSize(18.0f);
        this.titleTextView.setText(name);
        RelativeLayout.LayoutParams params2 = new RelativeLayout.LayoutParams(this.checkUtils.a(20.0f), this.checkUtils.a(20.0f));
        params2.addRule(11);
        params2.addRule(15);
        params2.rightMargin = this.checkUtils.a(15.0f);
        this.closeButton = new l(this.context);
        this.closeButton.a(this.checkUtils.a(20.0f), this.checkUtils.a(20.0f), this.checkUtils.a(10.0f));
        this.closeButton.setLayoutParams(params2);
        this.closeButton.setId(10004);
        layout.addView(this.titleTextView);
        layout.addView(this.closeButton);
        return layout;
    }

    public TextView getContent(String content) {
        this.contentTextView = new TextView(this.context);
        this.contentTextView.setLayoutParams(this.checkUtils.a(-1, -2, 20, 0, 20, 0));
        this.contentTextView.setTextColor(Color.parseColor("#757575"));
        this.contentTextView.setTextSize(12.0f);
        this.contentTextView.setText(content);
        return this.contentTextView;
    }

    public LinearLayout.LayoutParams getMyLayoutParams() {
        return this.checkUtils.a(-1, -2);
    }

    public Button getCloseButton() {
        return this.closeButton;
    }

    private Drawable a(String color, boolean isFull) {
        int roundRadius = this.checkUtils.a(5.0f);
        int fillColor = Color.parseColor(color);
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(fillColor);
        drawable.setCornerRadius(roundRadius);
        if (isFull) {
            drawable.setCornerRadius(roundRadius);
        } else {
            float[] a = {roundRadius, roundRadius, roundRadius, roundRadius, 0.0f, 0.0f, 0.0f, 0.0f};
            drawable.setCornerRadii(a);
        }
        return drawable;
    }

    public ImageView getPartingLine() {
        ImageView line = new ImageView(this.context);
        line.setLayoutParams(this.checkUtils.a(-1, 1, 0, 12, 0, 0));
        line.setBackgroundColor(Color.parseColor("#C2C2C2"));
        return line;
    }

    public LinearLayout getLeftRightButton(String leftName, String rightName) {
        LinearLayout buttonLayout = new LinearLayout(this.context);
        buttonLayout.setLayoutParams(this.checkUtils.a(-1, -2));
        buttonLayout.setOrientation(0);
        this.leftButton = new Button(this.context);
        this.leftButton.setId(10002);
        LinearLayout.LayoutParams params = this.checkUtils.a(-1, 36);
        params.weight = 1.0f;
        this.leftButton.setLayoutParams(params);
        this.leftButton.setText(leftName);
        this.leftButton.setTextColor(Color.parseColor("#636363"));
        this.leftButton.setTextSize(12.0f);
        this.leftButton.setBackgroundColor(Color.parseColor("#00ffffff"));
        this.leftButton.setBackgroundDrawable(a(false));
        buttonLayout.addView(this.leftButton);
        this.line = new ImageView(this.context);
        this.line.setLayoutParams(this.checkUtils.a(1, -1, 0, 0, 0, 0));
        this.line.setBackgroundColor(Color.parseColor("#C2C2C2"));
        buttonLayout.addView(this.line);
        this.rightButton = new Button(this.context);
        this.rightButton.setId(10003);
        LinearLayout.LayoutParams params2 = this.checkUtils.a(-1, 36);
        params2.weight = 1.0f;
        this.rightButton.setLayoutParams(params2);
        this.rightButton.setText(rightName);
        this.rightButton.setTextColor(Color.parseColor("#fe679a"));
        this.rightButton.setTextSize(12.0f);
        this.rightButton.setBackgroundDrawable(a(true));
        buttonLayout.addView(this.rightButton);
        return buttonLayout;
    }

    public Button getLeftButton() {
        return this.leftButton;
    }

    public Button getRightButton() {
        return this.rightButton;
    }

    public ImageView getLine() {
        return this.line;
    }

    private Drawable a(boolean isRight) {
        int roundRadius = this.checkUtils.a(5.0f);
        int fillColor1 = Color.parseColor("#00ffffff");
        int fillColor2 = Color.parseColor("#EBEBEB");
        GradientDrawable drawable1 = new GradientDrawable();
        drawable1.setColor(fillColor1);
        GradientDrawable drawable2 = new GradientDrawable();
        drawable2.setColor(fillColor2);
        if (isRight) {
            float[] a = {0.0f, 0.0f, 0.0f, 0.0f, roundRadius, roundRadius, 0.0f, 0.0f};
            drawable2.setCornerRadii(a);
        } else {
            float[] a2 = {0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, roundRadius, roundRadius};
            drawable2.setCornerRadii(a2);
        }
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_pressed}, drawable2);
        drawable.addState(new int[]{-16842910}, drawable1);
        return drawable;
    }
}
