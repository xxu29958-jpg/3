package com.bantuxiaomi.apiadapter.channel.check;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.support.annotation.NonNull;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.UnderlineSpan;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.View;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.bantuxiaomi.utility.AppConfig;

/* JADX INFO: compiled from: PrivaceDialogLayout.java */
/* JADX INFO: loaded from: classes.dex */
public final class w extends LinearLayout {
    public static final int l = 10002;
    public static final int m = 10003;
    public int a;
    public int b;
    public ScrollView c;
    public LinearLayout d;
    public LinearLayout e;
    public LinearLayout f;
    public TextView g;
    public TextView h;
    public Button i;
    public Button j;
    public WebView k;
    private j n;
    private Context o;

    public w(Context context) {
        super(context);
        this.o = context;
        this.n = new j(context);
        setOrientation(1);
        setLayoutParams(this.n.a(-2, -1));
        setBackgroundDrawable(this.n.f());
        DisplayMetrics dm = getResources().getDisplayMetrics();
        int screenWidth = dm.widthPixels;
        int screenHeight = dm.heightPixels;
        Log.d("chenjia", "W  " + screenWidth + "    H    " + screenHeight);
        if (((Activity) context).getResources().getConfiguration().orientation == 1) {
            this.a = (int) (((double) screenWidth) * 0.9d);
            this.b = (int) (((double) screenHeight) * 0.5d);
        } else {
            this.a = (int) (((double) screenWidth) * 0.6d);
            this.b = (int) (((double) screenHeight) * 0.85d);
        }
        this.g = new TextView(this.o);
        this.g.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.18d), 0, 10, 0, 0));
        this.g.setGravity(17);
        this.g.setText("用户协议和隐私政策");
        this.g.setTextColor(Color.parseColor("#303030"));
        this.g.setTextSize(22.0f);
        this.g.setTypeface(Typeface.DEFAULT_BOLD);
        this.g.getPaint().setFakeBoldText(false);
        addView(this.g);
        LinearLayout linearLayout = new LinearLayout(this.o);
        linearLayout.setOrientation(1);
        linearLayout.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.6d)));
        addView(linearLayout);
        this.c = new ScrollView(this.o);
        this.c.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.6d)));
        this.c.setOverScrollMode(2);
        linearLayout.addView(this.c);
        this.f = new LinearLayout(this.o);
        this.f.setOrientation(1);
        this.f.setLayoutParams(this.n.a(-2, -1));
        this.c.addView(this.f);
        this.k = new WebView(this.o);
        this.k.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.6d), 20, 10, 20, 0));
        this.k.getSettings().setCacheMode(-1);
        this.k.getSettings().setUserAgentString(String.valueOf(this.k.getSettings().getUserAgentString()) + "QuickSDKAndroid");
        this.k.getSettings().setAllowFileAccess(true);
        this.k.getSettings().setDomStorageEnabled(true);
        this.k.getSettings().setSupportZoom(false);
        this.k.getSettings().setBuiltInZoomControls(false);
        this.k.setWebViewClient(new AnonymousClass1());
        linearLayout.addView(this.k);
        this.k.setVisibility(8);
        this.h = new TextView(this.o);
        this.h.setLayoutParams(this.n.a(-1, -2, 20, 10, 20, 0));
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder("   亲爱的玩家，我们非常重视您的个人信息和隐私保护,在您进入游戏前，请您务必谨慎阅读【用户协议】和【隐私政策】,并请点击“同意”开始使用我们的服务,我们将严格按照您同意的各项条款使用您的个人信息,以便为您提供更好的服务。\n\n权限使用目的说明");
        AnonymousClass2 anonymousClass2 = new AnonymousClass2();
        AnonymousClass3 anonymousClass3 = new AnonymousClass3();
        spannableStringBuilder.setSpan(anonymousClass2, 43, 49, 0);
        spannableStringBuilder.setSpan(anonymousClass3, 50, 56, 0);
        spannableStringBuilder.setSpan(new a(), 43, 49, 17);
        spannableStringBuilder.setSpan(new a(), 50, 56, 17);
        spannableStringBuilder.setSpan(new ForegroundColorSpan(Color.parseColor("#FF774e")), 43, 49, 0);
        spannableStringBuilder.setSpan(new ForegroundColorSpan(Color.parseColor("#FF774e")), 50, 56, 0);
        this.h.setMovementMethod(LinkMovementMethod.getInstance());
        this.h.setTextColor(Color.parseColor("#000000"));
        this.h.setText(spannableStringBuilder);
        this.h.setTextSize(16.0f);
        this.f.addView(this.h);
        this.e = new LinearLayout(this.o);
        this.e.setOrientation(0);
        this.e.setLayoutParams(this.n.a(-1, -2, 20, 10, 20, 0));
        ImageView imageView = new ImageView(this.o);
        imageView.setLayoutParams(this.n.a(-2, -1));
        imageView.setImageResource(this.o.getResources().getIdentifier("permission_icon_phone", "drawable", this.o.getPackageName()));
        LinearLayout linearLayout2 = new LinearLayout(this.o);
        linearLayout2.setOrientation(1);
        linearLayout2.setLayoutParams(this.n.a(-1, -1));
        TextView textView = new TextView(this.o);
        textView.setLayoutParams(this.n.a(-1, -2, 10, 10, 0, 0));
        textView.setText("设备信息");
        textView.setTextSize(18.0f);
        textView.setTextColor(Color.parseColor("#000000"));
        textView.getPaint().setFakeBoldText(true);
        TextView textView2 = new TextView(this.o);
        textView2.setLayoutParams(this.n.a(-1, -2, 10, 5, 0, 0));
        textView2.setText("读取唯一设备标识符,保障账号使用安全");
        linearLayout2.addView(textView);
        linearLayout2.addView(textView2);
        this.e.addView(imageView);
        this.e.addView(linearLayout2);
        this.f.addView(this.e);
        this.d = new LinearLayout(this.o);
        this.d.setOrientation(0);
        this.d.setLayoutParams(this.n.a(-1, -2, 20, 15, 20, 0));
        ImageView imageView2 = new ImageView(this.o);
        imageView2.setLayoutParams(this.n.a(-2, -1));
        imageView2.setImageResource(this.o.getResources().getIdentifier("permission_icon_read", "drawable", this.o.getPackageName()));
        LinearLayout linearLayout3 = new LinearLayout(this.o);
        linearLayout3.setOrientation(1);
        linearLayout3.setLayoutParams(this.n.a(-1, -1));
        TextView textView3 = new TextView(this.o);
        textView3.setLayoutParams(this.n.a(-1, -2, 10, 10, 0, 0));
        textView3.setText("存储空间");
        textView3.setTextSize(18.0f);
        textView3.setTextColor(Color.parseColor("#000000"));
        textView3.getPaint().setFakeBoldText(true);
        TextView textView4 = new TextView(this.o);
        textView4.setLayoutParams(this.n.a(-1, -2, 10, 5, 0, 0));
        textView4.setText("实现应用程序相关文件的缓存与取用");
        linearLayout3.addView(textView3);
        linearLayout3.addView(textView4);
        this.d.addView(imageView2);
        this.d.addView(linearLayout3);
        this.f.addView(this.d);
        this.i = new Button(this.o);
        this.i.setId(10002);
        LinearLayout.LayoutParams layoutParamsB = this.n.b((int) (((double) this.a) * 0.35d), (int) (((double) this.b) * 0.11d), 0, 0, 20, 0);
        layoutParamsB.weight = 1.0f;
        this.i.setLayoutParams(layoutParamsB);
        this.i.setPadding(0, 0, 0, 0);
        this.i.setText("不同意");
        this.i.setTextColor(Color.parseColor("#cecfcf"));
        this.i.setTextSize(14.0f);
        Button button = this.i;
        int iF = f();
        int color = Color.parseColor("#969696");
        int color2 = Color.parseColor("#ffffff");
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color);
        gradientDrawable.setCornerRadius(iF);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(color2);
        gradientDrawable2.setCornerRadius(iF);
        gradientDrawable2.setStroke(1, Color.parseColor("#969696"));
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, gradientDrawable);
        stateListDrawable.addState(new int[]{-16842910}, gradientDrawable2);
        button.setBackgroundDrawable(stateListDrawable);
        this.j = new Button(this.o);
        this.j.setId(10003);
        LinearLayout.LayoutParams layoutParamsB2 = this.n.b((int) (((double) this.a) * 0.35d), (int) (((double) this.b) * 0.11d), 2, 0, 0, 0);
        layoutParamsB2.weight = 1.0f;
        this.j.setLayoutParams(layoutParamsB2);
        this.j.setText("成功");
        this.j.setPadding(0, 0, 0, 0);
        this.j.setTextColor(Color.parseColor("#FFFFFF"));
        this.j.setTextSize(14.0f);
        Button button2 = this.j;
        int iF2 = f();
        int color3 = Color.parseColor("#ff774e");
        int color4 = Color.parseColor("#ff774e");
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(color3);
        gradientDrawable3.setCornerRadius(iF2);
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(color4);
        gradientDrawable4.setCornerRadius(iF2);
        StateListDrawable stateListDrawable2 = new StateListDrawable();
        stateListDrawable2.addState(new int[]{R.attr.state_pressed}, gradientDrawable3);
        stateListDrawable2.addState(new int[]{-16842910}, gradientDrawable4);
        button2.setBackgroundDrawable(stateListDrawable2);
        LinearLayout linearLayout4 = new LinearLayout(this.o);
        linearLayout4.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.22d), 20, 5, 20, 3));
        linearLayout4.setOrientation(0);
        linearLayout4.addView(this.i);
        linearLayout4.addView(this.j);
        addView(linearLayout4);
    }

    private void b() {
        this.g = new TextView(this.o);
        this.g.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.18d), 0, 10, 0, 0));
        this.g.setGravity(17);
        this.g.setText("用户协议和隐私政策");
        this.g.setTextColor(Color.parseColor("#303030"));
        this.g.setTextSize(22.0f);
        this.g.setTypeface(Typeface.DEFAULT_BOLD);
        this.g.getPaint().setFakeBoldText(false);
        addView(this.g);
        LinearLayout mainLayout = new LinearLayout(this.o);
        mainLayout.setOrientation(1);
        mainLayout.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.6d)));
        addView(mainLayout);
        this.c = new ScrollView(this.o);
        this.c.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.6d)));
        this.c.setOverScrollMode(2);
        mainLayout.addView(this.c);
        this.f = new LinearLayout(this.o);
        this.f.setOrientation(1);
        this.f.setLayoutParams(this.n.a(-2, -1));
        this.c.addView(this.f);
        this.k = new WebView(this.o);
        this.k.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.6d), 20, 10, 20, 0));
        this.k.getSettings().setCacheMode(-1);
        this.k.getSettings().setUserAgentString(String.valueOf(this.k.getSettings().getUserAgentString()) + "QuickSDKAndroid");
        this.k.getSettings().setAllowFileAccess(true);
        this.k.getSettings().setDomStorageEnabled(true);
        this.k.getSettings().setSupportZoom(false);
        this.k.getSettings().setBuiltInZoomControls(false);
        this.k.setWebViewClient(new AnonymousClass1());
        mainLayout.addView(this.k);
        this.k.setVisibility(8);
        this.h = new TextView(this.o);
        this.h.setLayoutParams(this.n.a(-1, -2, 20, 10, 20, 0));
        SpannableStringBuilder info = new SpannableStringBuilder("   亲爱的玩家，我们非常重视您的个人信息和隐私保护,在您进入游戏前，请您务必谨慎阅读【用户协议】和【隐私政策】,并请点击“同意”开始使用我们的服务,我们将严格按照您同意的各项条款使用您的个人信息,以便为您提供更好的服务。\n\n权限使用目的说明");
        ClickableSpan listener = new AnonymousClass2();
        ClickableSpan listener2 = new AnonymousClass3();
        info.setSpan(listener, 43, 49, 0);
        info.setSpan(listener2, 50, 56, 0);
        info.setSpan(new a(), 43, 49, 17);
        info.setSpan(new a(), 50, 56, 17);
        info.setSpan(new ForegroundColorSpan(Color.parseColor("#FF774e")), 43, 49, 0);
        info.setSpan(new ForegroundColorSpan(Color.parseColor("#FF774e")), 50, 56, 0);
        this.h.setMovementMethod(LinkMovementMethod.getInstance());
        this.h.setTextColor(Color.parseColor("#000000"));
        this.h.setText(info);
        this.h.setTextSize(16.0f);
        this.f.addView(this.h);
        this.e = new LinearLayout(this.o);
        this.e.setOrientation(0);
        this.e.setLayoutParams(this.n.a(-1, -2, 20, 10, 20, 0));
        ImageView iconPhone = new ImageView(this.o);
        iconPhone.setLayoutParams(this.n.a(-2, -1));
        iconPhone.setImageResource(this.o.getResources().getIdentifier("permission_icon_phone", "drawable", this.o.getPackageName()));
        LinearLayout textLinear2 = new LinearLayout(this.o);
        textLinear2.setOrientation(1);
        textLinear2.setLayoutParams(this.n.a(-1, -1));
        TextView pName2 = new TextView(this.o);
        pName2.setLayoutParams(this.n.a(-1, -2, 10, 10, 0, 0));
        pName2.setText("设备信息");
        pName2.setTextSize(18.0f);
        pName2.setTextColor(Color.parseColor("#000000"));
        pName2.getPaint().setFakeBoldText(true);
        TextView pDesc2 = new TextView(this.o);
        pDesc2.setLayoutParams(this.n.a(-1, -2, 10, 5, 0, 0));
        pDesc2.setText("读取唯一设备标识符,保障账号使用安全");
        textLinear2.addView(pName2);
        textLinear2.addView(pDesc2);
        this.e.addView(iconPhone);
        this.e.addView(textLinear2);
        this.f.addView(this.e);
        this.d = new LinearLayout(this.o);
        this.d.setOrientation(0);
        this.d.setLayoutParams(this.n.a(-1, -2, 20, 15, 20, 0));
        ImageView iconRead = new ImageView(this.o);
        iconRead.setLayoutParams(this.n.a(-2, -1));
        iconRead.setImageResource(this.o.getResources().getIdentifier("permission_icon_read", "drawable", this.o.getPackageName()));
        LinearLayout textLinear = new LinearLayout(this.o);
        textLinear.setOrientation(1);
        textLinear.setLayoutParams(this.n.a(-1, -1));
        TextView pName = new TextView(this.o);
        pName.setLayoutParams(this.n.a(-1, -2, 10, 10, 0, 0));
        pName.setText("存储空间");
        pName.setTextSize(18.0f);
        pName.setTextColor(Color.parseColor("#000000"));
        pName.getPaint().setFakeBoldText(true);
        TextView pDesc = new TextView(this.o);
        pDesc.setLayoutParams(this.n.a(-1, -2, 10, 5, 0, 0));
        pDesc.setText("实现应用程序相关文件的缓存与取用");
        textLinear.addView(pName);
        textLinear.addView(pDesc);
        this.d.addView(iconRead);
        this.d.addView(textLinear);
        this.f.addView(this.d);
        this.i = new Button(this.o);
        this.i.setId(10002);
        LinearLayout.LayoutParams params = this.n.b((int) (((double) this.a) * 0.35d), (int) (((double) this.b) * 0.11d), 0, 0, 20, 0);
        params.weight = 1.0f;
        this.i.setLayoutParams(params);
        this.i.setPadding(0, 0, 0, 0);
        this.i.setText("不同意");
        this.i.setTextColor(Color.parseColor("#cecfcf"));
        this.i.setTextSize(14.0f);
        Button button = this.i;
        int iF = f();
        int color = Color.parseColor("#969696");
        int color2 = Color.parseColor("#ffffff");
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color);
        gradientDrawable.setCornerRadius(iF);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(color2);
        gradientDrawable2.setCornerRadius(iF);
        gradientDrawable2.setStroke(1, Color.parseColor("#969696"));
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, gradientDrawable);
        stateListDrawable.addState(new int[]{-16842910}, gradientDrawable2);
        button.setBackgroundDrawable(stateListDrawable);
        this.j = new Button(this.o);
        this.j.setId(10003);
        LinearLayout.LayoutParams params2 = this.n.b((int) (((double) this.a) * 0.35d), (int) (((double) this.b) * 0.11d), 2, 0, 0, 0);
        params2.weight = 1.0f;
        this.j.setLayoutParams(params2);
        this.j.setText("成功");
        this.j.setPadding(0, 0, 0, 0);
        this.j.setTextColor(Color.parseColor("#FFFFFF"));
        this.j.setTextSize(14.0f);
        Button button2 = this.j;
        int iF2 = f();
        int color3 = Color.parseColor("#ff774e");
        int color4 = Color.parseColor("#ff774e");
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(color3);
        gradientDrawable3.setCornerRadius(iF2);
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(color4);
        gradientDrawable4.setCornerRadius(iF2);
        StateListDrawable stateListDrawable2 = new StateListDrawable();
        stateListDrawable2.addState(new int[]{R.attr.state_pressed}, gradientDrawable3);
        stateListDrawable2.addState(new int[]{-16842910}, gradientDrawable4);
        button2.setBackgroundDrawable(stateListDrawable2);
        LinearLayout layoutlayout = new LinearLayout(this.o);
        layoutlayout.setLayoutParams(this.n.b(-1, (int) (((double) this.b) * 0.22d), 20, 5, 20, 3));
        layoutlayout.setOrientation(0);
        layoutlayout.addView(this.i);
        layoutlayout.addView(this.j);
        addView(layoutlayout);
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.apiadapter.channel.check.w$1, reason: invalid class name */
    /* JADX INFO: compiled from: PrivaceDialogLayout.java */
    final class AnonymousClass1 extends WebViewClient {
        AnonymousClass1() {
        }

        @Override // android.webkit.WebViewClient
        public final boolean shouldOverrideUrlLoading(WebView view, String url) {
            view.loadUrl(url);
            return super.shouldOverrideUrlLoading(view, url);
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.apiadapter.channel.check.w$2, reason: invalid class name */
    /* JADX INFO: compiled from: PrivaceDialogLayout.java */
    final class AnonymousClass2 extends ClickableSpan {
        AnonymousClass2() {
        }

        @Override // android.text.style.ClickableSpan
        public final void onClick(@NonNull View view) {
            if (!AppConfig.getInstance().getConfigValue("UserUrl").equals("")) {
                w.this.k.loadUrl(AppConfig.getInstance().getConfigValue("UserUrl"));
            } else {
                w.this.k.loadUrl("file:///android_asset/qk_user.html");
            }
            w.this.k.setVisibility(0);
            w.this.g.setText("用户协议");
            w.this.c.setVisibility(8);
            w.this.i.setVisibility(8);
            w.this.j.setText("返回");
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.apiadapter.channel.check.w$3, reason: invalid class name */
    /* JADX INFO: compiled from: PrivaceDialogLayout.java */
    final class AnonymousClass3 extends ClickableSpan {
        AnonymousClass3() {
        }

        @Override // android.text.style.ClickableSpan
        public final void onClick(@NonNull View view) {
            if (!AppConfig.getInstance().getConfigValue("PrivaceUrl").equals("")) {
                w.this.k.loadUrl(AppConfig.getInstance().getConfigValue("PrivaceUrl"));
            } else {
                w.this.k.loadUrl("file:///android_asset/qk_privacy.html");
            }
            w.this.k.setVisibility(0);
            w.this.c.setVisibility(8);
            w.this.g.setText("隐私政策");
            w.this.i.setVisibility(8);
            w.this.j.setText("返回");
        }
    }

    private void a(String name) {
        this.g.setText(name);
    }

    private void b(String content) {
        this.h.setText(content);
    }

    private void c(String name) {
        this.i.setText(name);
    }

    private void d(String name) {
        this.j.setText(name);
    }

    private Button c() {
        return this.i;
    }

    private Button d() {
        return this.j;
    }

    private void e() {
        this.g.setText("用户协议和隐私政策");
        this.i.setVisibility(0);
        this.e.setVisibility(0);
        this.c.setVisibility(0);
        this.k.loadUrl("");
        this.k.setVisibility(8);
        this.j.setText("同意");
    }

    public final LinearLayout.LayoutParams a() {
        DisplayMetrics dm = getResources().getDisplayMetrics();
        int screenWidth = dm.widthPixels;
        int screenHeight = dm.heightPixels;
        if (((Activity) this.o).getResources().getConfiguration().orientation == 1) {
            this.a = (int) (((double) screenWidth) * 0.9d);
            this.b = (int) (((double) screenHeight) * 0.5d);
        } else {
            this.a = (int) (((double) screenWidth) * 0.6d);
            this.b = (int) (((double) screenHeight) * 0.85d);
        }
        return this.n.b(this.a, this.b);
    }

    private int f() {
        float scale = this.o.getResources().getDisplayMetrics().density;
        return (int) ((23.0f * scale) + 0.5f);
    }

    /* JADX INFO: compiled from: PrivaceDialogLayout.java */
    class a extends UnderlineSpan {
        a() {
        }

        @Override // android.text.style.UnderlineSpan, android.text.style.CharacterStyle
        public final void updateDrawState(TextPaint ds) {
            ds.setColor(ds.linkColor);
            ds.setUnderlineText(false);
        }
    }

    private Drawable g() {
        int roundRadius = f();
        int pressedColor = Color.parseColor("#969696");
        int nomarlColor = Color.parseColor("#ffffff");
        GradientDrawable pressDrawable = new GradientDrawable();
        pressDrawable.setColor(pressedColor);
        pressDrawable.setCornerRadius(roundRadius);
        GradientDrawable nomarlDrawable = new GradientDrawable();
        nomarlDrawable.setColor(nomarlColor);
        nomarlDrawable.setCornerRadius(roundRadius);
        nomarlDrawable.setStroke(1, Color.parseColor("#969696"));
        StateListDrawable drawable = new StateListDrawable();
        drawable.addState(new int[]{R.attr.state_pressed}, pressDrawable);
        drawable.addState(new int[]{-16842910}, nomarlDrawable);
        return drawable;
    }

    private Drawable h() {
        int roundRadius = f();
        int pressedColor = Color.parseColor("#ff774e");
        int nomarlColor = Color.parseColor("#ff774e");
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
}
