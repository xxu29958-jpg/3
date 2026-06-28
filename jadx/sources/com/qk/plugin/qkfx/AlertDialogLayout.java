package com.qk.plugin.qkfx;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import cz.msebera.android.httpclient.HttpStatus;

/* JADX INFO: compiled from: AlertDialog.java */
/* JADX INFO: loaded from: classes2.dex */
class AlertDialogLayout extends LinearLayout {
    public static final int close_btn = 10004;
    public CloseButton closeButton;
    private TextView content;
    public TextView contentTextView;
    private Context context;
    public TextView titleTextView;

    public AlertDialogLayout(Context context) {
        super(context);
        this.context = context;
        setOrientation(1);
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setBackgroundDrawable(getContentBackground());
        addView(getTitle("公告"));
        this.content = getContent("由于游戏运营调整,新角色暂时无法进行游戏,给您带来不便敬请见谅。");
        this.content.setLineSpacing(1.0f, 1.2f);
        this.content.setLayoutParams(createLayoutParams(-1, -2, 20, 6, 20, 16));
        addView(this.content);
    }

    public LinearLayout.LayoutParams getMyLayoutParams() {
        return createLayoutParams(HttpStatus.SC_MULTIPLE_CHOICES, -2, 0, 0, 0, 0);
    }

    public LinearLayout.LayoutParams createLayoutParams(int width, int height, int left, int top, int right, int bottom) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(dip2px(width), dip2px(height));
        params.setMargins(dip2px(left), dip2px(top), dip2px(right), dip2px(bottom));
        return params;
    }

    public int dip2px(float dpValue) {
        if (dpValue <= 0.0f) {
            return (int) dpValue;
        }
        float scale = this.context.getResources().getDisplayMetrics().density;
        return (int) ((dpValue * scale) + 0.5f);
    }

    public RelativeLayout getTitle(String name) {
        RelativeLayout layout = new RelativeLayout(this.context);
        layout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.titleTextView = new TextView(this.context);
        RelativeLayout.LayoutParams params1 = new RelativeLayout.LayoutParams(-1, -2);
        params1.addRule(13);
        params1.setMargins(0, dip2px(10.0f), 0, dip2px(10.0f));
        this.titleTextView.setLayoutParams(params1);
        this.titleTextView.setGravity(17);
        this.titleTextView.setTextColor(Color.parseColor("#303030"));
        this.titleTextView.setTextSize(14.0f);
        this.titleTextView.setText(name);
        RelativeLayout.LayoutParams params2 = new RelativeLayout.LayoutParams(dip2px(20.0f), dip2px(20.0f));
        params2.addRule(11);
        params2.addRule(10);
        params2.rightMargin = dip2px(8.0f);
        this.closeButton = new CloseButton(this.context);
        this.closeButton.init(dip2px(20.0f), dip2px(20.0f), dip2px(10.0f));
        this.closeButton.setLayoutParams(params2);
        this.closeButton.setId(10004);
        layout.addView(this.titleTextView);
        layout.addView(this.closeButton);
        return layout;
    }

    public TextView getContent(String content) {
        this.contentTextView = new TextView(this.context);
        this.contentTextView.setLayoutParams(createLayoutParams(-1, -2, 20, 0, 20, 0));
        this.contentTextView.setTextColor(Color.parseColor("#757575"));
        this.contentTextView.setTextSize(12.0f);
        this.contentTextView.setText(content);
        return this.contentTextView;
    }

    private Drawable getContentBackground() {
        int roundRadius = dip2px(5.0f);
        int fillColor = Color.parseColor("#FFFFFF");
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(fillColor);
        drawable.setCornerRadius(roundRadius);
        return drawable;
    }
}
