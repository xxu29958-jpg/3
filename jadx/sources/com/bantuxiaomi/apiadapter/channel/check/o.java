package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.graphics.Color;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: compiled from: ExitDialogLayout.java */
/* JADX INFO: loaded from: classes.dex */
public final class o extends LinearLayout {
    public TextView a;
    public Button b;
    public Button c;
    private j d;
    private TextView e;
    private Context f;

    public o(Context context) {
        super(context);
        this.f = context;
        this.d = new j(context);
        setOrientation(1);
        setLayoutParams(this.d.a(-1, -2));
        setBackgroundDrawable(this.d.f());
        this.a = new TextView(this.f);
        this.a.setLayoutParams(this.d.a(-1, 36));
        this.a.setGravity(17);
        this.a.setText("QuickSDK退出");
        this.a.setTextColor(Color.parseColor("#303030"));
        this.a.setTextSize(14.0f);
        this.a.getPaint().setFakeBoldText(true);
        addView(this.a);
        ImageView imageView = new ImageView(this.f);
        imageView.setLayoutParams(this.d.a(-1, 1, 0, 0, 0, 0));
        imageView.setBackgroundColor(Color.parseColor("#F0F0F0"));
        addView(imageView);
        this.e = new TextView(this.f);
        this.e.setLayoutParams(this.d.a(-1, -2, 20, 10, 20, 0));
        this.e.setTextColor(Color.parseColor("#969696"));
        this.e.setTextSize(12.0f);
        this.e.setText("");
        addView(this.e);
        this.b = new Button(this.f);
        LinearLayout.LayoutParams layoutParamsA = this.d.a(-2, 28, 0, 0, 2, 0);
        layoutParamsA.weight = 1.0f;
        this.b.setLayoutParams(layoutParamsA);
        this.b.setPadding(0, 0, 0, 0);
        this.b.setText("失败");
        this.b.setTextColor(Color.parseColor("#636363"));
        this.b.setTextSize(12.0f);
        this.b.setBackgroundDrawable(this.d.h());
        this.c = new Button(this.f);
        LinearLayout.LayoutParams layoutParamsA2 = this.d.a(-2, 28, 2, 0, 0, 0);
        layoutParamsA2.weight = 1.0f;
        this.c.setLayoutParams(layoutParamsA2);
        this.c.setText("成功");
        this.c.setPadding(0, 0, 0, 0);
        this.c.setTextColor(Color.parseColor("#FFFFFF"));
        this.c.setTextSize(12.0f);
        this.c.setBackgroundDrawable(this.d.g());
        LinearLayout linearLayout = new LinearLayout(this.f);
        linearLayout.setLayoutParams(this.d.a(-1, -1, 20, 10, 20, 10));
        linearLayout.setOrientation(0);
        linearLayout.addView(this.b);
        linearLayout.addView(this.c);
        addView(linearLayout);
    }

    private void b() {
        this.a = new TextView(this.f);
        this.a.setLayoutParams(this.d.a(-1, 36));
        this.a.setGravity(17);
        this.a.setText("QuickSDK退出");
        this.a.setTextColor(Color.parseColor("#303030"));
        this.a.setTextSize(14.0f);
        this.a.getPaint().setFakeBoldText(true);
        addView(this.a);
        ImageView line = new ImageView(this.f);
        line.setLayoutParams(this.d.a(-1, 1, 0, 0, 0, 0));
        line.setBackgroundColor(Color.parseColor("#F0F0F0"));
        addView(line);
        this.e = new TextView(this.f);
        this.e.setLayoutParams(this.d.a(-1, -2, 20, 10, 20, 0));
        this.e.setTextColor(Color.parseColor("#969696"));
        this.e.setTextSize(12.0f);
        this.e.setText("");
        addView(this.e);
        this.b = new Button(this.f);
        LinearLayout.LayoutParams params1 = this.d.a(-2, 28, 0, 0, 2, 0);
        params1.weight = 1.0f;
        this.b.setLayoutParams(params1);
        this.b.setPadding(0, 0, 0, 0);
        this.b.setText("失败");
        this.b.setTextColor(Color.parseColor("#636363"));
        this.b.setTextSize(12.0f);
        this.b.setBackgroundDrawable(this.d.h());
        this.c = new Button(this.f);
        LinearLayout.LayoutParams params2 = this.d.a(-2, 28, 2, 0, 0, 0);
        params2.weight = 1.0f;
        this.c.setLayoutParams(params2);
        this.c.setText("成功");
        this.c.setPadding(0, 0, 0, 0);
        this.c.setTextColor(Color.parseColor("#FFFFFF"));
        this.c.setTextSize(12.0f);
        this.c.setBackgroundDrawable(this.d.g());
        LinearLayout layoutlayout = new LinearLayout(this.f);
        layoutlayout.setLayoutParams(this.d.a(-1, -1, 20, 10, 20, 10));
        layoutlayout.setOrientation(0);
        layoutlayout.addView(this.b);
        layoutlayout.addView(this.c);
        addView(layoutlayout);
    }

    private void b(String name) {
        this.a.setText(name);
    }

    private void c(String name) {
        this.b.setText(name);
    }

    private void d(String name) {
        this.c.setText(name);
    }

    public final void a(String info) {
        this.e.setText(info);
    }

    private Button c() {
        return this.b;
    }

    private Button d() {
        return this.c;
    }

    public final LinearLayout.LayoutParams a() {
        return this.d.a(260, -2);
    }
}
