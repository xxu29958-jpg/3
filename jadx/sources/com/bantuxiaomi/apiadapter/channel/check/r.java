package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.graphics.Color;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: compiled from: LoginDialogLayout.java */
/* JADX INFO: loaded from: classes.dex */
public final class r extends LinearLayout {
    public static final int g = 10001;
    public static final int h = 10002;
    public static final int i = 10003;
    public TextView a;
    public TextView b;
    public Button c;
    public Button d;
    public EditText e;
    public EditText f;
    private j j;
    private TextView k;
    private Context l;

    public r(Context context) {
        super(context);
        this.l = context;
        this.j = new j(context);
        setOrientation(1);
        setLayoutParams(this.j.a(-2, -1));
        setBackgroundDrawable(this.j.f());
        this.a = new TextView(this.l);
        this.a.setLayoutParams(this.j.a(-1, 36));
        this.a.setGravity(17);
        this.a.setText("QuickSDK登录");
        this.a.setTextColor(Color.parseColor("#303030"));
        this.a.setTextSize(14.0f);
        this.a.getPaint().setFakeBoldText(true);
        addView(this.a);
        ImageView imageView = new ImageView(this.l);
        imageView.setLayoutParams(this.j.a(-1, 1, 0, 0, 0, 0));
        imageView.setBackgroundColor(Color.parseColor("#F0F0F0"));
        addView(imageView);
        this.b = new TextView(this.l);
        this.b.setLayoutParams(this.j.a(-1, -2, 20, 10, 20, 0));
        this.b.setText("提示：使用后台配置的账号，测试支付。");
        this.b.setTextColor(Color.parseColor("#757575"));
        this.b.setTextSize(10.0f);
        addView(this.b);
        this.e = new EditText(this.l);
        this.e.setId(10001);
        this.e.setLayoutParams(this.j.a(-1, 28, 20, 4, 20, 0));
        this.e.setHint("账号");
        this.e.setHintTextColor(Color.parseColor("#757575"));
        this.e.setInputType(1);
        this.e.setPadding(this.j.a(10.0f), 0, this.j.a(10.0f), 0);
        this.e.setSingleLine(true);
        this.e.setTextColor(Color.parseColor("#2B2B2B"));
        this.e.setTextSize(12.0f);
        this.e.setBackgroundDrawable(this.j.i());
        String strA = this.j.a();
        if (!"".equals(strA)) {
            this.e.setText(strA);
        }
        addView(this.e);
        this.f = new EditText(this.l);
        this.f.setLayoutParams(this.j.a(-1, 28, 20, 8, 20, 0));
        this.f.setText("默认密码");
        this.f.setInputType(1);
        this.f.setPadding(this.j.a(10.0f), 0, this.j.a(10.0f), 0);
        this.f.setSingleLine(true);
        this.f.setTextColor(Color.parseColor("#BDC7D8"));
        this.f.setTextSize(12.0f);
        this.f.setFocusable(false);
        this.f.setBackgroundDrawable(this.j.i());
        addView(this.f);
        this.c = new Button(this.l);
        this.c.setId(10002);
        LinearLayout.LayoutParams layoutParamsA = this.j.a(-2, 28, 0, 0, 2, 0);
        layoutParamsA.weight = 1.0f;
        this.c.setLayoutParams(layoutParamsA);
        this.c.setPadding(0, 0, 0, 0);
        this.c.setText("失败");
        this.c.setTextColor(Color.parseColor("#636363"));
        this.c.setTextSize(12.0f);
        this.c.setBackgroundDrawable(this.j.h());
        this.d = new Button(this.l);
        this.d.setId(10003);
        LinearLayout.LayoutParams layoutParamsA2 = this.j.a(-2, 28, 2, 0, 0, 0);
        layoutParamsA2.weight = 1.0f;
        this.d.setLayoutParams(layoutParamsA2);
        this.d.setText("成功");
        this.d.setPadding(0, 0, 0, 0);
        this.d.setTextColor(Color.parseColor("#FFFFFF"));
        this.d.setTextSize(12.0f);
        this.d.setBackgroundDrawable(this.j.g());
        LinearLayout linearLayout = new LinearLayout(this.l);
        linearLayout.setLayoutParams(this.j.a(-1, -1, 20, 10, 20, 0));
        linearLayout.setOrientation(0);
        linearLayout.addView(this.c);
        linearLayout.addView(this.d);
        addView(linearLayout);
        this.k = new TextView(this.l);
        LinearLayout.LayoutParams layoutParamsA3 = this.j.a(-2, -2, 20, 6, 20, 6);
        layoutParamsA3.gravity = 5;
        this.k.setLayoutParams(layoutParamsA3);
        this.k.setGravity(5);
        this.k.setText("接入要求");
        this.k.setTextColor(Color.parseColor("#dc5961"));
        this.k.setTextSize(10.0f);
        this.k.setBackgroundColor(Color.parseColor("#00ffffff"));
        addView(this.k);
    }

