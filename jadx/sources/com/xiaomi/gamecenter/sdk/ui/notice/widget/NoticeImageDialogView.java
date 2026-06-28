package com.xiaomi.gamecenter.sdk.ui.notice.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.protocol.result.NoticeConfig;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a;
import com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.utils.BtnClickUtil;

/* JADX INFO: loaded from: classes3.dex */
public class NoticeImageDialogView extends BaseDialog {
    public static ChangeQuickRedirect changeQuickRedirect;
    private ImageView e;
    private TextView f;
    private CheckBox g;
    private TextView h;
    private LinearLayout i;
    private RelativeLayout j;
    private NoticeConfig k;
    private boolean l;
    private int m;
    private int n;
    private int o;
    private int p;

    public NoticeImageDialogView(Context context) {
        super(context);
        this.l = false;
        c();
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1698, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(ResourceUtil.a(getContext(), "mio_notice_image_dialog"), this);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(13, -1);
        viewInflate.setLayoutParams(layoutParams);
        this.e = (ImageView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_image"));
        this.f = (TextView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_close"));
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_checkbox"));
        this.g = checkBox;
        checkBox.setChecked(false);
        this.g.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeImageDialogView.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (PatchProxy.proxy(new Object[]{compoundButton, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1704, new Class[]{CompoundButton.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                NoticeImageDialogView.this.l = z;
            }
        });
        this.f.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeImageDialogView.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1705, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                if (NoticeImageDialogView.this.c != null) {
                    NoticeImageDialogView.this.c.a(NoticeImageDialogView.this.k, NoticeImageDialogView.this.l);
                }
                if (NoticeImageDialogView.this.d != null) {
                    NoticeImageDialogView.this.d.a(NoticeImageDialogView.this.k, NoticeImageDialogView.this.l);
                }
                NoticeImageDialogView.g(NoticeImageDialogView.this);
            }
        });
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_checkbox_tip"));
        this.h = textView;
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeImageDialogView.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1706, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                NoticeImageDialogView.this.g.setChecked(true ^ NoticeImageDialogView.this.l);
            }
        });
        RelativeLayout relativeLayout = (RelativeLayout) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_img_parent"));
        this.j = relativeLayout;
        relativeLayout.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeImageDialogView.4
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1707, new Class[]{View.class}, Void.TYPE).isSupported || BtnClickUtil.a() || NoticeImageDialogView.this.k == null) {
                    return;
                }
                if (NoticeImageDialogView.this.d != null) {
                    NoticeImageDialogView.this.d.b(NoticeImageDialogView.this.k);
                }
                a.a(NoticeImageDialogView.this.getContext(), NoticeImageDialogView.this.k.g(), "");
            }
        });
        this.i = (LinearLayout) viewInflate.findViewById(ResourceUtil.e(getContext(), "mio_notice_checkbox_parent"));
        this.m = getResources().getDimensionPixelOffset(ResourceUtil.h(getContext(), "view_dimen_1800"));
        this.n = getResources().getDimensionPixelOffset(ResourceUtil.h(getContext(), "view_dimen_880"));
        this.o = getResources().getDimensionPixelOffset(ResourceUtil.h(getContext(), "view_dimen_960"));
        this.p = getResources().getDimensionPixelOffset(ResourceUtil.h(getContext(), "view_dimen_1732"));
    }

    private void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1702, new Class[0], Void.TYPE).isSupported || this.b == null) {
            return;
        }
        this.c = null;
        this.b.dismiss();
        this.b = null;
    }

    static /* synthetic */ void g(NoticeImageDialogView noticeImageDialogView) {
        if (PatchProxy.proxy(new Object[]{noticeImageDialogView}, null, changeQuickRedirect, true, 1703, new Class[]{NoticeImageDialogView.class}, Void.TYPE).isSupported) {
            return;
        }
        noticeImageDialogView.d();
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x00a0  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00ae  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.gamecenter.sdk.protocol.result.NoticeConfig r9) {
        /*
            Method dump skipped, instruction units count: 212
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeImageDialogView.a(com.xiaomi.gamecenter.sdk.protocol.result.NoticeConfig):void");
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog
    public boolean a() {
        return this.l;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog
    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1701, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.b();
        d();
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.notice.dialog.BaseDialog
    public NoticeConfig getNoticeConfig() {
        return this.k;
    }

    @Override // android.view.View
    public void onConfigurationChanged(Configuration configuration) {
        if (PatchProxy.proxy(new Object[]{configuration}, this, changeQuickRedirect, false, 1700, new Class[]{Configuration.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onConfigurationChanged(configuration);
        NoticeConfig noticeConfig = this.k;
        if (noticeConfig != null) {
            a(noticeConfig);
        }
    }
}
