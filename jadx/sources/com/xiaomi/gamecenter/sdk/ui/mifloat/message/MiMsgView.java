package com.xiaomi.gamecenter.sdk.ui.mifloat.message;

import android.content.Context;
import android.text.Html;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.ViewSwitcher;
import com.xiaomi.gamecenter.sdk.entry.Image;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.mifloat.message.MiMsgEntity;
import com.xiaomi.gamecenter.sdk.utils.MarqueeTextView;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import com.xiaomi.gamecenter.sdk.utils.imgLoader.c;

/* JADX INFO: loaded from: classes3.dex */
public class MiMsgView extends FrameLayout implements View.OnClickListener, ViewSwitcher.ViewFactory {
    private static final String a = Logger.DEF_TAG + ".MiMsgView";
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context b;
    private MarqueeTextView c;
    private Button d;
    private RelativeLayout e;
    private ImageView f;
    private MiMsgEntity.MarqueeMsg g;
    private a h;

    public MiMsgView(Context context) {
        super(context);
        this.b = context;
        LayoutInflater.from(context).inflate(ResourceUtils.f(context, "mio_float_new_msg_layout"), this);
        a();
    }

    public MiMsgView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.b = context;
        LayoutInflater.from(context).inflate(ResourceUtils.f(context, "mio_float_new_msg_layout"), this);
        a();
    }

    private void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1569, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.c = (MarqueeTextView) findViewById(ResourceUtils.d(this.b, "float_new_msg_win_message"));
        this.d = (Button) findViewById(ResourceUtils.d(this.b, "float_new_msg_win_close_btn"));
        this.e = (RelativeLayout) findViewById(ResourceUtils.d(this.b, "float_newmsg_win_btnroot"));
        this.f = (ImageView) findViewById(ResourceUtils.d(this.b, "float_new_msg_win_icon"));
        this.e.setOnClickListener(this);
        this.c.setOnClickListener(this);
    }

    @Override // android.widget.ViewSwitcher.ViewFactory
    public View makeView() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1572, new Class[0], View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        ImageView imageView = new ImageView(this.b);
        imageView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        return imageView;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        a aVar;
        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1571, new Class[]{View.class}, Void.TYPE).isSupported) {
            return;
        }
        int id = view.getId();
        if (id == ResourceUtils.d(this.b, "float_newmsg_win_btnroot")) {
            a aVar2 = this.h;
            if (aVar2 != null) {
                aVar2.a(this.g);
                return;
            }
            return;
        }
        if (id != ResourceUtils.d(this.b, "float_new_msg_win_message") || (aVar = this.h) == null) {
            return;
        }
        aVar.b(this.g);
    }

    public void setMessagInfo(MiMsgEntity.MarqueeMsg marqueeMsg) {
        if (PatchProxy.proxy(new Object[]{marqueeMsg}, this, changeQuickRedirect, false, 1570, new Class[]{MiMsgEntity.MarqueeMsg.class}, Void.TYPE).isSupported) {
            return;
        }
        this.g = marqueeMsg;
        if (marqueeMsg == null) {
            return;
        }
        try {
            String notice = marqueeMsg.getNotice();
            String icon = this.g.getIcon();
            boolean zIsHideIcon = this.g.isHideIcon();
            int iC = ResourceUtils.c(this.b, "float_new_msg_win_horn");
            if (zIsHideIcon) {
                this.f.setVisibility(8);
            } else {
                this.f.setVisibility(0);
                if (TextUtils.isEmpty(icon)) {
                    this.f.setImageResource(iC);
                } else if (!TextUtils.isEmpty(icon)) {
                    c.a().a(getContext(), Image.get(icon)).a(this.f).a(iC).b();
                }
            }
            String str = !TextUtils.isEmpty(notice) ? new String(com.xiaomi.gamecenter.sdk.utils.a.a(notice), RSASignature.c) : null;
            if (TextUtils.isEmpty(str)) {
                return;
            }
            this.c.setText(Html.fromHtml(str));
            this.c.startScroll();
        } catch (Exception unused) {
        }
    }

    public void setMiMsgListener(a aVar) {
        this.h = aVar;
    }
}
