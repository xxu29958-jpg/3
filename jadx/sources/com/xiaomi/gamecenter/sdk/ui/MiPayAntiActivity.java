package com.xiaomi.gamecenter.sdk.ui;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;

/* JADX INFO: loaded from: classes3.dex */
public class MiPayAntiActivity extends Activity {
    public static ChangeQuickRedirect changeQuickRedirect;

    private View a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1202, new Class[0], View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        View viewInflate = View.inflate(this, ResourceUtil.a(this, "mio_payment_result_fail_layout"), null);
        ImageView imageView = (ImageView) viewInflate.findViewById(ResourceUtil.e(this, "payment_result_fail_img"));
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtil.e(this, "payment_result_fail_conent"));
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(ResourceUtil.e(this, "payment_result_fail_quota"));
        TextView textView2 = (TextView) viewInflate.findViewById(ResourceUtil.e(this, "payment_result_fail_quota_msg"));
        ProgressBar progressBar = (ProgressBar) viewInflate.findViewById(ResourceUtil.e(this, "payment_result_fail_progress_bar"));
        Button button = (Button) viewInflate.findViewById(ResourceUtil.e(this, "payment_result_fail_back"));
        TextView textView3 = (TextView) viewInflate.findViewById(ResourceUtil.e(this, "payment_result_fail_realname"));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.MiPayAntiActivity.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1207, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                MiPayAntiActivity.a(MiPayAntiActivity.this);
            }
        });
        textView3.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.MiPayAntiActivity.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1208, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                MiPayAntiActivity.b(MiPayAntiActivity.this);
            }
        });
        imageView.setImageResource(ResourceUtil.c(this, getIntent().getIntExtra("age", 2) == 1 ? "anti_addiction_child" : "anti_addiction_boy"));
        String stringExtra = getIntent().getStringExtra("errMsg");
        String stringExtra2 = getIntent().getStringExtra("errMsgExpand");
        textView.setText(stringExtra);
        if (TextUtils.isEmpty(stringExtra2)) {
            linearLayout.setVisibility(8);
            return viewInflate;
        }
        linearLayout.setVisibility(0);
        textView2.setText(stringExtra2);
        int intExtra = getIntent().getIntExtra("usedPercent", 0);
        progressBar.setProgress(intExtra != 1 ? intExtra : 2);
        return viewInflate;
    }

    static /* synthetic */ void a(MiPayAntiActivity miPayAntiActivity) {
        if (PatchProxy.proxy(new Object[]{miPayAntiActivity}, null, changeQuickRedirect, true, 1205, new Class[]{MiPayAntiActivity.class}, Void.TYPE).isSupported) {
            return;
        }
        miPayAntiActivity.b();
    }

    private void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1203, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        setResult(0, new Intent());
        finish();
    }

    static /* synthetic */ void b(MiPayAntiActivity miPayAntiActivity) {
        if (PatchProxy.proxy(new Object[]{miPayAntiActivity}, null, changeQuickRedirect, true, 1206, new Class[]{MiPayAntiActivity.class}, Void.TYPE).isSupported) {
            return;
        }
        miPayAntiActivity.c();
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1204, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(MiAntiSDK.f(), "miservicesdk://user_verifyinfo", "我的实名信息");
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1201, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        setContentView(a());
    }
}
