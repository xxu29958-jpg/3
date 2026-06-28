package com.xiaomi.gamecenter.sdk.verifyid;

import android.content.Context;
import android.os.Build;
import android.text.Html;
import android.text.Spanned;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeDialog;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class PayLimitNoticeDialog extends FrameLayout implements View.OnClickListener {
    public static ChangeQuickRedirect changeQuickRedirect;
    private ImageView a;
    private TextView b;
    private TextView c;
    private Button d;
    private Button e;
    private NoticeDialog f;
    private WeakReference<a> g;

    public interface a {
        void a();

        void b();
    }

    public PayLimitNoticeDialog(Context context) {
        super(context);
        a(context);
    }

    private void a() {
        NoticeDialog noticeDialog;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2136, new Class[0], Void.TYPE).isSupported || (noticeDialog = this.f) == null) {
            return;
        }
        noticeDialog.dismiss();
        this.f = null;
    }

    private void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 2134, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        View viewInflate = LayoutInflater.from(context).inflate(ResourceUtils.f(context, "mio_dialog_pay_fail"), this);
        this.a = (ImageView) viewInflate.findViewById(ResourceUtils.d(context, "pay_fail_img"));
        this.b = (TextView) viewInflate.findViewById(ResourceUtils.d(context, "pay_fail_title"));
        this.c = (TextView) viewInflate.findViewById(ResourceUtils.d(context, "pay_fail_text_tv"));
        this.d = (Button) viewInflate.findViewById(ResourceUtils.d(context, "pay_fail_ok_btn"));
        this.e = (Button) viewInflate.findViewById(ResourceUtils.d(context, "pay_fail_cancel_btn"));
        this.d.setOnClickListener(this);
        this.e.setOnClickListener(this);
    }

    public void a(boolean z) {
        Button button;
        Context context;
        String str;
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 2132, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (z) {
            this.e.setVisibility(8);
            button = this.d;
            context = getContext();
            str = "btn_ok";
        } else {
            this.e.setVisibility(0);
            button = this.d;
            context = getContext();
            str = "verify_now";
        }
        button.setText(ResourceUtil.b(context, str));
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0063  */
    @Override // android.view.View.OnClickListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void onClick(android.view.View r9) {
        /*
            r8 = this;
            r0 = 1
            java.lang.Object[] r1 = new java.lang.Object[r0]
            r2 = 0
            r1[r2] = r9
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r3 = com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog.changeQuickRedirect
            java.lang.Class[] r6 = new java.lang.Class[r0]
            java.lang.Class<android.view.View> r0 = android.view.View.class
            r6[r2] = r0
            java.lang.Class r7 = java.lang.Void.TYPE
            r4 = 0
            r5 = 2137(0x859, float:2.995E-42)
            r2 = r8
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r0 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r1, r2, r3, r4, r5, r6, r7)
            boolean r0 = r0.isSupported
            if (r0 == 0) goto L1d
            return
        L1d:
            int r9 = r9.getId()
            android.content.Context r0 = r8.getContext()
            java.lang.String r1 = "pay_fail_ok_btn"
            int r0 = com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil.e(r0, r1)
            if (r9 != r0) goto L59
            android.widget.Button r9 = r2.e
            int r9 = r9.getVisibility()
            if (r9 != 0) goto L4e
            java.lang.ref.WeakReference<com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog$a> r9 = r2.g
            if (r9 == 0) goto L6e
            java.lang.Object r9 = r9.get()
            if (r9 == 0) goto L6e
            r8.a()
            java.lang.ref.WeakReference<com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog$a> r9 = r2.g
            java.lang.Object r9 = r9.get()
            com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog$a r9 = (com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog.a) r9
            r9.b()
            goto L6e
        L4e:
            java.lang.ref.WeakReference<com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog$a> r9 = r2.g
            if (r9 == 0) goto L6e
            java.lang.Object r9 = r9.get()
            if (r9 == 0) goto L6e
            goto L63
        L59:
            java.lang.ref.WeakReference<com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog$a> r9 = r2.g
            if (r9 == 0) goto L6e
            java.lang.Object r9 = r9.get()
            if (r9 == 0) goto L6e
        L63:
            java.lang.ref.WeakReference<com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog$a> r9 = r2.g
            java.lang.Object r9 = r9.get()
            com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog$a r9 = (com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog.a) r9
            r9.a()
        L6e:
            r8.a()
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog.onClick(android.view.View):void");
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        WeakReference<a> weakReference;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), keyEvent}, this, changeQuickRedirect, false, 2138, new Class[]{Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (i == 4 && (weakReference = this.g) != null && weakReference.get() != null) {
            this.g.get().a();
        }
        return super.onKeyDown(i, keyEvent);
    }

    public void setDialog(NoticeDialog noticeDialog) {
        this.f = noticeDialog;
    }

    public void setListener(a aVar) {
        if (PatchProxy.proxy(new Object[]{aVar}, this, changeQuickRedirect, false, 2135, new Class[]{a.class}, Void.TYPE).isSupported) {
            return;
        }
        this.g = new WeakReference<>(aVar);
    }

    public void setVerifyText(String str) {
        TextView textView;
        Spanned spannedFromHtml;
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2133, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 24) {
            textView = this.c;
            spannedFromHtml = Html.fromHtml(str, 63);
        } else {
            textView = this.c;
            spannedFromHtml = Html.fromHtml(str);
        }
        textView.setText(spannedFromHtml);
    }
}
