package com.xiaomi.gamecenter.sdk.anti.ui;

import android.os.Process;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.ResourceUtil;
import com.xiaomi.gamecenter.sdk.ServiceClient;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    String a;
    ImageView b;
    TextView c;
    TextView d;
    Button e;
    TextView f;
    TextView g;
    TextView h;
    View i;

    a(View view) {
        this.b = (ImageView) view.findViewById(ResourceUtil.e(view.getContext(), "dialog_restrictive_img"));
        this.c = (TextView) view.findViewById(ResourceUtil.e(view.getContext(), "dialog_restrictive_title"));
        this.d = (TextView) view.findViewById(ResourceUtil.e(view.getContext(), "dialog_restrictive_content"));
        this.e = (Button) view.findViewById(ResourceUtil.e(view.getContext(), "dialog_restrictive_bt"));
        this.f = (TextView) view.findViewById(ResourceUtil.e(view.getContext(), "dialog_restrictive_realname"));
        this.g = (TextView) view.findViewById(ResourceUtil.e(view.getContext(), "dialog_quit_game"));
        this.i = view.findViewById(ResourceUtil.e(view.getContext(), "anti_dialog_arrow"));
        this.h = (TextView) view.findViewById(ResourceUtil.e(view.getContext(), "dialog_restrictive_sub_title"));
        this.f.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.anti.ui.a.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 521, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                ServiceClient.a(MiAntiSDK.f(), "miservicesdk://user_verifyinfo", a.this.f.getText().toString());
            }
        });
        this.g.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.anti.ui.a.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 522, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                MiAntiSDK.g();
                Process.killProcess(Process.myPid());
            }
        });
    }
}
