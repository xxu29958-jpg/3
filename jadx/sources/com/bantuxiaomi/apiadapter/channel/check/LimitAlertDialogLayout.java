package com.bantuxiaomi.apiadapter.channel.check;

import android.R;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.text.method.ScrollingMovementMethod;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import cz.msebera.android.httpclient.HttpStatus;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LimitAlertDialogLayout extends e {
    private LinearLayout bottomButton;
    private j checkUtils;
    private TextView content;
    private Button exitButton;

    public LimitAlertDialogLayout(Context context) {
        super(context);
        this.checkUtils = new j(context);
        addView(getTitle("提示"));
        this.content = getContent("");
        this.content.setLineSpacing(1.0f, 1.0f);
        this.content.setScrollBarStyle(1);
        this.content.setTextSize(14.0f);
        this.content.setTextColor(Color.parseColor("#747474"));
        this.content.setLayoutParams(this.checkUtils.a(-1, -2, 20, 24, 20, 34));
        this.content.setMovementMethod(ScrollingMovementMethod.getInstance());
        this.bottomButton = getLeftRightButton("关闭", "退出游戏");
        getLine().setVisibility(8);
        this.bottomButton.setVisibility(8);
        addView(this.content);
        addView(this.bottomButton);
    }

    public void setContent(String str) {
        this.content.setText(str);
    }

    public void reSetBackgroundDrawable() {
    }

    public Button getRightBtn() {
        return getRightButton();
    }

    public Button getLeftBtn() {
        return getLeftButton();
    }

    public void showBottomBtns() {
        this.bottomButton.setVisibility(0);
    }

    public void setContent(List<String> problems) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < problems.size(); i++) {
            if (i != problems.size() - 1) {
                sb.append(String.valueOf(i + 1) + "、").append(problems.get(i)).append("；\n");
            } else {
                sb.append(String.valueOf(i + 1) + "、").append(problems.get(i)).append("。");
            }
        }
        setContent(sb.toString());
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.e
    public LinearLayout.LayoutParams getMyLayoutParams() {
        return this.checkUtils.a(HttpStatus.SC_MULTIPLE_CHOICES, -2);
    }

    public void hideExitButton() {
        this.exitButton.setVisibility(8);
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

    private Drawable a() {
        int roundRadius = this.checkUtils.a(6.0f);
        int fillColor = Color.parseColor("#FAFAFA");
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(fillColor);
        drawable.setCornerRadius(roundRadius);
        return drawable;
    }
}
