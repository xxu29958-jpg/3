package com.xiaomi.gamecenter.sdk.ui.fault.widget;

import android.app.Activity;
import android.content.Context;
import android.text.Html;
import android.text.Spannable;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.text.style.URLSpan;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.protocol.login.FaultInfo;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackEventBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.TextColor;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class FaultNoticeView extends RelativeLayout implements View.OnClickListener {
    private static final String a = Logger.DEF_TAG + ".FaultNoticeView";
    public static ChangeQuickRedirect changeQuickRedirect;
    private TextView b;
    private TextView c;
    private TextView d;
    private TextView e;
    private TextView f;
    private String g;
    private MiAppEntry h;

    public static class a extends ClickableSpan {
        public static ChangeQuickRedirect changeQuickRedirect;
        private String a;
        private MiAppEntry b;

        a(String str, MiAppEntry miAppEntry) {
            this.a = str;
            this.b = miAppEntry;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1397, new Class[]{View.class}, Void.TYPE).isSupported) {
                return;
            }
            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(view.getContext(), this.a, "");
        }
    }

    public FaultNoticeView(Context context) {
        super(context);
        a();
    }

    public FaultNoticeView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        a();
    }

    private void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1393, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(ResourceUtils.f(getContext(), "mio_fault_notice_view"), this);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(13, -1);
        viewInflate.setLayoutParams(layoutParams);
        this.b = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "fault_notice_title"));
        this.f = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "fault_notice_close"));
        this.d = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "fault_notice_okbtn"));
        this.e = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "fault_notice_actionbtn"));
        this.c = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "fault_notice_content"));
        this.f.setOnClickListener(this);
        this.d.setOnClickListener(this);
        this.e.setOnClickListener(this);
    }

    private void setContentText(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1395, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.c.setMovementMethod(LinkMovementMethod.getInstance());
        this.c.setTextColor(TextColor.l);
        this.c.setLineSpacing(1.0f, 1.55f);
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.c.setText(Html.fromHtml(str));
        CharSequence text = this.c.getText();
        if (text instanceof Spannable) {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(text);
            int length = str.length();
            Spannable spannable = (Spannable) this.c.getText();
            URLSpan[] uRLSpanArr = (URLSpan[]) spannable.getSpans(0, length, URLSpan.class);
            if (uRLSpanArr != null && uRLSpanArr.length > 0) {
                for (URLSpan uRLSpan : uRLSpanArr) {
                    spannableStringBuilder.removeSpan(uRLSpan);
                    spannableStringBuilder.setSpan(new a(uRLSpan.getURL(), this.h), spannable.getSpanStart(uRLSpan), spannable.getSpanEnd(uRLSpan), 34);
                }
            }
            this.c.setText(spannableStringBuilder);
        }
    }

    public void a(FaultInfo faultInfo) {
        if (PatchProxy.proxy(new Object[]{faultInfo}, this, changeQuickRedirect, false, 1394, new Class[]{FaultInfo.class}, Void.TYPE).isSupported || faultInfo == null) {
            return;
        }
        this.b.setText(faultInfo.b());
        setContentText(faultInfo.c());
        String strD = faultInfo.d();
        this.g = strD;
        if (TextUtils.isEmpty(strD)) {
            this.e.setVisibility(8);
        } else {
            this.e.setVisibility(0);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1396, new Class[]{View.class}, Void.TYPE).isSupported) {
            return;
        }
        int id = view.getId();
        if (id == ResourceUtils.d(getContext(), "fault_notice_close") || id == ResourceUtils.d(getContext(), "fault_notice_okbtn")) {
            if (getContext() instanceof Activity) {
                DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.jo).curpageEventName(SDefine.jq).build());
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(401).build());
                ((Activity) getContext()).finish();
                ((Activity) getContext()).overridePendingTransition(0, 0);
                return;
            }
            return;
        }
        if (id != ResourceUtils.d(getContext(), "fault_notice_actionbtn") || TextUtils.isEmpty(this.g)) {
            return;
        }
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(getContext(), this.g, "");
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.jo).curpageEventName(SDefine.jr).build());
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(403).build());
    }

    public void setMiAppEntry(MiAppEntry miAppEntry) {
        this.h = miAppEntry;
    }
}
