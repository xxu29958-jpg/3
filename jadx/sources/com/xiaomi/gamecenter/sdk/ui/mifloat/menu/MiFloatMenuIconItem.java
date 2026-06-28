package com.xiaomi.gamecenter.sdk.ui.mifloat.menu;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.mifloat.report.MiFloatDataReport;
import com.xiaomi.gamecenter.sdk.ui.widget.gridview.MiFloatMenuGridAdapter;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class MiFloatMenuIconItem extends LinearLayout implements com.xiaomi.gamecenter.sdk.ui.widget.gridview.a {
    public static ChangeQuickRedirect changeQuickRedirect;
    private ImageView a;
    private ImageView b;
    private TextView c;
    private int d;
    private String e;
    private String f;
    private MiAppEntry g;

    public MiFloatMenuIconItem(Context context) {
        super(context);
    }

    public MiFloatMenuIconItem(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x00ae  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem a(com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo r17) {
        /*
            r16 = this;
            r7 = 1
            java.lang.Object[] r0 = new java.lang.Object[r7]
            r8 = 0
            r0[r8] = r17
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r2 = com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem.changeQuickRedirect
            java.lang.Class[] r5 = new java.lang.Class[r7]
            java.lang.Class<com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo> r1 = com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo.class
            r5[r8] = r1
            java.lang.Class<com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem> r6 = com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem.class
            r3 = 0
            r4 = 1524(0x5f4, float:2.136E-42)
            r1 = r16
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r0 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r0, r1, r2, r3, r4, r5, r6)
            boolean r2 = r0.isSupported
            if (r2 == 0) goto L22
            java.lang.Object r0 = r0.result
            com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem r0 = (com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem) r0
            return r0
        L22:
            r0 = 0
            if (r17 != 0) goto L26
            return r0
        L26:
            android.widget.TextView r2 = r1.c
            java.lang.String r3 = r17.b()
            r2.setText(r3)
            java.lang.String r2 = r17.e()
            r1.e = r2
            java.lang.String r2 = r17.b()
            r1.f = r2
            int r2 = r17.d()
            android.widget.ImageView r3 = r1.a
            r3.setBackground(r0)
            if (r2 != r7) goto L56
            android.widget.ImageView r0 = r1.a
            android.content.Context r2 = r1.getContext()
            java.lang.String r3 = "mifloat_menu_welfare"
        L4e:
            int r2 = com.xiaomi.gamecenter.sdk.utils.ResourceUtils.c(r2, r3)
            r0.setBackgroundResource(r2)
            goto La5
        L56:
            r0 = 2
            if (r2 != r0) goto L62
            android.widget.ImageView r0 = r1.a
            android.content.Context r2 = r1.getContext()
            java.lang.String r3 = "mifloat_menu_gift"
            goto L4e
        L62:
            r0 = 3
            if (r2 != r0) goto L6e
            android.widget.ImageView r0 = r1.a
            android.content.Context r2 = r1.getContext()
            java.lang.String r3 = "mifloat_menu_coup"
            goto L4e
        L6e:
            java.lang.String r0 = r17.a()
            boolean r2 = android.text.TextUtils.isEmpty(r0)
            java.lang.String r3 = "mio_empty_dark"
            if (r2 == 0) goto L8c
            android.content.Context r0 = r1.getContext()
            android.widget.ImageView r2 = r1.a
            android.content.Context r4 = r1.getContext()
            int r3 = com.xiaomi.gamecenter.sdk.utils.ResourceUtils.c(r4, r3)
            com.xiaomi.gamecenter.sdk.ui.notice.imageload.ImageLoader.bindImagePlaceHolder(r0, r2, r3)
            goto La5
        L8c:
            android.content.Context r9 = r1.getContext()
            android.widget.ImageView r10 = r1.a
            com.xiaomi.gamecenter.sdk.entry.Image r11 = com.xiaomi.gamecenter.sdk.entry.Image.get(r0)
            android.content.Context r0 = r1.getContext()
            int r12 = com.xiaomi.gamecenter.sdk.utils.ResourceUtils.c(r0, r3)
            int r13 = r1.d
            r15 = 0
            r14 = r13
            com.xiaomi.gamecenter.sdk.ui.notice.imageload.ImageLoader.loadImage(r9, r10, r11, r12, r13, r14, r15)
        La5:
            boolean r0 = r17.c()
            android.widget.ImageView r2 = r1.b
            if (r0 == 0) goto Lae
            goto Lb0
        Lae:
            r8 = 8
        Lb0:
            r2.setVisibility(r8)
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem.a(com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo):com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem");
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.widget.gridview.a
    public void a(View view, int i) {
        if (PatchProxy.proxy(new Object[]{view, new Integer(i)}, this, changeQuickRedirect, false, 1525, new Class[]{View.class, Integer.TYPE}, Void.TYPE).isSupported || TextUtils.isEmpty(this.e)) {
            return;
        }
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(getContext(), this.e, this.f);
        MiFloatDataReport.a(((MiFloatMenuGridAdapter.a) getTag()).b());
    }

    @Override // android.view.View
    public void onFinishInflate() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1523, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.onFinishInflate();
        this.a = (ImageView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_icon"));
        this.b = (ImageView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_icon_redpoint"));
        this.c = (TextView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_name"));
        this.d = getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_134"));
    }

    public void setAppEntry(MiAppEntry miAppEntry) {
        this.g = miAppEntry;
    }
}