    private void c() {
        this.a = new TextView(this.l);
        this.a.setLayoutParams(this.j.a(-1, 36));
        this.a.setGravity(17);
        this.a.setText("QuickSDK登录");
        this.a.setTextColor(Color.parseColor("#303030"));
        this.a.setTextSize(14.0f);
        this.a.getPaint().setFakeBoldText(true);
        addView(this.a);
        ImageView line = new ImageView(this.l);
        line.setLayoutParams(this.j.a(-1, 1, 0, 0, 0, 0));
        line.setBackgroundColor(Color.parseColor("#F0F0F0"));
        addView(line);
        this.b = new TextView(this.l);
        this.b.setLayoutParams(this.j.a(-1, -2, 20, 10, 20, 0));
        this.b.setText("提示：使用后台配置的账号，测试支付。");
        this.b.setTextColor(Color.parseColor("#757575"));
        this.b.setTextSize(10.0f);
        addView(this.b);
        this.e = new EditText(this.l);
        this.e.setId(10001);
        this.e.setLayoutParams(this.j.a(-1, 28, 20, 4, 20, 0));
        this.e.setHint("账号");
        this.e.setHintTextColor(Color.parseColor("#757575"));
        this.e.setInputType(1);
        this.e.setPadding(this.j.a(10.0f), 0, this.j.a(10.0f), 0);
        this.e.setSingleLine(true);
        this.e.setTextColor(Color.parseColor("#2B2B2B"));
        this.e.setTextSize(12.0f);
        this.e.setBackgroundDrawable(this.j.i());
        String userName = this.j.a();
        if (!"".equals(userName)) {
            this.e.setText(userName);
        }
        addView(this.e);
        this.f = new EditText(this.l);
        this.f.setLayoutParams(this.j.a(-1, 28, 20, 8, 20, 0));
        this.f.setText("默认密码");
        this.f.setInputType(1);
        this.f.setPadding(this.j.a(10.0f), 0, this.j.a(10.0f), 0);
        this.f.setSingleLine(true);
        this.f.setTextColor(Color.parseColor("#BDC7D8"));
        this.f.setTextSize(12.0f);
        this.f.setFocusable(false);
        this.f.setBackgroundDrawable(this.j.i());
        addView(this.f);
        this.c = new Button(this.l);
        this.c.setId(10002);
        LinearLayout.LayoutParams params = this.j.a(-2, 28, 0, 0, 2, 0);
        params.weight = 1.0f;
        this.c.setLayoutParams(params);
        this.c.setPadding(0, 0, 0, 0);
        this.c.setText("失败");
        this.c.setTextColor(Color.parseColor("#636363"));
        this.c.setTextSize(12.0f);
        this.c.setBackgroundDrawable(this.j.h());
        this.d = new Button(this.l);
        this.d.setId(10003);
        LinearLayout.LayoutParams params2 = this.j.a(-2, 28, 2, 0, 0, 0);
        params2.weight = 1.0f;
        this.d.setLayoutParams(params2);
        this.d.setText("成功");
        this.d.setPadding(0, 0, 0, 0);
        this.d.setTextColor(Color.parseColor("#FFFFFF"));
        this.d.setTextSize(12.0f);
        this.d.setBackgroundDrawable(this.j.g());
        LinearLayout layoutlayout = new LinearLayout(this.l);
        layoutlayout.setLayoutParams(this.j.a(-1, -1, 20, 10, 20, 0));
        layoutlayout.setOrientation(0);
        layoutlayout.addView(this.c);
        layoutlayout.addView(this.d);
        addView(layoutlayout);
        this.k = new TextView(this.l);
        LinearLayout.LayoutParams params3 = this.j.a(-2, -2, 20, 6, 20, 6);
        params3.gravity = 5;
        this.k.setLayoutParams(params3);
        this.k.setGravity(5);
        this.k.setText("接入要求");
        this.k.setTextColor(Color.parseColor("#dc5961"));
        this.k.setTextSize(10.0f);
        this.k.setBackgroundColor(Color.parseColor("#00ffffff"));
        addView(this.k);
    }

    private void a(String name) {
        this.a.setText(name);
    }

    private void b(String content) {
        this.b.setText(content);
    }

    private void c(String name) {
        this.c.setText(name);
    }

    private void d(String name) {
        this.d.setText(name);
    }

    private Button d() {
        return this.c;
    }

    private Button e() {
        return this.d;
    }

    public final TextView a() {
        return this.k;
    }

    private String f() {
        return this.e.getText().toString();
    }

    public final LinearLayout.LayoutParams b() {
        return this.j.a(260, -2);
    }
}
