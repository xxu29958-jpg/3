package com.xiaomi.gamecenter.sdk.component;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.text.Html;
import android.text.TextUtils;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.LinearInterpolator;
import android.view.animation.RotateAnimation;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.MiLayout;
import com.xiaomi.gamecenter.sdk.ui.MiSelector;
import com.xiaomi.gamecenter.sdk.ui.MiTextView;
import com.xiaomi.gamecenter.sdk.ui.TextColors;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class LoginSelectAccount extends LinearLayout {
    public static ChangeQuickRedirect changeQuickRedirect;
    private View.OnClickListener a;
    private MiTextView b;
    private MiTextView c;
    private ImageView d;
    private Animation e;

    public LoginSelectAccount(Context context, View.OnClickListener onClickListener) {
        super(context);
        setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        setGravity(1);
        setOrientation(1);
        int iB = MiLayout.b(4);
        int color = Color.parseColor("#FFFFFF");
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color);
        gradientDrawable.setCornerRadius(iB);
        setBackgroundDrawable(gradientDrawable);
        this.a = onClickListener;
        a();
    }

    public void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 535, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        MiTextView miTextView = new MiTextView(getContext());
        this.b = miTextView;
        miTextView.setId(miTextView.hashCode());
        this.b.setTextSize(18.0f);
        this.b.setTextColor(TextColors.a);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMargins(0, MiLayout.b(60), 0, 0);
        addView(this.b, layoutParams);
        ImageView imageView = new ImageView(getContext());
        this.d = imageView;
        imageView.setBackgroundDrawable(getResources().getDrawable(ResourceUtils.c(getContext(), "mio_icon_login_wait")));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(MiLayout.b(37), MiLayout.b(37));
        layoutParams2.topMargin = MiLayout.b(43);
        addView(this.d, layoutParams2);
        RotateAnimation rotateAnimation = new RotateAnimation(0.0f, 359.0f, 1, 0.5f, 1, 0.5f);
        this.e = rotateAnimation;
        rotateAnimation.setDuration(1000L);
        this.e.setRepeatCount(-1);
        this.e.setFillAfter(true);
        this.e.setInterpolator(new LinearInterpolator());
        this.d.setAnimation(this.e);
        this.e.startNow();
        MiTextView miTextView2 = new MiTextView(getContext());
        miTextView2.setTextSize(12.0f);
        miTextView2.setTextColor(1711276032);
        miTextView2.setText("正在登录......");
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.topMargin = MiLayout.b(17);
        addView(miTextView2, layoutParams3);
        MiTextView miTextView3 = new MiTextView(getContext(), this.a);
        this.c = miTextView3;
        miTextView3.setId(miTextView3.hashCode());
        this.c.setText("切换账号");
        this.c.setTextColor(TextColors.o);
        this.c.setBackgroundDrawable(MiSelector.b(getResources().getDrawable(ResourceUtils.c(getContext(), "mio_btn_change_account_nor")), getResources().getDrawable(ResourceUtils.c(getContext(), "mio_btn_change_account_sel"))));
        this.c.setGravity(17);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(MiLayout.b(499), MiLayout.b(79));
        layoutParams4.setMargins(0, MiLayout.a(48), 0, MiLayout.a(48));
        addView(this.c, layoutParams4);
    }

    public int getChangeAccountBtnId() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 537, new Class[0], Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : this.c.getId();
    }

    public void setUserName(String str) {
        MiTextView miTextView;
        float f;
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 536, new Class[]{String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str)) {
            return;
        }
        if (str.length() > 33) {
            miTextView = this.b;
            f = 13.0f;
        } else {
            miTextView = this.b;
            f = 18.0f;
        }
        miTextView.setTextSize(f);
        this.b.setText(Html.fromHtml(str));
    }
}
