package com.xiaomi.gamecenter.sdk.ui.notice.widget;

import android.content.Context;
import android.text.Html;
import android.text.Spannable;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.text.style.URLSpan;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.protocol.result.NoticeConfig;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.TextColor;
import com.xiaomi.gamecenter.sdk.utils.MarqueeTextView;

/* JADX INFO: loaded from: classes3.dex */
public class NoticeTextDialogView extends BaseDialog {
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context e;
    private MarqueeTextView f;
    private TextView g;
    private TextView h;
    private CheckBox i;
    private TextView j;
    private LinearLayout k;
    private TextView l;
    private NoticeConfig m;
    private boolean n;
    private int o;

    public static class a extends ClickableSpan {
        public static ChangeQuickRedirect changeQuickRedirect;
        private String a;

        a(String str) {
            this.a = str;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1719, new Class[]{View.class}, Void.TYPE).isSupported) {
                return;
            }
            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(view.getContext(), this.a, "");
        }
    }

    public NoticeTextDialogView(Context context) {
        super(context);
        this.n = false;
        this.e = context;
        c();
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1708, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(ResourceUtil.a(getContext(), "mio_notice_text_dialog"), this);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(13, -1);
        viewInflate.setLayoutParams(layoutParams);
        this.f = (MarqueeTextView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_title"));
        this.g = (TextView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_content"));
        this.h = (TextView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_close"));
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_checkbox"));
        this.i = checkBox;
        checkBox.setChecked(false);
        this.i.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeTextDialogView.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (PatchProxy.proxy(new Object[]{compoundButton, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1714, new Class[]{CompoundButton.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                NoticeTextDialogView.this.n = z;
            }
        });
        this.h.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeTextDialogView.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1715, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                if (NoticeTextDialogView.this.c != null) {
                    NoticeTextDialogView.this.c.a(NoticeTextDialogView.this.m, NoticeTextDialogView.this.n);
                }
                if (NoticeTextDialogView.this.d != null) {
                    NoticeTextDialogView.this.d.a(NoticeTextDialogView.this.m, NoticeTextDialogView.this.n);
                }
                NoticeTextDialogView.g(NoticeTextDialogView.this);
            }
        });
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_checkbox_tip"));
        this.j = textView;
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeTextDialogView.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1716, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                NoticeTextDialogView.this.i.setChecked(true ^ NoticeTextDialogView.this.n);
            }
        });
        this.k = (LinearLayout) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_btn_parent"));
        TextView textView2 = (TextView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_btn"));
        this.l = textView2;
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeTextDialogView.4
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1717, new Class[]{View.class}, Void.TYPE).isSupported || NoticeTextDialogView.this.m == null) {
                    return;
                }
                if (NoticeTextDialogView.this.d != null) {
                    NoticeTextDialogView.this.d.b(NoticeTextDialogView.this.m);
                }
                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(NoticeTextDialogView.this.getContext(), NoticeTextDialogView.this.m.p(), "");
            }
        });
    }

    private void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1712, new Class[0], Void.TYPE).isSupported || this.a == null) {
            return;
        }
        this.c = null;
        this.a.dismiss();
        this.a = null;
    }

    static /* synthetic */ void g(NoticeTextDialogView noticeTextDialogView) {
        if (PatchProxy.proxy(new Object[]{noticeTextDialogView}, null, changeQuickRedirect, true, 1713, new Class[]{NoticeTextDialogView.class}, Void.TYPE).isSupported) {
            return;
        }
        noticeTextDialogView.d();
    }

    private void setContentText(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1710, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.g.setMovementMethod(LinkMovementMethod.getInstance());
        this.g.setTextColor(TextColor.l);
        this.g.setLineSpacing(1.0f, 1.55f);
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.g.setText(Html.fromHtml(str));
        CharSequence text = this.g.getText();
        if (text instanceof Spannable) {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(text);
            int length = str.length();
            Spannable spannable = (Spannable) this.g.getText();
            URLSpan[] uRLSpanArr = (URLSpan[]) spannable.getSpans(0, length, URLSpan.class);
            if (uRLSpanArr != null && uRLSpanArr.length > 0) {
                for (URLSpan uRLSpan : uRLSpanArr) {
                    spannableStringBuilder.removeSpan(uRLSpan);
                    spannableStringBuilder.setSpan(new a(uRLSpan.getURL()), spannable.getSpanStart(uRLSpan), spannable.getSpanEnd(uRLSpan), 34);
                }
            }
            this.g.setText(spannableStringBuilder);
        }
    }

    public void a(NoticeConfig noticeConfig) {
        String strM;
        String strN;
        if (PatchProxy.proxy(new Object[]{noticeConfig}, this, changeQuickRedirect, false, 1709, new Class[]{NoticeConfig.class}, Void.TYPE).isSupported || noticeConfig == null) {
            return;
        }
        this.m = noticeConfig;
        if (noticeConfig.b() == 0 || noticeConfig.b() == 2) {
            int iB = noticeConfig.b();
            this.o = iB;
            if (iB == 0) {
                this.k.setVisibility(8);
                strM = noticeConfig.c();
                strN = noticeConfig.d();
            } else {
                this.k.setVisibility(0);
                this.l.setText(this.m.o());
                strM = noticeConfig.m();
                strN = noticeConfig.n();
            }
            if (this.d != null) {
                this.d.a(noticeConfig);
            }
            if (!TextUtils.isEmpty(strM)) {
                this.f.setText(strM);
                post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeTextDialogView.5
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1718, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        try {
                            NoticeTextDialogView.this.f.onPreDraw();
                            if (((int) NoticeTextDialogView.this.f.getLayout().getLineWidth(0)) > NoticeTextDialogView.this.f.getWidth()) {
                                NoticeTextDialogView.this.f.startScroll();
                            }
                        } catch (Exception unused) {
                        }
                    }
                });
            }
            if (TextUtils.isEmpty(strN)) {
                return;
            }
            setContentText(strN);
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog
    public boolean a() {
        return this.n;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog
    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1711, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.b();
        d();
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog
    public NoticeConfig getNoticeConfig() {
        return this.m;
    }
}
