package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.graphics.Color;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: compiled from: PayDialogLayout.java */
/* JADX INFO: loaded from: classes.dex */
public final class u extends LinearLayout {
    public TextView a;
    public Button b;
    public Button c;
    private j d;
    private TextView e;
    private TextView f;
    private Context g;

    public u(Context context) {
        super(context);
        this.g = context;
        this.d = new j(context);
        setOrientation(1);
        setLayoutParams(this.d.a(-1, -2));
        setBackgroundDrawable(this.d.f());
        this.a = new TextView(this.g);
        this.a.setLayoutParams(this.d.a(-1, 36));
        this.a.setGravity(17);
        this.a.setText("QuickSDK支付");
        this.a.setTextColor(Color.parseColor("#303030"));
        this.a.setTextSize(14.0f);
        this.a.getPaint().setFakeBoldText(true);
        addView(this.a);
        ImageView imageView = new ImageView(this.g);
        imageView.setLayoutParams(this.d.a(-1, 1, 0, 0, 0, 0));
        imageView.setBackgroundColor(Color.parseColor("#F0F0F0"));
        addView(imageView);
        this.f = new TextView(this.g);
        this.f.setLayoutParams(this.d.a(-1, -2, 20, 10, 20, 0));
        this.f.setTextColor(Color.parseColor("#757575"));
        this.f.setTextSize(12.0f);
        this.f.setText("");
        addView(this.f);
        this.b = new Button(this.g);
        LinearLayout.LayoutParams layoutParamsA = this.d.a(-2, 28, 0, 0, 2, 0);
        layoutParamsA.weight = 1.0f;
        this.b.setLayoutParams(layoutParamsA);
        this.b.setPadding(0, 0, 0, 0);
        this.b.setText("失败");
        this.b.setTextColor(Color.parseColor("#636363"));
        this.b.setTextSize(12.0f);
        this.b.setBackgroundDrawable(this.d.h());
        this.c = new Button(this.g);
        LinearLayout.LayoutParams layoutParamsA2 = this.d.a(-2, 28, 2, 0, 0, 0);
        layoutParamsA2.weight = 1.0f;
        this.c.setLayoutParams(layoutParamsA2);
        this.c.setText("成功");
        this.c.setPadding(0, 0, 0, 0);
        this.c.setTextColor(Color.parseColor("#FFFFFF"));
        this.c.setTextSize(12.0f);
        this.c.setBackgroundDrawable(this.d.g());
        LinearLayout linearLayout = new LinearLayout(this.g);
        linearLayout.setLayoutParams(this.d.a(-1, -1, 20, 10, 20, 0));
        linearLayout.setOrientation(0);
        linearLayout.addView(this.b);
        linearLayout.addView(this.c);
        addView(linearLayout);
        this.e = new TextView(this.g);
        LinearLayout.LayoutParams layoutParamsA3 = this.d.a(-2, -2, 20, 6, 20, 6);
        layoutParamsA3.gravity = 5;
        this.e.setLayoutParams(layoutParamsA3);
        this.e.setGravity(5);
        this.e.setText("接入要求");
        this.e.setTextColor(Color.parseColor("#dc5961"));
        this.e.setTextSize(10.0f);
        this.e.setBackgroundColor(Color.parseColor("#00ffffff"));
        addView(this.e);
    }

    private void c() {
        this.a = new TextView(this.g);
        this.a.setLayoutParams(this.d.a(-1, 36));
        this.a.setGravity(17);
        this.a.setText("QuickSDK支付");
        this.a.setTextColor(Color.parseColor("#303030"));
        this.a.setTextSize(14.0f);
        this.a.getPaint().setFakeBoldText(true);
        addView(this.a);
        ImageView line = new ImageView(this.g);
        line.setLayoutParams(this.d.a(-1, 1, 0, 0, 0, 0));
        line.setBackgroundColor(Color.parseColor("#F0F0F0"));
        addView(line);
        this.f = new TextView(this.g);
        this.f.setLayoutParams(this.d.a(-1, -2, 20, 10, 20, 0));
        this.f.setTextColor(Color.parseColor("#757575"));
        this.f.setTextSize(12.0f);
        this.f.setText("");
        addView(this.f);
        this.b = new Button(this.g);
        LinearLayout.LayoutParams params1 = this.d.a(-2, 28, 0, 0, 2, 0);
        params1.weight = 1.0f;
        this.b.setLayoutParams(params1);
        this.b.setPadding(0, 0, 0, 0);
        this.b.setText("失败");
        this.b.setTextColor(Color.parseColor("#636363"));
        this.b.setTextSize(12.0f);
        this.b.setBackgroundDrawable(this.d.h());
        this.c = new Button(this.g);
        LinearLayout.LayoutParams params2 = this.d.a(-2, 28, 2, 0, 0, 0);
        params2.weight = 1.0f;
        this.c.setLayoutParams(params2);
        this.c.setText("成功");
        this.c.setPadding(0, 0, 0, 0);
        this.c.setTextColor(Color.parseColor("#FFFFFF"));
        this.c.setTextSize(12.0f);
        this.c.setBackgroundDrawable(this.d.g());
        LinearLayout layoutlayout = new LinearLayout(this.g);
        layoutlayout.setLayoutParams(this.d.a(-1, -1, 20, 10, 20, 0));
        layoutlayout.setOrientation(0);
        layoutlayout.addView(this.b);
        layoutlayout.addView(this.c);
        addView(layoutlayout);
        this.e = new TextView(this.g);
        LinearLayout.LayoutParams params = this.d.a(-2, -2, 20, 6, 20, 6);
        params.gravity = 5;
        this.e.setLayoutParams(params);
        this.e.setGravity(5);
        this.e.setText("接入要求");
        this.e.setTextColor(Color.parseColor("#dc5961"));
        this.e.setTextSize(10.0f);
        this.e.setBackgroundColor(Color.parseColor("#00ffffff"));
        addView(this.e);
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
        this.f.setText(info);
    }

    private Button d() {
        return this.b;
    }

    private Button e() {
        return this.c;
    }

    public final TextView a() {
        return this.e;
    }

    public final LinearLayout.LayoutParams b() {
        return this.d.a(260, -2);
    }
}
